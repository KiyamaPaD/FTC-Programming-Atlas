import { test } from 'node:test'
import assert from 'node:assert/strict'
import { fetchPublicTranslations } from '../js/atlas-translations.mjs'
const options={origin:'https://example.test',projectId:'ftc-main',key:'public-key'}
test('Public metadata continues beyond a full page and excludes lesson bodies',async()=>{
 const calls=[]
 const rows=await fetchPublicTranslations({...options,fetcher:async url=>{calls.push(url);return{ok:true,json:async()=>calls.length===1?Array.from({length:500},(_,id)=>({id})): [{entity_type:'announcement',entity_id:99,field_name:'title',value:'TU14'}]}}})
 assert.equal(rows.length,501);assert.equal(calls.length,2)
 assert.equal(calls[0].searchParams.get('or'),'(entity_type.neq.node,field_name.neq.content)')
 assert.equal(calls[1].searchParams.get('offset'),'500')
})
test('An explicit editor request loads only that public node and rejects failed requests',async()=>{
 let actual
 await fetchPublicTranslations({...options,nodeId:7,fetcher:async url=>{actual=url;return{ok:true,json:async()=>[]}}})
 assert.equal(actual.searchParams.get('entity_id'),'eq.7');assert.equal(actual.searchParams.get('entity_type'),'eq.node');assert.equal(actual.searchParams.has('or'),false)
 await assert.rejects(fetchPublicTranslations({...options,fetcher:async()=>({ok:false,status:500})}),/HTTP 500/)
})
