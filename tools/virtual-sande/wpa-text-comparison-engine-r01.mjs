/* Original WPA version-comparison motor, inspired by deterministic staged validation.
 * Compare extracted text, never alter originals or claim legal/official consolidation.
 */
export const VERSION='WPA_VS_TEXT_COMPARISON_R01';
const MAX=100000, MAX_LINES=400;
const encoder=new TextEncoder();
const fail=()=>Object.assign(new Error('COMPARISON_INPUT_INVALID'),{status:400,code:'COMPARISON_INPUT_INVALID'});
async function digest(s){return [...new Uint8Array(await crypto.subtle.digest('SHA-256',encoder.encode(s)))].map(x=>x.toString(16).padStart(2,'0')).join('');}
function append(rows,kind,a0,a1,b0,b1){
 if(a0===a1&&b0===b1)return;
 const last=rows.at(-1);
 if(last&&last.kind===kind&&last.old_end===a0&&last.new_end===b0){last.old_end=a1;last.new_end=b1;return;}
 rows.push({kind,old_start:a0,old_end:a1,new_start:b0,new_end:b1});
}
function coarse(a,b){
 let left=0;
 while(left<Math.min(a.length,b.length)&&a[left]===b[left])left++;
 // Never split UTF-16 surrogate pairs in a displayed boundary.
 if(left&&left<a.length&&/[\uDC00-\uDFFF]/.test(a[left]))left--;
 let right=0;
 while(right<Math.min(a.length-left,b.length-left)&&a[a.length-1-right]===b[b.length-1-right])right++;
 if(right&&/[\uDC00-\uDFFF]/.test(a[a.length-right]))right--;
 const rows=[];
 append(rows,'equal',0,left,0,left);
 append(rows,'changed',left,a.length-right,left,b.length-right);
 append(rows,'equal',a.length-right,a.length,b.length-right,b.length);
 return rows;
}
function lines(s){return s.match(/[^\n]*\n|[^\n]+$/g)||[];}
function detailed(a,b){
 const x=lines(a),y=lines(b);
 if(x.length>MAX_LINES||y.length>MAX_LINES)return {rows:coarse(a,b),granularity:'encompassing_range'};
 const m=x.length,n=y.length,w=n+1,t=new Uint16Array((m+1)*w);
 for(let i=m-1;i>=0;i--)for(let j=n-1;j>=0;j--)t[i*w+j]=x[i]===y[j]?1+t[(i+1)*w+j+1]:Math.max(t[(i+1)*w+j],t[i*w+j+1]);
 let i=0,j=0,p=0,q=0;const rows=[];
 while(i<m||j<n){
  if(i<m&&j<n&&x[i]===y[j]){const size=x[i].length;append(rows,'equal',p,p+size,q,q+size);p+=size;q+=size;i++;j++;}
  else if(i<m&&(j===n||t[(i+1)*w+j]>=t[i*w+j+1])){const size=x[i++].length;append(rows,'changed',p,p+size,q,q);p+=size;}
  else{const size=y[j++].length;append(rows,'changed',p,p,q,q+size);q+=size;}
 }
 return {rows,granularity:'line'};
}
function verify(a,b,rows){
 let p=0,q=0,old='',next='';
 for(const r of rows){
  if(r.old_start!==p||r.new_start!==q||r.old_end<p||r.new_end<q||r.old_end>a.length||r.new_end>b.length)return false;
  const x=a.slice(p,r.old_end),y=b.slice(q,r.new_end);
  if(r.kind==='equal'&&x!==y)return false;
  old+=x;next+=y;p=r.old_end;q=r.new_end;
 }
 return p===a.length&&q===b.length&&old===a&&next===b;
}
export async function compareTextVersions(oldDoc,newDoc){
 for(const d of [oldDoc,newDoc])if(!d||typeof d.id!=='string'||typeof d.text!=='string'||!d.text.length||d.text.length>MAX||!['utf8_text','provider_extraction_not_page_verified'].includes(d.method))throw fail();
 if(oldDoc.id===newDoc.id)throw fail();
 const a=oldDoc.text,b=newDoc.text;
 const {rows,granularity}=detailed(a,b);
 if(!verify(a,b,rows))throw Object.assign(new Error('COMPARISON_FIDELITY_FAILED'),{status:502,code:'COMPARISON_FIDELITY_FAILED'});
 return {version:VERSION,state:'WORKING_COMPARISON',granularity,old_id:oldDoc.id,new_id:newDoc.id,
  old_text_sha256:await digest(a),new_text_sha256:await digest(b),offset_unit:'UTF16_CODE_UNITS',
  old_chars:a.length,new_chars:b.length,changed_ranges:rows.filter(r=>r.kind==='changed').length,ranges:rows,
  extracted_text_roundtrip_verified:true,original_file_fidelity_verified:false,automatic_merge:false,human_gate:'HOLD'};
}
