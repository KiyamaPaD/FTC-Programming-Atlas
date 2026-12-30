import test from 'node:test'
import assert from 'node:assert/strict'
import { sectionId, sectionAliases, parseTeamNodeHash, parsePublicNodeId, sectionRoutePath, sectionForNode, resolveSectionLink, normalizeSectionAnchors, findSectionHeading } from '../js/atlas-sections.mjs'
import { atlasLanguageScope, readAtlasLanguage } from '../js/atlas-language.mjs'
const key = 'atlas-section-rate-of-change'
const publicNode = {id: 42, isTeamNode: false}
const teamNode = {id: 7, isTeamNode: true, teamId: 1, sourcePublicNodeId: 42}
const origin = 'https://ftcprogrammingatlas.com'
const options = {siteOrigin: origin, localOrigin: 'http://localhost:3000', currentNode: publicNode, currentPath: '/node/42/example'}
test('section keys are stable, bounded, and namespaced; malformed identifiers fail closed', () => {
  assert.equal(sectionId(key), key)
  for(const name of ['detailCloseBtn','atlas-section-a--b','atlas-section-a-','Atlas-section-a','atlas-section-1','atlas-section-a%20b','atlas-section-a#x','atlas-section-a'.repeat(10),null,{}]) assert.equal(sectionId(name),null)
  assert.deepEqual(sectionAliases(key+' bad '+key+' atlas-section-old'),[key,'atlas-section-old'])
})
test('legacy and new Team routes preserve identity and reject malformed paths', () => {
  assert.deepEqual(parseTeamNodeHash('#team-1-node-7'),{teamId:1,nodeId:7,section:null})
  assert.deepEqual(parseTeamNodeHash('#team-1-node-7/'+key),{teamId:1,nodeId:7,section:key})
  for(const v of ['#team-0-node-7','#team-01-node-7','#team-1-node-9007199254740993','#team-1-node-7/other','#team-1-node-7/'+key+'/x','#team-1-node-7/'+key+'?lang=en']) assert.equal(parseTeamNodeHash(v),null)
})
test('Global routes preserve existing canonical/id-only paths and validate positive IDs', () => {
  assert.equal(parsePublicNodeId('/node/42/old-title'),42)
  assert.equal(parsePublicNodeId('/node/42'),42)
  assert.equal(parsePublicNodeId('/node/42/'),42)
  assert.equal(parsePublicNodeId('/node/0'),null)
  assert.equal(parsePublicNodeId('/node/42/a/b'),null)
  assert.equal(sectionRoutePath('/node/42/old-title',key),'/node/42/old-title#'+key)
  assert.equal(sectionRoutePath('/#team-1-node-7',key),'/#team-1-node-7/'+key)
  assert.equal(sectionRoutePath('/node/42',null),'/node/42')
})
test('the exact section belongs only to its matching node and workspace', () => {
  assert.equal(sectionForNode(new URL(origin+'/node/42#'+key),publicNode),key)
  assert.equal(sectionForNode(new URL(origin+'/node/43#'+key),publicNode),null)
  assert.equal(sectionForNode(new URL(origin+'/#team-1-node-7/'+key),teamNode),key)
  assert.equal(sectionForNode(new URL(origin+'/#team-2-node-7/'+key),teamNode),null)
  assert.equal(sectionForNode(new URL(origin+'/node/42#team-1-node-7/'+key),teamNode),null)
})
test('Global and InfotronX language defaults survive section routes', () => {
  const storage = {getItem:()=>null}
  const location = new URL(origin+'/#team-1-node-7/'+key)
  assert.equal(atlasLanguageScope(location,storage),'team:1')
  assert.equal(readAtlasLanguage({location,storage}),'ro')
  assert.equal(readAtlasLanguage({location:new URL(origin+'/node/42#'+key),storage}),'en')
})
test('Global references stay public; local anchors are complete routes; whole-node and external links are unchanged', () => {
  assert.deepEqual(resolveSectionLink('#'+key,options),{href:'/node/42/example#'+key,section:key})
  assert.deepEqual(resolveSectionLink(origin+'/node/43/old#'+key,options),{href:'/node/43#'+key,section:key})
  assert.deepEqual(resolveSectionLink(origin+'/#team-1-node-7/'+key,options),{blocked:true})
  for(const link of ['/node/43','https://other.invalid/node/43#'+key,'javascript:alert(1)','https://evil.invalid@ftcprogrammingatlas.com/node/43#'+key,'#unrelated']) assert.equal(resolveSectionLink(link,options),null)
})
test('Team remapping requires exactly one readable same-team candidate, otherwise explicit Global fallback', () => {
  const current = {...options,currentNode:teamNode,currentPath:'/#team-1-node-7'}
  assert.deepEqual(resolveSectionLink('#'+key,current),{href:'/#team-1-node-7/'+key,section:key})
  const link='/node/42#'+key
  assert.deepEqual(resolveSectionLink(link,{...current,readableTeamNodes:[teamNode]}),{href:'/#team-1-node-7/'+key,section:key})
  for(const readableTeamNodes of [[],[{...teamNode,teamId:2}],[teamNode,{...teamNode,id:8}],[{...teamNode,isTeamNode:false}]]) assert.deepEqual(resolveSectionLink(link,{...current,readableTeamNodes}),{href:'/node/42#'+key,section:key,globalFallback:true})
  assert.deepEqual(resolveSectionLink('/#team-2-node-8/'+key,current),{href:'/#team-2-node-8/'+key,section:key})
})
function heading(id,aliases='') {
  const attrs=new Map([['id',id],['data-atlas-section-aliases',aliases]])
  return {get id(){return attrs.get('id')||''},getAttribute:k=>attrs.get(k)||null,setAttribute:(k,v)=>attrs.set(k,v),removeAttribute:k=>attrs.delete(k)}
}
test('duplicate IDs fail closed, canonical IDs beat aliases, ambiguous aliases resolve nowhere', () => {
  const a=heading(key,'atlas-section-old atlas-section-other atlas-section-conflict'), b=heading('atlas-section-other','atlas-section-conflict'), c=heading('atlas-section-duplicate'), d=heading('atlas-section-duplicate'), e=heading('detailCloseBtn')
  const root={querySelectorAll:()=>[a,b,c,d,e]}
  normalizeSectionAnchors(root)
  assert.equal(findSectionHeading(root,key),a)
  assert.equal(findSectionHeading(root,'atlas-section-old'),a)
  assert.equal(findSectionHeading(root,'atlas-section-other'),b)
  assert.equal(findSectionHeading(root,'atlas-section-conflict'),null)
  assert.equal(findSectionHeading(root,'atlas-section-duplicate'),null)
  assert.equal(c.id,'');assert.equal(d.id,'');assert.equal(e.id,'')
})

import { readFileSync } from 'node:fs'
import vm from 'node:vm'
const appSource=readFileSync(new URL('../js/atlas-script.js',import.meta.url),'utf8')
function routeHarness({teamRoute,user=null,member=false,exists=true,changeAfterLoad=false}={}) {
  const events=[], storage=new Map()
  const team={id:1}
  const target={id:7,teamId:1,isTeamNode:true}
  const ctx={
    routeApplySequence:0,readerSaveTimer:null,pendingReaderScroll:null,lessonFindMatch:null,
    currentUser:user,teamRecords:[team],canEdit:false,activeTeamId:null,activePublicSection:'global',detailOpen:false,selectedId:null,
    CACHE_KEYS:{pendingTeamRoute:'pending',activeTeam:'active',publicSection:'scope'},
    window:{location:{pathname:'/',hash:'#team-1-node-7/'+key}},
    localStorage:{setItem:(k,v)=>storage.set(k,v),removeItem:k=>storage.delete(k)},
    clearTimeout:()=>{},restorePendingTeamRouteIfNeeded:()=>{},teamNodeRouteFromLocation:()=>teamRoute,
    rememberPendingTeamRoute:()=>events.push('remember'),syncActiveNodeCollection:()=>events.push('sync'),
    setAccountPanel:()=>events.push('sign-in'),updateDocumentSeo:()=>{},membershipForTeam:()=>member?{}:null,
    setHomeRoute:()=>events.push('home'),alert:()=>events.push('denied'),renderAll:()=>{},
    loadActiveTeamAtlasNodes:async()=>{events.push('load');if(changeAfterLoad)ctx.currentUser=null},
    readableTeamAtlasNodes:()=>exists?[target]:[],
    restoreReaderDepartment:()=>{},clearFiltersForDeepLink:()=>{},clearEdgeSelection:()=>{},
    setNodeRoute:(node,opts)=>events.push(['route',node.id,opts.push]),
    queueReaderScroll:()=>events.push('section-scroll')
  }
  vm.createContext(ctx)
  const start=appSource.indexOf('async function applyRouteFromLocation('),end=appSource.indexOf('function openNodeDetail(',start)
  assert.ok(start>=0&&end>start)
  vm.runInContext(appSource.slice(start,end),ctx)
  return {ctx,events,run:()=>ctx.applyRouteFromLocation()}
}
test('real router function does not load Team data for signed-out or unauthorized section routes', async()=>{
  const teamRoute=parseTeamNodeHash('#team-1-node-7/'+key)
  const guest=routeHarness({teamRoute});assert.equal(await guest.run(),null);assert.ok(guest.events.includes('sign-in'));assert.ok(!guest.events.includes('load'))
  const denied=routeHarness({teamRoute,user:{id:'test'},member:false});assert.equal(await denied.run(),null);assert.ok(denied.events.includes('home'));assert.ok(!denied.events.includes('load'))
})
test('real router authorizes scoped Team loading, then checks again after async work',async()=>{
  const teamRoute=parseTeamNodeHash('#team-1-node-7/'+key)
  const valid=routeHarness({teamRoute,user:{id:'test'},member:true});assert.equal((await valid.run()).id,7);assert.equal(valid.events.filter(x=>x==='load').length,1);assert.ok(valid.events.includes('section-scroll'))
  const disappeared=routeHarness({teamRoute,user:{id:'test'},member:true,exists:false});assert.equal(await disappeared.run(),null);assert.ok(disappeared.events.includes('home'));assert.ok(!disappeared.events.includes('section-scroll'))
  const stale=routeHarness({teamRoute,user:{id:'test'},member:true,changeAfterLoad:true});assert.equal(await stale.run(),null);assert.ok(!stale.events.includes('section-scroll'));assert.equal(stale.ctx.detailOpen,false)
})
