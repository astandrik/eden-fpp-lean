const fs=require("node:fs"),vm=require("node:vm"),assert=require("node:assert/strict")
const page=fs.readFileSync(process.argv[2],"utf8")
const script=page.match(/<script>([\s\S]*?)<\/script>/)[1]
const elements=new Map()
function dom(){
 return {textContent:"",children:[],append(...xs){this.children.push(...xs)},
    replaceChildren(...xs){this.children=xs},setAttribute(){},remove(){}}
}
for(const match of page.matchAll(/ id="([^"]+)"/g))elements.set(match[1],dom())
const ctx={document:{getElementById:k=>elements.get(k),createElement:()=>dom()},location:{hash:""},
 window:{addEventListener(){}},assert,console}
const checks=[
'assert.equal(el("symbol").textContent,rows[origin][0]);',
'assert.equal(el("quick").children.length,quick.length);',
'assert.ok(prev.every(n=>n>=0));',
'assert.equal(rows.length,stats.nodes);',
'assert.equal(rows.reduce((a,v)=>a+v[3].length,0),stats.edges);',
'let hit=0; if(main){for(let x=0;x<6567;x++){ for(const [title,key] of address(x)){const i=ids.get(key);assert.notEqual(i,undefined,key);const chain=trail(i);assert.equal(chain[0],origin,key);assert.ok(chain.length>1);hit++}}',
'assert.equal(hit,6567*5);assert.equal(el("comparisons").children.length,4);',
'const clicked=["EdenT2.Reserve.l435712","EdenT2.Reserve.p439102","EdenWalk.harris","EdenWalk.article_tails"];',
'for(const [i,tr] of el("comparisons").children.entries()){for(const j of [0,1,2]){tr.children[j].children[0].onclick(); update(); assert.equal(el("symbol").textContent, j===0?"EdenWalk.version_three":j===1?(i<2?"EdenFiniteDistance.stronger":"EdenWalk.joint_precision"):clicked[i])}}',
'for(let k of [0,1,1963,5064,6566]){el("block").valueAsNumber=k;jump();update();assert.equal(el("symbol").textContent,address(k)[0][1]);assert.equal(el("blocks").children.length,5);assert.ok(el("code").textContent.includes("theorem ok"+k))}',
'for(let k of [-1,.5,6567,NaN]){el("block").valueAsNumber=k;jump();assert.ok(el("feedback").textContent);assert.equal(el("blocks").children.length,0)}}',
'el("query").oninput({target:{value:"EdenWalk.joint_precision"}});assert.ok(el("found").children.length>0);',
'el("query").oninput({target:{value:"ZZ_missing_1234"}});assert.ok(el("feedback").textContent);',
'for(const [title,index] of quick){choose(index);update();assert.equal(el("symbol").textContent,rows[index][0])}',
'location.hash="#-1";update();assert.equal(el("symbol").textContent,rows[origin][0]);',
'assert.equal(rows[origin][0],"EdenWalk.version_three"); assert.ok(prev.every((n,i)=>n===origin||n!==i)); assert.ok(Object.values(src).some(v=>v.includes("theorem version_three"))); console.log("PASS",rows.length,"vertices",hit,"data paths, controls, navigation, search")'
].join("\n")
vm.runInNewContext(script+"\n"+checks,ctx,{timeout:45000})
