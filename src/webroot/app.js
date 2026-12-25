import { exec } from "ax://axeron.js/";
const info=JSON.parse(ksu.moduleInfo());
const cwd=info.moduleDir;
const $=id=>document.getElementById(id);
async function run(command,target){
  target.textContent="Menjalankan...";
  try{
    const r=await exec(command,{cwd});
    target.textContent=(r.stdout||"")+(r.stderr?"\n"+r.stderr:"");
    return r;
  }catch(e){target.textContent=String(e);return null;}
}
async function displayStatus(){
  const r=await run("sh ./display.sh status",$("display-output"));
  if(r) $("display-state").textContent=r.stdout.includes("saved_state=present")?"Konfigurasi tersimpan":"Status terbaca";
}
$("apply").addEventListener("click",async()=>{await run("sh ./display.sh apply",$("display-output"));await displayStatus();});
$("restore").addEventListener("click",async()=>{await run("sh ./display.sh restore",$("display-output"));await displayStatus();});
$("refresh").addEventListener("click",()=>run("sh ./action.sh",$("diagnostics")));
displayStatus();
