/* Offline interaction checks with Node's standard library. No browser or network. */
"use strict";
const fs = require("node:fs"), path = require("node:path"), vm = require("node:vm");
const assert = require("node:assert/strict");
const sha = x => require("node:crypto").createHash("sha256").update(x).digest("hex");
const [,,html,tree,extra] = process.argv;
assert(html && tree && (extra===undefined || extra==="--preview"),
  "use node viewer/test_map.js eden-v5-map.html work/src");
const page = fs.readFileSync(html,"utf8");
const script = page.match(/<script>([\s\S]*?)<\/script>/)[1];
const parsed = JSON.parse(script.match(/^const DB=(.*);$/m)[1]);
const policy = JSON.parse(fs.readFileSync(path.join(__dirname,"source_policy.json"),"utf8"));
assert.equal(parsed.preview,extra==="--preview");
assert.equal(page.match(/<script>/g).length,1);
assert(page.includes("default-src 'none'"));
assert(!/<(?:script|link|img|iframe)\s+[^>]*(?:src|href)=/i.test(page));
if(parsed.preview)assert.equal(parsed.stats.sha256,null);
else {
  assert(/^[0-9a-f]{64}$/.test(parsed.stats.sha256));
  assert(!parsed.rows.some(row=>row[0].startsWith("Preview.")));
  const graph=path.join(path.dirname(html),"reference","audit","proof.tsv");
  if(fs.existsSync(graph))assert.equal(sha(fs.readFileSync(graph)),parsed.stats.sha256);
}
assert.equal(policy.omitted.length,100);
assert.equal(policy.ports.length,5);
const blocked=new Set([...policy.omitted,...policy.ports]);
let embedded=0;
for(const [i,mod]of parsed.modules.entries()){
  assert(/^[a-zA-Z_]\w*(\.[a-zA-Z_]\w*)*$/.test(mod));
  const name=mod.replaceAll(".","/")+".lean";
  const input=fs.readFileSync(path.join(tree,name));
  assert.equal(sha(input),parsed.hashes[i]);
  assert.equal(parsed.kinds[i]==="short",Object.hasOwn(parsed.src,i));
  if(blocked.has(name)||policy.forbidden_digests.includes(sha(input)))assert(!Object.hasOwn(parsed.src,i));
  if(Object.hasOwn(parsed.src,i)){
    assert.equal(sha(parsed.src[i]),parsed.hashes[i]);
    assert(input.length<=16384);
    embedded++
  }
}
assert.equal(embedded,parsed.stats.embedded);
const els = new Map();
function element(){
  return {value:"",textContent:"",children:[],attrs:{},append(...xs){
    for(const x of xs){if(typeof x==="object")x.parent=this;this.children.push(x)}
  },replaceChildren(...xs){this.children=[];this.append(...xs)},
  setAttribute(k,v){this.attrs[k]=v},remove(){if(this.parent)this.parent.children=this.parent.children.filter(q=>q!==this)}}
}
for(const m of page.split("<script>")[0].matchAll(/ id="([^"]+)"/g)){
  assert(!els.has(m[1]));els.set(m[1],element())
}
const ctx={document:{documentElement:{lang:""},getElementById:k=>els.get(k),createElement:()=>element()},
  location:{hash:""},navigator:{language:"en"},window:{addEventListener(){}},assert,console};
const checks=()=>{
  assert.equal(rows[anchors[0]][0],"EdenFive.common");
  assert.equal(el("symbol").textContent,"EdenFive.common");
  assert.equal(anchors.length,24);assert.equal(new Set(anchors).size,24);
  assert.equal(el("quick").children.length,13);assert.equal(el("aux").children.length,11);
  assert.equal(rows.length,stats.nodes);assert.equal(modules.length,stats.modules);
  assert.equal(rows.reduce((a,v)=>a+v[3].length,0),stats.edges);
  assert.equal(el("library").children.length,stats.embedded+1);
  assert.equal(el("exact").textContent,"μ ≤ 10²⁸ / 24395186016480318590202839368");
  assert(el("desc1").textContent.includes("11505"));
  assert(el("desc2").textContent.includes("lettuceclashroyale-dev"));
  assert(el("desc3").textContent.includes("1 − 145/10⁵⁷"));
  assert(el("desc4").textContent.includes("16(r+1)4ʳ"));
  assert.equal(el("mode").textContent.includes("PREVIEW"),DB.preview);
  for(const [k,r]of anchors.entries()){
    const [all,proof]=trees.get(r);
    assert.equal(all.reduce((a,v)=>a+(v!==-1),0),stats.counts[k][0]);
    assert.equal(proof.reduce((a,v)=>a+(v!==-1),0),stats.counts[k][1]);
  }
  let paths=0,fullOnly=0;
  for(let i=0;i<rows.length;i++){
    const reached=anchors.filter(r=>trees.get(r)[0][i]!==-1);
    assert(reached.length>0);
    for(const key of [reached[0],reached.at(-1)]){
      const [route,body]=trail(i,key);
      assert.equal(route[0],key);assert.equal(route.at(-1),i);
      assert.equal(body,trees.get(key)[1][i]!==-1);
      let mixed=false;
      for(let j=1;j<route.length;j++){
        const item=rows[route[j-1]][3].find(z=>z[0]===route[j]);assert(item);
        if(!["B","V"].includes(item[1]))mixed=true
      }
      assert.equal(mixed,!body);
      if(!body)fullOnly++;
      paths++
    }
  }
  assert(fullOnly>0);
  for(const [items,key]of [[main,"quick"],[extra,"aux"]]){
    for(let i=0;i<items.length;i++){
      const n=items[i][2];
      el(key).children[i].onclick();update();
      assert.equal(el("symbol").textContent,rows[n][0]);
      assert.equal(root,n);
      assert.equal(el(key).children[i].attrs["aria-current"],"true");
      for(const opt of el("origin").children){
        el("origin").value=opt.value;el("origin").onchange();assert.equal(root,Number(opt.value))
      }
    }
  }
  for(const key of ["EdenFive.lower","EDENFIVE.UPPER","independentaxis","ArticleV5"]){
    el("query").value=key;el("query").oninput();assert(el("found").children.length>0);
    if(key==="EdenFive.lower")assert.equal(el("found").children[0].textContent,key)
  }
  el("query").value="no_such_declaration_in_eden_v5";el("query").oninput();
  assert.equal(el("feedback").textContent,"No matches");
  el("locale").onclick();assert.equal(document.documentElement.lang,"ru");
  assert.equal(el("feedback").textContent,"Ничего не найдено");
  assert(el("lowNumber").textContent.includes("0,400234241705"));
  assert(el("topNumber").textContent.includes("0,409916939894"));
  assert(el("m2").textContent.includes("0,99998854"));
  el("query").value="";el("query").oninput();
  for(const hash of ["#-1","#NaN","# ","#1e2","#99999999999"]){
    location.hash=hash;update();assert.equal(el("symbol").textContent,"EdenFive.common")
  }
  let tests=0;
  assert.equal(DB.groups.map(group=>group.length).join(","),"17,5,21");
  assert.equal(DB.groups[1].map(row=>row.jobs).join(","),"741,1100,1255,1538,1777");
  assert.equal(DB.groups[0].reduce((s,q)=>s+q.rows*399,0),2869209);
  assert.equal(DB.groups[1].reduce((s,q)=>s+q.cells,0),1000116);
  assert.equal(DB.groups[2].reduce((s,q)=>s+q.cells,0),32405184);
  for(const language of ["ru","en"]){
    if(document.documentElement.lang!==language)el("locale").onclick();
    for(const [q,items]of DB.groups.entries()){
      el(["lo","hi","later"][q]).onclick();update();
      assert.equal(side,q);assert.equal(el("selector").children.length,items.length);
      for(let j=0;j<items.length;j++){
        const b=el("selector").children[j];
        assert(!b.disabled);b.onclick();update();
        assert.equal(el("symbol").textContent,items[j].node);
        assert.equal(el("reader").hidden,!src[rows[selected][1]]);
        assert.equal(el("direct").attrs.href,"work/src/"+items[j].owner.replaceAll(".","/")+".lean");
        assert(trail(selected,root)[1]);
        assert.equal(rows[root][0],q===2?"EdenFive.upper":"EdenFive.lower");
        assert.notEqual(el("focus").textContent,"");
        assert.equal(b.attrs["aria-current"],"true");
        if(q===1&&j===4)assert(el("focus").textContent.includes("4–16"));
        if(q===2)assert(el("reader").hidden);
        tests++
      }
    }
  }
  assert.equal(tests,86);
  assert.equal(document.documentElement.lang,"en");
  for(const [id,k] of [["toLower","lower"],["toUpper","upper"],["toMillion","million"]]){
    el(id).onclick();update();assert.equal(el("symbol").textContent,"EdenFive."+k)
  }
  for(const m of short){
    el("library").value=String(m);el("library").onchange();update();
    assert.equal(rows[selected][1],m);assert.equal(el("code").textContent,src[m]);
    assert(!el("reader").hidden&&el("reader").open)
  }
  const blockedId=rows.findIndex(r=>DB.kinds[r[1]]==="rebuilt");
  choose(blockedId);update();assert(el("reader").hidden);assert.equal(el("code").textContent,"");
  const wide=rows.findIndex(r=>r[3].length>36);
  if(wide!==-1){
    choose(wide);update();
    const nav=el("down");
    while(nav.children.length<rows[wide][3].length)nav.children.at(-1).onclick();
    assert.equal(nav.children.length,rows[wide][3].length)
  }
  console.log(DB.preview?"PREVIEW ONLY · synthetic index":"Graph controls complete",
      paths,"routes sampled,",tests,"selector tests,",short.length,"embedded sources, 24 roots, both languages, search")
};
vm.runInNewContext(script+"\n("+checks.toString()+")()",ctx,{timeout:90000,codeGeneration:{strings:false,wasm:false}});
