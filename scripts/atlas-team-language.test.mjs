import assert from 'node:assert/strict'
import test from 'node:test'
import { teamEnglishEnabled, teamUsesEnglish, teamDisplayTitle, teamEnglishDocument } from '../js/atlas-team-language.mjs'

test('Romanian-only team retains its source with an English interface', () => {
 const n={isTeamNode:true,title:'Sursa',englishTitle:'English',englishCurrent:true,englishContent:'<p>EN</p>'}
 assert.equal(teamEnglishEnabled({documentationLanguage:'ro'}),false)
 assert.equal(teamUsesEnglish(n,{documentationLanguage:'ro'},true),false)
 assert.equal(teamDisplayTitle(n,{documentationLanguage:'ro'},true),'Sursa')
})
test('Team English presentation preserves source, code and private asset IDs', () => {
 const n={isTeamNode:true,title:'Sursa',content:'<p>RO</p>',englishTitle:'English',englishCurrent:true,englishContent:'<p>EN</p>',codeSnippets:[{id:7,code:'x();',title:'Cod',description:'RO',englishTitle:'Code',englishDescription:'EN'}],media:[{id:9,title:'Poză',caption:'RO',englishTitle:'Image',englishCaption:'EN'}]}
 const t={documentationLanguage:'bilingual'},d=teamEnglishDocument(n)
 assert.equal(teamDisplayTitle(n,t,true),'English');assert.equal(teamDisplayTitle(n,t,false),'Sursa')
 assert.equal(d.content,'<p>EN</p>');assert.equal(n.content,'<p>RO</p>');assert.equal(n.codeSnippets[0].title,'Cod')
 assert.equal(d.codeSnippets[0].id,7);assert.equal(d.codeSnippets[0].code,'x();');assert.equal(d.media[0].caption,'EN')
 n.englishCurrent=false
 assert.equal(teamEnglishDocument(n).content,'<p>EN</p>');assert.equal(teamDisplayTitle(n,t,true),'English')
})
test('Missing English keeps the original document', () => {
 const n={isTeamNode:true,title:'Sursa',englishCurrent:false,englishContent:''}
 assert.equal(teamUsesEnglish(n,{documentationLanguage:'bilingual'},true),false)
 assert.equal(teamEnglishDocument(n),null)
})
