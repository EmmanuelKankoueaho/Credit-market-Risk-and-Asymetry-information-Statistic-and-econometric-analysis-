********************

****************BENIN*********************
cd "C:/MITACS/STAGE/DONNEES/BEN2021/BEN_2021_EHCVM-2_v01_M_STATA14"

* 1. Sections à l'unité individuelle
use s01_me_ben2021.dta, clear
merge 1:1 grappe menage vague membres__id using s02_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s03_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s04c_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s05_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s06_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague membres__id using s07a_2_me_ben2021.dta
drop _merge

* + Données complémentaires individuelles
/*use ehcvm_individu_ben2021.dta, clear
rename numind membres__id
save ehcvm_individunv_ben2021.dta

use master.dta, clear
count

use ehcvm_individunv_ben2021.dta, clear
count*/


merge 1:1 grappe menage vague membres__id using ehcvm_individunv_ben2021.dta
drop _merge
save "ben2021_indiv.dta", replace


* 2. Sections à l'unité ménage
use s00_me_ben2021.dta, clear
merge 1:1 grappe menage vague using s07a_1_me_ben2021.dta
drop _merge
*use s00_me_ben2021.dta, clear
merge 1:1 grappe menage vague using s08a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s10a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s11_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s13_1_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s18_1_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s20a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s20b_1_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s20c_me_ben2021.dta
drop _merge
* + Données complémentaires ménage
merge 1:1 grappe menage vague using ehcvm_menage_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_welfare_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_ponderations_ben2021.dta
drop _merge

merge 1:m grappe menage vague using s16a_me_ben2021.dta
drop _merge
merge m:m grappe menage vague using s10b_me_ben2021.dta
drop _merge
merge m:m grappe menage vague using s13_2_me_ben2021.dta
drop _merge


/*merge 1:1 grappe menage vague using s07b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09c_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09d_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09e_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s09f_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s10b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s12_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s13_2_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s14a_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s14b_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s15_me_ben2021.dta
drop _merge
merge 1:m grappe menage vague using s16b_me_ben2021.dta
drop _merge
merge 1:m grappe menage vague using s16c_me_ben2021.dta
drop _merge
merge 1:m grappe menage vague using s16d_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s17_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s18_2_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s18_3_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s19_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s20b_2_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using s20b_3_me_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_conso_ben2021.dta
drop _merge*/
/*merge 1:1 grappe menage vague using ehcvm_prix_ben2021.dta
drop _merge
* (NSU non communautaires)
merge 1:1 grappe menage vague using ehcvm_nsu_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_nsu_dep_ben2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_nsu_nat_ben2021.dta
drop _merge
* + Calorie
merge 1:1 grappe menage vague using calorie_conversion_wa_2021.dta
drop _merge*/
save "ben2021_menage.dta", replace

* 3. Fusion finale
use ben2021_indiv.dta, clear

merge m:m grappe menage vague using ben2021_menage.dta
drop _merge
gen pays = "BEN"
save "ben2021_complet.dta", replace

use ben2021_complet.dta, clear
browse





***************BURKINA-FASO*************
cd C:\MITACS\STAGE\DONNEES\BFA2021\BFA_2021_EHCVM-2_v01_M_Stata

* 1. Sections à l'unité individuelle
use s01_me_bfa2021.dta, clear
merge 1:1 grappe menage vague pid using s02_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s03_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04a_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04b_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague pid using s04c_me_bfa2021.dta
drop _merge

merge 1:1 grappe menage vague pid using s06_me_bfa2021.dta
drop _merge

* + Données complémentaires individuelles
/*use ehcvm_individu_bfa2021.dta, clear
rename numind membres__id
save ehcvm_individunv_bfa2021.dta*/



merge 1:1 grappe menage vague pid using ehcvm_individu_bfa2021.dta
drop _merge

merge 1:m grappe menage vague pid using s05_me_bfa2021.dta
drop _merge

save "bfa2021_indiv.dta", replace

* 2. Sections à l'unité ménage
use s00_me_bfa2021.dta, clear
merge 1:1 grappe menage vague using s07a_1_me_bfa2021.dta
drop _merge

merge 1:1 grappe menage vague using s08a_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s10a_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s11_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s13_1_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s18_1_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s20a_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s20b_1_me_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using s20c_me_bfa2021.dta
drop _merge



* + Données complémentaires ménage
merge 1:1 grappe menage vague using ehcvm_menage_bfa2021.dta
drop _merge
merge 1:1 grappe menage vague using ehcvm_welfare_2b_bfa2021.dta
drop _merge
/*merge 1:1 grappe menage vague using ehcvm_ponderations_bfa2021.dta
drop _merge*/

merge 1:m grappe menage vague using s16a_me_bfa2021.dta
drop _merge

merge 1:m grappe menage vague using s07a_2_me_bfa2021.dta
drop _merge 




save "bfa2021_menage.dta", replace

* 3. Fusion finale
use bfa2021_indiv.dta, clear
merge m:m grappe menage vague using bfa2021_menage.dta
drop _merge
gen pays = "BFA"
save "bfa2021_complet.dta", replace

use bfa2021_complet.dta, clear
browse






use ehcvm_individu_civ2021.dta, clear
rename numind membres__id
save ehcvm_individunv_civ2021.dta


use ehcvm_individu_gnb2021.dta, clear
rename numind membres__id
save ehcvm_individunv_gnb2021.dta


use ehcvm_individu_mli2021.dta, clear
rename numind membres__id
save ehcvm_individunv_mli2021.dta


use ehcvm_individu_ner2021.dta, clear
rename numind membres__id
save ehcvm_individunv_ner2021.dta


use ehcvm_individu_sen2021.dta, clear
rename numind membres__id
save ehcvm_individunv_sen2021.dta


use ehcvm_individu_tgo2021.dta, clear
rename numind membres__id
save ehcvm_individunv_tgo2021.dta