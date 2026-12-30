"""Offline Chromium regression for actual section/routing functions with a synthetic
reader and mocked authorization/loaders. Requires Python Playwright + Chromium.
No production credentials, network requests or real team data are used.
"""
from pathlib import Path
from playwright.sync_api import sync_playwright
import os

root = Path(__file__).resolve().parents[1]
source = (root/'js/atlas-script.js').read_text()
def extract(start, end):
    return source[source.index(start):source.index(end, source.index(start))]
# The exact application functions under test, not stand-ins for the sanitizer/routes.
code = '\n'.join([
    "import * as sections from '/js/atlas-sections.mjs';",
    "import {matchesReaderEntry,readerScrollPosition} from '/js/atlas-resume.js';",
    "const {sectionId,isSectionHeading,sectionAliases,parseTeamNodeHash,parsePublicNodeId,sectionRoutePath,sectionForNode,normalizeSectionAnchors,findSectionHeading,focusSectionHeading,resolveSectionLink}=sections;",
    """
const SITE_ORIGIN='https://ftcprogrammingatlas.com', HOME_PATH='/';
const CACHE_KEYS={pendingTeamRoute:'fixture-pending',activeTeam:'fixture-team',publicSection:'fixture-section'};
let pendingReaderScroll=null,routeApplySequence=0,readerSaveTimer=null,lessonFindMatch=null,
  activeDepartmentId=1, activeDepartmentScope='global', currentUser=null, canEdit=false,
  activeTeamId=null, activePublicSection='global', detailOpen=false, publicIndexReady=true,
  selectedId=null, atlasEnglish=true, searchQuery='', categoryFilterId=null,difficultyFilterId=null,tagFilterIds=new Set(),searchInput=null;
let loads=0, accountPanel=false, alerts=[], membership=false, isAtlasLoading=false;
const publicNodes=[{id:42,title:'Example',sourceTitle:'Example',isTeamNode:false,contentLoaded:true,attachmentsLoaded:true}];
const teamNode={id:7,teamId:1,sourcePublicNodeId:42,title:'Team Example',isTeamNode:true,contentLoaded:true,attachmentsLoaded:true};
const teamRecords=[{id:1,name:'Fixture'}];
const detailPanel=document.getElementById('panel');
function selectedNode(){return activePublicSection==='team' ? (selectedId===7?teamNode:null) : publicNodes.find(n=>n.id===selectedId)}
function findNode(id){return publicNodes.find(n=>n.id===id)}
function rememberRecentNode(){}
function currentTeamRecord(){return teamRecords[0]}
function updateDocumentSeo(){}
function currentDepartmentScope(){return activePublicSection}
function nodeDepartmentIds(){return [1]}
function currentViewDepartments(){return [{id:1}]}
function activateDepartmentForNode(){}
function clearEdgeSelection(){}
function syncActiveNodeCollection(){}
function setAccountPanel(value){accountPanel=value}
function membershipForTeam(id){return membership && id===1?{}:null}
function readableTeamAtlasNodes(){return membership && activeTeamId===1?[teamNode]:[]}
async function loadActiveTeamAtlasNodes(){loads++; await new Promise(resolve=>setTimeout(resolve,15))}
function queueTeamNodeDetailHydration(){}
function protectAtlasMathHtml(value){return value}
function renderInlineEmbed(){return '<figure>fixture media</figure>'}
function centerOnNode(){}
function restoreOrFitMap(){}
function renderAll(){renderDetailPanel()}
window.alert=value=>alerts.push(value)
function lessonText(lang){
 return '<h2 id="atlas-section-first">'+(lang?'First':'Prima')+'</h2>'+
 '<p>'+('Context '.repeat(400))+'</p>'+
 '<h2 id="atlas-section-rate-of-change" data-atlas-section-aliases="atlas-section-old">'+(lang?'Rate of change':'Rata de variație')+'</h2><p>'+('Theory '.repeat(500))+'</p>'+
 '<h3 id="atlas-section-next">'+(lang?'Next':'Urmează')+'</h3><p>'+('End '.repeat(500))+'</p>'
}
function renderDetailPanel() {
 const node=selectedNode()
 if(!node||!detailOpen){detailPanel.replaceChildren();return}
 detailPanel.dataset.lessonPath=nodeRoutePath(node)
 detailPanel.innerHTML='<div class="detail-content"><details id="detailOutlineCard"><summary>Contents</summary><nav id="detailOutlineList"></nav></details><div id="detailSectionStatus" hidden role="status"></div><div class="doc-text rich">'+
 (node.contentLoaded?renderRichDocumentationWithEmbeds({...node,content:lessonText(atlasEnglish)}):'Loading')+'</div></div>'
 hydrateDetailDocumentationOutline()
 if(pendingReaderScroll) resumeReaderScroll(node,detailPanel.querySelector('.detail-content'),0)
}
""",
    extract('function slugifyNodeTitle(', 'function setHeadContent('),
    extract('function replaceRouteState(', 'function openNodeDetail('),
    extract('const RICH_TEXT_ALLOWED_TAGS =', 'function plainTextToRichHtml('),
    extract('function renderRichDocumentationWithEmbeds(', 'async function openTeamEnglishEditor('),
    extract('function hydrateDetailDocumentationOutline()', 'function isDocumentationMetaOpen()'),
    extract("window.addEventListener('popstate', async () => {", 'function flushAtlasResumeState()'),
    """
window.fixture={
 async route(path, {user=false,member=false,lang=true,loaded=true,attachments=true}={}){
   currentUser=user?{id:'fixture-user'}:null;membership=member;atlasEnglish=lang;
   publicNodes[0].contentLoaded=loaded;teamNode.contentLoaded=loaded;
   publicNodes[0].attachmentsLoaded=attachments;teamNode.attachmentsLoaded=attachments;
   accountPanel=false;alerts=[];loads=0;localStorage.clear();
   history.replaceState(null,'',path);let result=await applyRouteFromLocation();renderDetailPanel();
   return {id:result?.id??null,loads,accountPanel,alerts,hash:location.hash}
 },
 state(){return {hash:location.hash,path:location.pathname,focus:document.activeElement?.id,top:detailPanel.querySelector('.detail-content')?.scrollTop??-1,team:activeTeamId,notice:detailPanel.querySelector('#detailSectionStatus')?.textContent??'',pending:!!pendingReaderScroll}},
 finish(){const n=selectedNode();n.contentLoaded=true;n.attachmentsLoaded=true;renderDetailPanel();return this.state()},
 switchLanguage(){atlasEnglish=!atlasEnglish;queueReaderScroll(selectedNode());renderDetailPanel();return this.state()},
 sanitize:html=>sanitizeRichHtml(html),
 rich:(html)=>renderRichDocumentationWithEmbeds({...selectedNode(),content:html})
}
"""
])
html='''<!doctype html><meta charset="utf-8"><style>
body{margin:0}.detail-content{height:80vh;overflow:auto;padding:12px;box-sizing:border-box}
.doc-text{line-height:1.55}.doc-text p{margin:0 0 20px}
.detail-outline-link{display:block}[hidden]{display:none!important}
</style><main id="panel"></main><script type="module" src="/fixture.mjs"></script>'''
with sync_playwright() as pw:
    browser=pw.chromium.launch(executable_path=os.environ.get('CHROMIUM_BIN','/usr/bin/chromium'),headless=True,args=['--no-sandbox'])
    for width,height in [(1280,800),(390,844)]:
        page=browser.new_page(viewport={'width':width,'height':height})
        errors=[]
        page.on('pageerror',lambda e: errors.append(str(e)))
        def respond(route):
            from urllib.parse import urlparse
            path=urlparse(route.request.url).path
            if path=='/fixture.mjs': route.fulfill(content_type='application/javascript',body=code)
            elif path in ['/js/atlas-sections.mjs','/js/atlas-resume.js']: route.fulfill(content_type='application/javascript',body=(root/path.lstrip('/')).read_text())
            else: route.fulfill(content_type='text/html',body=html)
        page.route('http://atlas.test/**',respond)
        page.goto('http://atlas.test/')
        page.wait_for_function('!!window.fixture')
        state=lambda: page.evaluate('fixture.state()')
        route=lambda path,opts={}: page.evaluate('([p,o])=>fixture.route(p,o)',[path,opts])
        key='#atlas-section-rate-of-change'
        assert route('/node/42'+key,{'loaded':False})['id']==42
        assert state()['pending'] and state()['focus']!='atlas-section-rate-of-change'
        assert page.evaluate('fixture.finish()')['focus']=='atlas-section-rate-of-change'
        assert state()['top']>100 and state()['hash']==key
        assert page.evaluate('fixture.switchLanguage()')['focus']=='atlas-section-rate-of-change'
        assert page.locator('#atlas-section-rate-of-change').inner_text()=='Rata de variație'
        assert route('/node/42#atlas-section-old')['id']==42 and state()['focus']=='atlas-section-rate-of-change'
        page.locator('#detailOutlineCard summary').click()
        page.get_by_role('link',name='Next',exact=True).click()
        assert state()['hash']=='#atlas-section-next' and state()['focus']=='atlas-section-next'
        page.go_back()
        page.wait_for_function("document.activeElement.id==='atlas-section-rate-of-change'")
        page.go_forward()
        page.wait_for_function("document.activeElement.id==='atlas-section-next'")
        assert route('/node/42#atlas-section-missing')['id']==42 and 'not available' in state()['notice']
        ans=route('/#team-1-node-7/atlas-section-rate-of-change')
        assert ans['id'] is None and ans['loads']==0 and ans['accountPanel']
        ans=route('/#team-1-node-7/atlas-section-rate-of-change',{'user':True})
        assert ans['id'] is None and ans['loads']==0 and ans['alerts'] and ans['hash']==''
        ans=route('/#team-1-node-7/atlas-section-rate-of-change',{'user':True,'member':True,'attachments':False})
        assert ans['id']==7 and ans['loads']==1 and state()['focus']=='atlas-section-rate-of-change' and state()['pending']
        assert page.evaluate('fixture.finish()')['focus']=='atlas-section-rate-of-change' and not state()['pending']
        assert state()['top']>100
        assert 'href="/#team-1-node-7/atlas-section-rate-of-change"' in page.evaluate("fixture.rich('<a href=\"/node/42#atlas-section-rate-of-change\">Reminder</a>')")
        assert '(Global)' in page.evaluate("fixture.rich('<a href=\"/node/99#atlas-section-rate-of-change\">Reminder</a>')")
        assert route('/#team-1-node-7/atlas-section-missing',{'user':True,'member':True})['id']==7
        assert page.locator('#detailSectionStatus a').get_attribute('href')=='/node/42/example#atlas-section-missing'
        safe=page.evaluate("""fixture.sanitize('<h2 id="atlas-section-ok" onclick="alert(1)" style="color:red">Hi</h2><p id="atlas-section-bad">P</p><h3 id="detailCloseBtn">UI</h3><h2 id="atlas-section-dupe">A</h2><h2 id="atlas-section-dupe">B</h2><script>alert(1)</script><a href="javascript:alert(1)">unsafe</a>')""")
        assert 'id="atlas-section-ok"' in safe and not any(x in safe for x in ('onclick','style=','atlas-section-bad','detailCloseBtn','atlas-section-dupe','<script','javascript:'))
        assert not errors,errors
        print(f'PASS Chromium {width}x{height}: deferred content/attachments, scroll + focus, EN/RO, alias, Back/Forward, missing fallback, anonymous/denied/authorized mock Team routes, remap, sanitizer')
        page.close()
    browser.close()
