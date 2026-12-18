begin;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999536) is distinct from '15302d6be4b81a1e09830d3008bedd39' then raise exception 'Source changed: atlas_nodes/999536'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$


$audit$ from 8672 for 229) where project_id='ftc-main' and id=999536;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7149 for 195) where project_id='ftc-main' and id=999536;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4517 for 156) where project_id='ftc-main' and id=999536;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999536) is distinct from '0db9ff1f583e3efbcc5d36ea83f3bc7a' then raise exception 'Unexpected result: atlas_nodes/999536'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999537) is distinct from '887eb4b1ea59cb4a2aabca7c923c2dd1' then raise exception 'Source changed: atlas_nodes/999537'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4857 for 216) where project_id='ftc-main' and id=999537;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999537) is distinct from '0a89269159166d6449991b659d0be937' then raise exception 'Unexpected result: atlas_nodes/999537'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999538) is distinct from '5d22e62557a0c742956003d836609dce' then raise exception 'Source changed: atlas_nodes/999538'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7232 for 221) where project_id='ftc-main' and id=999538;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4320 for 184) where project_id='ftc-main' and id=999538;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999538) is distinct from '4ddeddac2d2dca62d4177d043db43d3d' then raise exception 'Unexpected result: atlas_nodes/999538'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999539) is distinct from 'e4358a5c2d7141a290c3cdb39038183b' then raise exception 'Source changed: atlas_nodes/999539'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8375 for 191) where project_id='ftc-main' and id=999539;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4432 for 192) where project_id='ftc-main' and id=999539;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999539) is distinct from '3e9e2d7d237fba7b551974efc4ef3172' then raise exception 'Unexpected result: atlas_nodes/999539'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999540) is distinct from '8998e86ba342d01eb0df001ce2b5187b' then raise exception 'Source changed: atlas_nodes/999540'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7145 for 194) where project_id='ftc-main' and id=999540;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4296 for 219) where project_id='ftc-main' and id=999540;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999540) is distinct from 'cea95b53f5526cba6511416b977e662f' then raise exception 'Unexpected result: atlas_nodes/999540'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999541) is distinct from 'fdd036d5c53912f8ca1ad534746f9e74' then raise exception 'Source changed: atlas_nodes/999541'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 11343 for 256) where project_id='ftc-main' and id=999541;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999541) is distinct from 'd13b2b0a63de6d39a186452e110893c7' then raise exception 'Unexpected result: atlas_nodes/999541'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999542) is distinct from '2840be6e1f9b04ddc79d6a82c51da3c6' then raise exception 'Source changed: atlas_nodes/999542'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 10684 for 259) where project_id='ftc-main' and id=999542;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999542) is distinct from '1d0a7fa4f1c1f4ce7b4b9c476d8479d7' then raise exception 'Unexpected result: atlas_nodes/999542'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999543) is distinct from 'f8ac962ba5ce20e906eca8c0a7132eaa' then raise exception 'Source changed: atlas_nodes/999543'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8206 for 253) where project_id='ftc-main' and id=999543;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999543) is distinct from '374b8b1fedd1f07e6fb966f8f0b5e6c9' then raise exception 'Unexpected result: atlas_nodes/999543'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999544) is distinct from 'aa4f0862ed76cc2dc9cecabf974f7333' then raise exception 'Source changed: atlas_nodes/999544'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8759 for 200) where project_id='ftc-main' and id=999544;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999544) is distinct from '2b2673b89cc851f48458cb5ac5870f41' then raise exception 'Unexpected result: atlas_nodes/999544'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999545) is distinct from '9047517f90a4ebe227713846784a6c0b' then raise exception 'Source changed: atlas_nodes/999545'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9257 for 229) where project_id='ftc-main' and id=999545;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999545) is distinct from '88e5c79ac3730e9e23f4a8c228928323' then raise exception 'Unexpected result: atlas_nodes/999545'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999546) is distinct from '8d98e09157a983a313de2a071826c8d5' then raise exception 'Source changed: atlas_nodes/999546'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 11204 for 200) where project_id='ftc-main' and id=999546;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999546) is distinct from '0d6515441250bb5797a1b771f6cf5f47' then raise exception 'Unexpected result: atlas_nodes/999546'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999547) is distinct from '66c48d9ff31dbb2cbb182e5ceb3c45a2' then raise exception 'Source changed: atlas_nodes/999547'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 16999 for 11) where project_id='ftc-main' and id=999547;
update public.atlas_nodes set content=overlay(content placing $audit$ documentația și probele pe date sintetice nu înlocuiesc verificarea pe configurația reală. Testele pe dispozitive și capturile proprii rămân de executat.$audit$ from 16826 for 168) where project_id='ftc-main' and id=999547;
update public.atlas_nodes set content=overlay(content placing $audit$Limitele validării:$audit$ from 16800 for 17) where project_id='ftc-main' and id=999547;
update public.atlas_nodes set content=overlay(content placing $audit$

</section>$audit$ from 16788 for 0) where project_id='ftc-main' and id=999547;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6567 for 234) where project_id='ftc-main' and id=999547;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999547) is distinct from 'ee125c2506bff695d437e1f456da9bf1' then raise exception 'Unexpected result: atlas_nodes/999547'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999549) is distinct from 'b6460d6dfd842f4724d2ac60111d8273' then raise exception 'Source changed: atlas_nodes/999549'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5992 for 207) where project_id='ftc-main' and id=999549;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999549) is distinct from '013ca739154d9b46ae8c996974a9a766' then raise exception 'Unexpected result: atlas_nodes/999549'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999550) is distinct from '2588102322c0240c0347cc832973ec9e' then raise exception 'Source changed: atlas_nodes/999550'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6650 for 197) where project_id='ftc-main' and id=999550;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999550) is distinct from '07c348ab365ab19078c76271f79d0ff2' then raise exception 'Unexpected result: atlas_nodes/999550'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999553) is distinct from '33eafcb2f8401ae917395f5d4c739a04' then raise exception 'Source changed: atlas_nodes/999553'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7120 for 239) where project_id='ftc-main' and id=999553;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999553) is distinct from 'd0ce800f86f0dbeba7fefeefe4cf66a2' then raise exception 'Unexpected result: atlas_nodes/999553'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999554) is distinct from 'c529d15442c92d72df6d2344ff6c706a' then raise exception 'Source changed: atlas_nodes/999554'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6833 for 219) where project_id='ftc-main' and id=999554;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999554) is distinct from '53b6ea98cc6df5cd48e2848cdf75bb36' then raise exception 'Unexpected result: atlas_nodes/999554'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999555) is distinct from 'cce2780a500ba9b40e682383563a4926' then raise exception 'Source changed: atlas_nodes/999555'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7215 for 237) where project_id='ftc-main' and id=999555;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999555) is distinct from '2e3f5d158d3f74aea5723cb09890651e' then raise exception 'Unexpected result: atlas_nodes/999555'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999556) is distinct from '0ce4c26462e49581237418ab6a7b423a' then raise exception 'Source changed: atlas_nodes/999556'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5742 for 208) where project_id='ftc-main' and id=999556;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999556) is distinct from 'aac07d171eddefecafd5b21337aec2c7' then raise exception 'Unexpected result: atlas_nodes/999556'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999557) is distinct from 'd0935b55d5a005ef470234184e354a5c' then raise exception 'Source changed: atlas_nodes/999557'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9082 for 142) where project_id='ftc-main' and id=999557;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6686 for 201) where project_id='ftc-main' and id=999557;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999557) is distinct from '14cf0f0e997142030b2261a9fb42cc78' then raise exception 'Unexpected result: atlas_nodes/999557'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999558) is distinct from '96f9dee61b70f83e09db863449d015ca' then raise exception 'Source changed: atlas_nodes/999558'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8565 for 244) where project_id='ftc-main' and id=999558;
update public.atlas_nodes set content=overlay(content placing $audit$Cu \(r&gt;0\), expresia este strict convexă în $audit$ from 6713 for 44) where project_id='ftc-main' and id=999558;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999558) is distinct from '065f35fc66c1319d3244ea02651fe4a3' then raise exception 'Unexpected result: atlas_nodes/999558'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999559) is distinct from '0ca8555188cad14656edfd5ac93fee01' then raise exception 'Source changed: atlas_nodes/999559'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8863 for 203) where project_id='ftc-main' and id=999559;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999559) is distinct from 'f50d10735268bfb75e50dd25dba2bec4' then raise exception 'Unexpected result: atlas_nodes/999559'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999560) is distinct from '2994ab7421117e7e06e92b914cf240ac' then raise exception 'Source changed: atlas_nodes/999560'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5384 for 234) where project_id='ftc-main' and id=999560;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999560) is distinct from '5ce3a572ed575c215b502d8376ed5fcf' then raise exception 'Unexpected result: atlas_nodes/999560'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999561) is distinct from 'ffcd5751b5d106cd7416de3d178c3214' then raise exception 'Source changed: atlas_nodes/999561'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8408 for 399) where project_id='ftc-main' and id=999561;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999561) is distinct from '9854d99aabeab9ecd3e8eb2f24464394' then raise exception 'Unexpected result: atlas_nodes/999561'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999562) is distinct from '93f92d360fee895bf6051137d4f85cc7' then raise exception 'Source changed: atlas_nodes/999562'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7700 for 262) where project_id='ftc-main' and id=999562;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999562) is distinct from 'bb0441b363fe34f69624cf846539a445' then raise exception 'Unexpected result: atlas_nodes/999562'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999563) is distinct from '620cc807aaa97029409af2b8a101bfef' then raise exception 'Source changed: atlas_nodes/999563'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9263 for 191) where project_id='ftc-main' and id=999563;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999563) is distinct from 'c59c4d830de8096ad4e882265c720d34' then raise exception 'Unexpected result: atlas_nodes/999563'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999564) is distinct from 'c482bbdabc2ed6fb87b7471f2ab954e5' then raise exception 'Source changed: atlas_nodes/999564'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8953 for 249) where project_id='ftc-main' and id=999564;
update public.atlas_nodes set content=overlay(content placing $audit$
\[
\rho_\delta(r)=
\begin{cases}
r^2/2,& |r|\le\delta,\\
\delta |r|-\delta^2/2,& |r|&gt;\delta .
\end{cases}
\]
$audit$ from 6849 for 110) where project_id='ftc-main' and id=999564;
update public.atlas_nodes set content=overlay(content placing $audit$În loc să forțăm contribuția fiecărei închideri să crească pătratic oricât de mare ar fi diferența, alegem o pierdere care crește liniar după un prag. Definim pierderea Huber cu pragul fără unitate \(\delta&gt;0\):$audit$ from 6634 for 211) where project_id='ftc-main' and id=999564;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999564) is distinct from '54cedf8e7bd26c0098a8dfe7eba16e5e' then raise exception 'Unexpected result: atlas_nodes/999564'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999565) is distinct from '20201a1bfccd7c3c243c7df6fbe016ff' then raise exception 'Source changed: atlas_nodes/999565'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9289 for 233) where project_id='ftc-main' and id=999565;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999565) is distinct from '1f8359fa8b9c487ad21e2d2ef2a7b5b6' then raise exception 'Unexpected result: atlas_nodes/999565'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999566) is distinct from '3a86e77f393a6b938f147b3c88d96b31' then raise exception 'Source changed: atlas_nodes/999566'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7739 for 244) where project_id='ftc-main' and id=999566;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999566) is distinct from '698f0fd22c9df61130e528bc7d078bbd' then raise exception 'Unexpected result: atlas_nodes/999566'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999567) is distinct from '744ed2bab52ed1d9080f649a6aeec4e1' then raise exception 'Source changed: atlas_nodes/999567'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7856 for 267) where project_id='ftc-main' and id=999567;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999567) is distinct from 'd5ec3085dcb200c5aa01c62b6fca4c2d' then raise exception 'Unexpected result: atlas_nodes/999567'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999568) is distinct from '1b03335db92f6f865e8ef878ac68b87c' then raise exception 'Source changed: atlas_nodes/999568'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8219 for 211) where project_id='ftc-main' and id=999568;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999568) is distinct from 'cd9f923d1a1a340e718b591b4092195d' then raise exception 'Unexpected result: atlas_nodes/999568'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999569) is distinct from 'f015e32df5438d12fe5c20e35c042215' then raise exception 'Source changed: atlas_nodes/999569'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8444 for 242) where project_id='ftc-main' and id=999569;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4671 for 208) where project_id='ftc-main' and id=999569;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999569) is distinct from '9c7c012f4638406ee1ceb99fee91c63d' then raise exception 'Unexpected result: atlas_nodes/999569'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999570) is distinct from '1643945ccafe354e3155049af8a7e33f' then raise exception 'Source changed: atlas_nodes/999570'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6698 for 178) where project_id='ftc-main' and id=999570;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 4080 for 151) where project_id='ftc-main' and id=999570;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999570) is distinct from '90a4331ed7398ec14ed2e091176f7687' then raise exception 'Unexpected result: atlas_nodes/999570'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999571) is distinct from 'cfb10f5869675799990445a4dbcd9554' then raise exception 'Source changed: atlas_nodes/999571'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 3941 for 152) where project_id='ftc-main' and id=999571;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999571) is distinct from '5e85b98a502c4521de76a66576e779af' then raise exception 'Unexpected result: atlas_nodes/999571'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '09d266c824b1d82e1240143aced35a0a' then raise exception 'Source changed: atlas_nodes/999573'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9151 for 217) where project_id='ftc-main' and id=999573;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999573) is distinct from '35ca46bf41ad1890d402bd1fbaa16d51' then raise exception 'Unexpected result: atlas_nodes/999573'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from 'f6dc0614509f176a43a734bc65ecb9f3' then raise exception 'Source changed: atlas_nodes/999574'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$<p><strong>Limitele validării:</strong> documentația și probele pe date sintetice nu înlocuiesc verificarea pe configurația reală. Testele pe dispozitive și capturile proprii rămân de executat.</p>
$audit$ from 71444 for 0) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 71157 for 265) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$


$audit$ from 62614 for 779) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 50380 for 315) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 49505 for 419) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 37521 for 342) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 36405 for 416) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 24032 for 273) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 23277 for 464) where project_id='ftc-main' and id=999574;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8546 for 229) where project_id='ftc-main' and id=999574;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999574) is distinct from '83cf61ff5672205a4eabe1eb40f5df87' then raise exception 'Unexpected result: atlas_nodes/999574'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999575) is distinct from 'fe42b8acb84fc215a5f2bbd1c0e2c6ca' then raise exception 'Source changed: atlas_nodes/999575'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8186 for 204) where project_id='ftc-main' and id=999575;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999575) is distinct from 'e446fc13bb9326781bb50fe10fae194e' then raise exception 'Unexpected result: atlas_nodes/999575'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999576) is distinct from 'ddfc49750628828756669bd23d7b161e' then raise exception 'Source changed: atlas_nodes/999576'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7212 for 181) where project_id='ftc-main' and id=999576;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999576) is distinct from 'e8e8e6cf3f0fa1186023b176db667fa1' then raise exception 'Unexpected result: atlas_nodes/999576'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999577) is distinct from '0834834f1f10d0224d5b7dcc420ad51e' then raise exception 'Source changed: atlas_nodes/999577'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9869 for 205) where project_id='ftc-main' and id=999577;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999577) is distinct from 'b8fbff3a275d10463ccb34d4b8d4cc40' then raise exception 'Unexpected result: atlas_nodes/999577'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999584) is distinct from 'a0e097f0dde481c3dc46e11bf948f28c' then raise exception 'Source changed: atlas_nodes/999584'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 19708 for 138) where project_id='ftc-main' and id=999584;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999584) is distinct from '14c2848f58e0d40d515bc3ca8908bfbc' then raise exception 'Unexpected result: atlas_nodes/999584'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999585) is distinct from '53a73e802efe623c4282a65d177973e1' then raise exception 'Source changed: atlas_nodes/999585'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9574 for 164) where project_id='ftc-main' and id=999585;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999585) is distinct from '9573d1665928225f8fb15aca344c53c7' then raise exception 'Unexpected result: atlas_nodes/999585'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '7f286416ddaa9640c47265cfd537c475' then raise exception 'Source changed: atlas_nodes/999586'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$$audit$ from 61445 for 11) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$ exemplele documentate și probele pe date sintetice nu certifică funcționarea pe robot. Testele pe dispozitive și capturile proprii rămân de executat; evaluarea capstone nu a fost administrată.$audit$ from 61237 for 203) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$Limitele validării:$audit$ from 61211 for 17) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$

</section>$audit$ from 61199 for 0) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 54526 for 264) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 46431 for 402) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$


$audit$ from 45219 for 847) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 18842 for 363) where project_id='ftc-main' and id=999586;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 16920 for 179) where project_id='ftc-main' and id=999586;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999586) is distinct from '154b25004853a2d2633e8ec70d81ccea' then raise exception 'Unexpected result: atlas_nodes/999586'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999587) is distinct from 'e4104fdda2901f7c5a2fb706c88b9fb2' then raise exception 'Source changed: atlas_nodes/999587'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 10654 for 247) where project_id='ftc-main' and id=999587;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999587) is distinct from '52624d27bb2c940dd6175a097ca0062b' then raise exception 'Unexpected result: atlas_nodes/999587'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999588) is distinct from '77ee4077c3c4b58faa6ab22c2cf89089' then raise exception 'Source changed: atlas_nodes/999588'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 30454 for 178) where project_id='ftc-main' and id=999588;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999588) is distinct from 'a0a2b50707d196057297940c89e8defc' then raise exception 'Unexpected result: atlas_nodes/999588'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999591) is distinct from 'e11e677db6ea9c496607860e892b0417' then raise exception 'Source changed: atlas_nodes/999591'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9355 for 239) where project_id='ftc-main' and id=999591;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999591) is distinct from 'd610783181d937bb6ba68f4375e75dd0' then raise exception 'Unexpected result: atlas_nodes/999591'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999594) is distinct from 'f9cfbb5493b7f85f847488d726c539b5' then raise exception 'Source changed: atlas_nodes/999594'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7211 for 189) where project_id='ftc-main' and id=999594;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999594) is distinct from 'b9e3f4e98472c5dfd45ff73da9d248e5' then raise exception 'Unexpected result: atlas_nodes/999594'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999620) is distinct from 'ec835b03c255362b004fb68a4a6e4828' then raise exception 'Source changed: atlas_nodes/999620'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 4841 for 173) where project_id='ftc-main' and id=999620;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999620) is distinct from '9488dc17d7f5852da95977315d1b9a47' then raise exception 'Unexpected result: atlas_nodes/999620'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999621) is distinct from 'f251cddbd71fe7a8f7a05b6659e4921a' then raise exception 'Source changed: atlas_nodes/999621'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 4895 for 237) where project_id='ftc-main' and id=999621;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999621) is distinct from '59ba321da0f586043494a8ffe0c05f54' then raise exception 'Unexpected result: atlas_nodes/999621'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999622) is distinct from '99f9089756381133496109ca520ae487' then raise exception 'Source changed: atlas_nodes/999622'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 4186 for 178) where project_id='ftc-main' and id=999622;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999622) is distinct from 'c7373ece365bde6bc55fdde167fb3927' then raise exception 'Unexpected result: atlas_nodes/999622'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999623) is distinct from 'f6253bf710fb61cdb0782ce50984ede1' then raise exception 'Source changed: atlas_nodes/999623'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5145 for 240) where project_id='ftc-main' and id=999623;
update public.atlas_nodes set content=overlay(content placing $audit$
\[
v_{\mathrm{lateral}}=\sqrt{\frac{A_N}{|\kappa|}},
\qquad |\kappa|&gt;0.
\]
$audit$ from 4124 for 76) where project_id='ftc-main' and id=999623;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999623) is distinct from 'd6ee9b3bccdc1090966a327785612da5' then raise exception 'Unexpected result: atlas_nodes/999623'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999624) is distinct from '90b41ae1acda4db778a851bc912b7d09' then raise exception 'Source changed: atlas_nodes/999624'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 4062 for 182) where project_id='ftc-main' and id=999624;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999624) is distinct from '724c693940b332998e335b1c3bf84d0c' then raise exception 'Unexpected result: atlas_nodes/999624'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999625) is distinct from 'a555d0acd1eea7fbbc066a31e320f76f' then raise exception 'Source changed: atlas_nodes/999625'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5331 for 255) where project_id='ftc-main' and id=999625;
update public.atlas_nodes set content=overlay(content placing $audit$Plafonul spune ce ai voie la o poziție. Pentru o mișcare care pleacă și se termină la viteză zero, trebuie să poți ajunge la fiecare viteză din profil și să poți frâna spre limitele care urmează. Folosim un model scalar cu limita tangențială \(A_T\) în ambele sensuri. Derivând pătratul vitezei în timp și folosind \(\mathrm ds/\mathrm dt=v\), pentru o porțiune parcursă cu \(v&gt;0\) avem \(\mathrm d(v^2)/\mathrm ds=2a_T\). Integrarea pe distanța \(\Delta s\), cu \(a_T\) constant, dă:$audit$ from 3733 for 484) where project_id='ftc-main' and id=999625;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999625) is distinct from '6521881b421a92299c065a9c0f96b535' then raise exception 'Unexpected result: atlas_nodes/999625'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999626) is distinct from 'd00399c87f714d1563a77db2521612f5' then raise exception 'Source changed: atlas_nodes/999626'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5695 for 236) where project_id='ftc-main' and id=999626;
update public.atlas_nodes set content=overlay(content placing $audit$În formula de mai sus, \(w_{\mathrm{ref}}&gt;0\) are aceeași unitate cu viteza normalizată și este constantă, astfel încât argumentul logaritmului este fără unitate. Când \(\varepsilon=0\), fracția este 1 și panta rămâne constantă. Dacă platoul este prea sus, \(\varepsilon&gt;0\), iar fracția se micșorează spre final și logaritmul se aplatizează. Dacă platoul ales este prea jos, panta devine mai abruptă înainte ca argumentul să ajungă la zero. După acel punct, logaritmul real nu mai poate fi calculat.$audit$ from 3164 for 500) where project_id='ftc-main' and id=999626;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999626) is distinct from '7d1b1999d6ec2d76de3af3d6db2e8203' then raise exception 'Unexpected result: atlas_nodes/999626'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999627) is distinct from '81aebd09d480f6648fea12b146593c76' then raise exception 'Source changed: atlas_nodes/999627'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 9673 for 221) where project_id='ftc-main' and id=999627;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999627) is distinct from 'b21da6764571d6f7cdb00720df76c41e' then raise exception 'Unexpected result: atlas_nodes/999627'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999628) is distinct from '3d948695430b349009777e9dbaeb888e' then raise exception 'Source changed: atlas_nodes/999628'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 5223 for 275) where project_id='ftc-main' and id=999628;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999628) is distinct from '08d5d3fa7c1dad63c31c6f45e1681bb9' then raise exception 'Unexpected result: atlas_nodes/999628'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999629) is distinct from '2653cdf2905c83e7c6710e5db22b687b' then raise exception 'Source changed: atlas_nodes/999629'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6539 for 271) where project_id='ftc-main' and id=999629;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999629) is distinct from '2cb8802c5058caa2a37a1fddff47a474' then raise exception 'Unexpected result: atlas_nodes/999629'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999630) is distinct from '0a8babb88f9fad6e68109b5fb1236149' then raise exception 'Source changed: atlas_nodes/999630'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 3781 for 265) where project_id='ftc-main' and id=999630;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999630) is distinct from '3a32b082f21404ee29638b71c5d3f1d2' then raise exception 'Unexpected result: atlas_nodes/999630'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999682) is distinct from 'f5053cc1d9fa02134cb5a97da1244510' then raise exception 'Source changed: atlas_nodes/999682'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 8518 for 185) where project_id='ftc-main' and id=999682;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999682) is distinct from '73b111af1f813967f3fa76d95296c11e' then raise exception 'Unexpected result: atlas_nodes/999682'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999686) is distinct from 'f9d3262f45abd20928438b13ae9741ec' then raise exception 'Source changed: atlas_nodes/999686'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 6068 for 252) where project_id='ftc-main' and id=999686;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999686) is distinct from 'c456153cff290226acffc3ff41d67b6d' then raise exception 'Unexpected result: atlas_nodes/999686'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999687) is distinct from '460ad110253e36ab4c0698a78116abd5' then raise exception 'Source changed: atlas_nodes/999687'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$Dacă un motor deconectat încetinește din cauza unei frecări vâscoase, viteza se pierde mai repede la început. O instrucțiune precum \(\dot y=-ky\) spune cum se schimbă viteza în fiecare clipă. \(y\) este o funcție necunoscută, \(\dot y\) este derivata ei în timp, iar \(k&gt;0\) are unitatea s⁻¹.$audit$ from 55 for 293) where project_id='ftc-main' and id=999687;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999687) is distinct from '721cca332d00946ecde42a3004a638eb' then raise exception 'Unexpected result: atlas_nodes/999687'; end if; end $guard$;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999688) is distinct from '1af1a649addcd36a20e737eefede180a' then raise exception 'Source changed: atlas_nodes/999688'; end if; end $guard$;
update public.atlas_nodes set content=overlay(content placing $audit$

$audit$ from 7646 for 228) where project_id='ftc-main' and id=999688;
update public.atlas_nodes set content=overlay(content placing $audit$Pentru \(\dot x=-kx\), cu \(k&gt;0\), echilibrul este zero. Alege \(V=x^2/2\). Ea este zero la origine și strict pozitivă oriunde altundeva. Derivând de-a lungul soluției prin regula lanțului, \(\dot V=x\dot x=-kx^2=-2kV\). O stare care pornește aproape de zero rămâne în intervalul unde \(V\) este sub valoarea inițială și se apropie de zero. În acest exemplu poți obține direct \(V(t)=V(0)e^{-2kt}\), fără să calculezi mai întâi x(t).$audit$ from 360 for 433) where project_id='ftc-main' and id=999688;
do $guard$ begin if (select md5(content) from public.atlas_nodes where project_id='ftc-main' and id=999688) is distinct from '9041cefd397a5bf629ecd741001faedc' then raise exception 'Unexpected result: atlas_nodes/999688'; end if; end $guard$;
commit;
