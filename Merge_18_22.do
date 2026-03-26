*************FUSIO PANEL 2018/2022
************AVOIR LA BASE DE 2018 JUSTE AVEC LES VARIABLES DE 2022
* Étape 1 : charger proba18.dta et stocker ses variables
use "C:\MITACS\STAGE\DONNEES\base2018\proba18.dta", clear
ds
local vars18 `r(varlist)'

* Étape 2 : charger proba22.dta et stocker ses variables
use "C:\MITACS\STAGE\DONNEES\bases\proba22.dta", clear
ds
local vars22 `r(varlist)'

* Étape 3 : identifier les variables communes
local commonvars
foreach v of local vars22 {
    if wordcount("`vars18'") > 0 & strpos("`vars18'", "`v'") {
        local commonvars `commonvars' `v'
    }
}

* Étape 4 : extraire les variables communes depuis proba22.dta
use "C:\MITACS\STAGE\DONNEES\base2018\proba18.dta", clear
keep `commonvars'
save vars_communes_18_22.dta, replace

*****************FUSION
cd "C:\MITACS\STAGE\DONNEES\bases"
****1. Ajouter la variable year dans chaque base
* Base 2018
use vars_communes_18_22.dta, clear
gen ye = 2018
save vars_communes_18_22_ye.dta, replace

* Base 2022
use proba22.dta, clear
gen ye = 2022
save proba22_ye.dta, replace

****************************************************************************************************************************************************************************************

use vars_communes_18_22_ye.dta, clear
use proba22_ye.dta, clear

use vars_communes_18_22_ye.dta, clear
describe
log using vars_communes_desc.txt, replace
describe
log close

use proba22_ye.dta, clear
describe
log using proba22_ye.txt, replace
describe
log close

*******************************************************
* Harmonisation des types de variables dans proba22_ye
*******************************************************
use proba22_ye.dta, clear

* Conversion de variables en string (doivent correspondre à str dans l'autre base)
tostring IDIND grappe_r menage_r numind_r grappe menage ea em s01q03c, replace

* Conversion en double pour correspondance avec vars_communes
recast double s06q05 s03q37__3 s02q01__2 s02q32

* Sauvegarde du fichier corrigé
save "proba22_ye_str.dta", replace

*********************************************************
* Harmonisation dans vars_communes_18_22_ye (si nécessaire)
*********************************************************
use vars_communes_18_22_ye.dta, clear

* Conversion en string pour correspondre à proba22
tostring em s01q03c, replace

* Sauvegarde du fichier corrigé
save "vars_communes_18_22_str.dta", replace

********************
* Append final
********************
use vars_communes_18_22_str.dta, clear
append using proba22_ye_str.dta

* Sauvegarde du fichier final combiné
save "fichier_combine.dta", replace
use fichier_combine.dta, clear


/*egen id_num = group(IDIND)
xtset id_num ye

save panel_final.dta, replace











use vars_communes_18_22_ye.dta, clear
append using proba22_ye.dta*/

