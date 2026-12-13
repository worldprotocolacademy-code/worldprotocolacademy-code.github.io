import {test} from "node:test";
import assert from "node:assert/strict";
import {triage,dateEvidence,safeSource,validateHealth} from "../scripts/journal-watch-triage-r01.mjs";
import fs from "node:fs";
test("no fabricated communicology default or source-label contamination",()=>{
 assert.equal(triage({title:"Regional clean cooking steering committee",source:"OpenAlex Blog"}).proposed_discipline,null);
 assert.equal(triage({title:"W3C Newsletter",summary:"Progress on identity and credentials"}).hold,"disciplinary_fit_not_evidenced");
 assert.equal(triage({title:"Peer review of national financial supervision"}).proposed_discipline,null);
});
test("explicit discipline or ambiguous review, never independent verification",()=>{
 for(const [title,d] of [["Ambassador presents credentials during ceremony","protocol"],["Foreign ministers hold bilateral consultations","diplomacy"],["Journalists and media relations","pr"],["Cybersecurity policy","security"],["Intercultural nonverbal communication study","communicology"],["Crossref DOI metadata","academic"]])assert.equal(triage({title}).proposed_discipline,d,title);
 assert.equal(triage({title:"Diplomacy and security policy"}).hold,"ambiguous_disciplinary_fit");
 assert.equal(triage({title:"General meeting",summary:"Foreign ministers hold bilateral consultations"}).proposed_discipline,null);
});
test("missing invalid and future dates are unknown and held",()=>{
 const now=Date.parse("2026-12-01T12:00:00Z");
 assert.equal(dateEvidence(null,now).hold,"publication_date_unknown");assert.equal(dateEvidence("nonsense",now).hold,"publication_date_invalid");assert.equal(dateEvidence("2026-12-02",now).hold,"publication_date_future");
 assert.equal(dateEvidence("2026-12-01",now).date,"2026-12-01");
 for(const u of ["javascript:alert(1)","https://user:pw@example.org","https://example.org/\n","file:///x"])assert.equal(safeSource(u),null);
});
test("actual archived health accepted only at actual archive time; malformed numeric input rejected",()=>{
 const status=JSON.parse(fs.readFileSync("tools/wpa-watch/status.json","utf8")),items=JSON.parse(fs.readFileSync("tools/wpa-watch/items.json","utf8"));const time=Date.parse(status.generated)+3600000;
 assert.equal(validateHealth(status,items,time).ageHours,1);
 assert.throws(()=>validateHealth(status,items,time+9*3600000));
 for(const changes of [{sources_live:undefined},{sources_live:"47"},{sources_dead:0},{tier_a_total:0},{live_ratio:NaN},{live_ratio:1},{items_total:0},{classification_version:"wrong"}])assert.throws(()=>validateHealth({...status,...changes},items,time));
 assert.throws(()=>validateHealth(status,[{...items[0],link:"javascript:alert(1)"},...items.slice(1)],time));
});
