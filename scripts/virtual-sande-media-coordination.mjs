import {mediaCoordinationPlan} from '/tools/virtual-sande/wpa-media-coordination.mjs';
const host=document.getElementById('wpa-media-routes');
const state=document.getElementById('wpa-media-plan-state');
const compose=document.getElementById('wpa-media-compose');
if(host&&state&&compose){
 const plan=mediaCoordinationPlan();
 for(const route of plan.routes){
  const item=document.createElement('div');item.className='src';
  const title=document.createElement('h3');title.textContent=route.name;
  const role=document.createElement('p');role.textContent=route.role;
  const a=document.createElement('a');a.href=route.url;a.textContent='Отвори';a.style.color='#ead8a5';
  item.append(title,role,a);host.append(item);
 }
 state.textContent='READ_ONLY_PLANNING · '+plan.routes.length+' поврзани рути · HUMAN GATE PENDING · нема потврдена надворешна испорака.';
 compose.addEventListener('click',()=>{
  const q=document.getElementById('q');
  if(!q)return;
  q.value='Координирај WPA NEWS со Global Media Network, Journal Live и Protocolometry. Подготви само план и нацрти со проверливи извори, датум, права и Human Gate; не објавувај и не испраќај пораки.';
  document.querySelector(".tab[data-panel='chat']")?.click();q.focus();
 });
}
