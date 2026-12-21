import { test } from 'node:test'
import assert from 'node:assert/strict'
import { atlasLanguageScope, readAtlasLanguage, saveAtlasLanguage, persistAtlasLanguage, syncAtlasLanguageUser } from '../js/atlas-language.mjs'
function fixture(values={}, location={pathname:'/',search:'',hash:''}) {
 const data=new Map(Object.entries(values)); const storage={getItem:k=>data.get(k)||null,setItem:(k,v)=>data.set(k,v)}
 return {storage,location}
}
test('English is the default even with a legacy Romanian preference',()=>{
 assert.equal(readAtlasLanguage(fixture({ftc_atlas_language_v1:'ro'})),'en')
})
test('InfotronX defaults to Romanian without affecting Global or another team',()=>{
 const f=fixture({ftc_atlas_active_team_v1:'1',ftc_atlas_primary_section_v2:'team'})
 assert.equal(atlasLanguageScope(f.location,f.storage),'team:1');assert.equal(readAtlasLanguage(f),'ro')
 assert.equal(readAtlasLanguage({...f,scope:'global'}),'en');assert.equal(readAtlasLanguage({...f,scope:'team:9'}),'en')
})
test('A manual choice is remembered in its own workspace',()=>{
 const f=fixture();saveAtlasLanguage('ro',{...f,scope:'global'})
 assert.equal(readAtlasLanguage({...f,scope:'global'}),'ro');assert.equal(readAtlasLanguage({...f,scope:'team:2'}),'en')
 saveAtlasLanguage('en',{...f,scope:'team:1'});assert.equal(readAtlasLanguage({...f,scope:'team:1'}),'en')
})
test('Deep links, study pages and URL overrides share the resolver',()=>{
 const f=fixture({ftc_atlas_active_team_v1:'1',ftc_atlas_primary_section_v2:'team'})
 assert.equal(readAtlasLanguage({...f,location:{pathname:'/node/999521',search:'',hash:''}}),'en')
 assert.equal(readAtlasLanguage({...f,location:{pathname:'/study-library.html',search:'?team=1',hash:''}}),'ro')
 assert.equal(readAtlasLanguage({...f,location:{pathname:'/',search:'',hash:'#team-9-node-7'}}),'en')
 assert.equal(readAtlasLanguage({...f,location:{pathname:'/',search:'?lang=ro',hash:''},scope:'global'}),'ro')
 assert.equal(readAtlasLanguage({...f,scope:'global',allowQuery:false}),'en')
})
test('Unavailable storage does not prevent reading the default',()=>{
 assert.equal(readAtlasLanguage({location:{},storage:{getItem(){throw Error()}}}),'en')
})
test('Cleared or unavailable team contexts return to a stable Global default',()=>{
 const f=fixture({ftc_atlas_active_team_v1:'1',ftc_atlas_primary_section_v2:'team'})
 assert.equal(readAtlasLanguage(f),'ro')
 f.storage.setItem('ftc_atlas_primary_section_v2','announcements')
 assert.equal(readAtlasLanguage(f),'en');assert.equal(readAtlasLanguage(f),'en')
 f.storage.setItem('ftc_atlas_primary_section_v2','team')
 f.storage.setItem('ftc_atlas_active_team_v1','9')
 assert.equal(readAtlasLanguage(f),'en')
})

test('Authenticated account preferences do not inherit guest or other account choices',()=>{
 const f=fixture({'ftc_atlas_language_v2:global':'ro'})
 const user={id:'a',user_metadata:{atlas_language_preferences_v2:{global:'en','team:1':'en'}}}
 assert.equal(readAtlasLanguage({...f,user,scope:'global'}),'en')
 assert.equal(readAtlasLanguage({...f,user,scope:'team:1'}),'en')
 assert.equal(readAtlasLanguage({...f,user:{id:'b'},scope:'team:1'}),'ro')
 assert.equal(readAtlasLanguage({...f,user:null,scope:'global'}),'ro')
})
test('Persists only the chosen workspace in authenticated metadata, preserving other choices',async()=>{
 const f=fixture(), user={id:'a',user_metadata:{atlas_language_preferences_v2:{global:'ro'}}}
 let received
 const client={auth:{getSession:async()=>({data:{session:{user}}}),getUser:async()=>({data:{user}}),updateUser:async({data})=>{received=data;return {data:{user:{...user,user_metadata:data}}}}}}
 assert.equal(await persistAtlasLanguage('en',{...f,scope:'team:1',client}),true)
 assert.deepEqual(received.atlas_language_preferences_v2,{global:'ro','team:1':'en'})
 assert.equal(f.storage.getItem('ftc_atlas_language_v2:team:1'),null)
})
test('Failed authenticated persistence rejects rather than pretending it was saved',async()=>{
 const f=fixture(), user={id:'a'}
 const client={auth:{getSession:async()=>({data:{session:{user}}}),getUser:async()=>({data:{user}}),updateUser:async()=>({error:new Error('failed')})}}
 await assert.rejects(persistAtlasLanguage('ro',{...f,scope:'global',client}),/failed/)
})
