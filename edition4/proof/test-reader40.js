const fs=require("node:fs"),vm=require("node:vm"),assert=require("node:assert/strict")
const page=fs.readFileSync(process.argv[2],"utf8")
const script=page.match(/<script>([\s\S]*?)<\/script>/)[1]
const elements=new Map()
function dom(){
 return {value:'',textContent:"",children:[],attrs:{},append(...xs){this.children.push(...xs)},
    replaceChildren(...xs){this.children=xs},setAttribute(n,v){this.attrs[n]=v},remove(){}}
}
for(const m of page.split("<script>")[0].matchAll(/ id="([^"]+)"/g)){
 assert(!elements.has(m[1]));elements.set(m[1],dom())
}
const ctx={document:{documentElement:{lang:""},getElementById:k=>elements.get(k),createElement:()=>dom()},location:{hash:""},navigator:{language:"en"},window:{addEventListener(){}},assert,console}
const checks=()=>{
 assert.equal(el("symbol").textContent,rows[anchors[0]][0]);
 assert.equal(el("quick").children.length,quick.length);
 assert.equal(rows.length,stats.nodes);assert.equal(modules.length,stats.modules);
 assert.equal(rows.reduce((a,v)=>a+v[3].length,0),stats.edges);
 let saved=0;
 for(let i=0;i<rows.length;i++){
  const found=anchors.filter(r=>trees.get(r)[0][i]!==-1);assert(found.length);
  const [path,onlyBody]=trail(i,found[0]);
  assert.equal(path[0],found[0]);assert.equal(path[path.length-1],i);
  for(let k=1;k<path.length;k++){
   const link=rows[path[k-1]][3].find(x=>x[0]===path[k]);
   assert(link && (!onlyBody || ["V","B"].includes(link[1])))
  }
  saved++
 }
 for(const [ru,en,node] of quick){
  choose(node);update();assert.equal(el("symbol").textContent,rows[node][0]);
  for(const o of el("origin").children){el("origin").value=o.value;el("origin").onchange();assert.equal(root,Number(o.value))}
 }
 el("query").value="EdenForty";el("query").oninput();assert(el("found").children.length>0);
 el("query").value="not_a_real_name_40";el("query").oninput();assert.equal(el("feedback").textContent,"No matches");
 el("locale").onclick();assert.equal(document.documentElement.lang,"ru");assert.equal(el("feedback").textContent,"Ничего не найдено");
 el("query").value="";el("query").oninput();
 location.hash="#-1";update();assert.equal(el("symbol").textContent,rows[anchors[0]][0]);
 let tests=0;
 assert.equal(DB.groups.length,3)
 for(const [q,keys]of DB.groups.entries()){
   fill(q);assert.equal(el("selector").children.length,keys.length);
   for(let k=0;k<keys.length;k++){
     const b=el("selector").children[k];
     if(!DB.verified&&b.disabled)continue;
     assert(!b.disabled);b.onclick();update();
     assert.equal(el("symbol").textContent,keys[k].node);
     assert.equal(el("reader").hidden,!src[rows[selected][1]]);
     assert.notEqual(el("focus").textContent,"");
     assert.equal(b.attrs['aria-current'],"true");
     if(q===1&&k===4)assert(el("focus").textContent.includes("4–16"));
     tests++
   }
 }
 if(DB.verified){
   assert.equal(tests,43);
   for(const [k,label]of [["toLower","EdenForty.lower"],["toUpper","Eden897.upper"],["toMillion","EdenForty.million"]]){
     el(k).onclick();update();assert.equal(el("symbol").textContent,label)
   }
 }
 assert.equal(el("locale").textContent,"English");el("locale").onclick();
 assert.equal(document.documentElement.lang,"en");
 assert(Object.values(src).some(v=>v.includes("theorem lower")));
 console.log(DB.verified?"PASS":"PILOT",saved,"actual routes,",tests,"numeric selectors,",quick.length,"links, languages, search")
}
vm.runInNewContext(script+"\n("+checks.toString()+")()",ctx,{timeout:30000,codeGeneration:{strings:false,wasm:false}})
