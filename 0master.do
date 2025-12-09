**** master


*** this file is the master file for the project

clear all 
timer on 1



clear all
*** 
local computer_name "`c(username)'"



*** paths
global path "/Users/`computer_name'/Inrae EcoPub Dropbox/Clément Nedoncelle/shared_projects/Stage Thibaut/empirics/public"
global code "$path/code"


global raw "$path/data/raw"
global intermediate "$path/data/intermediate"
global final "$path/data/final"

global output "$path/output_june25"
global code "$path/code"

*** colors for graphes 
set scheme white_tableau




ssc install strkeep


shell rm -r "$intermediate"
mkdir "$intermediate" 


shell rm -r "$final"
mkdir "$final"

shell rm -r "$output"
mkdir "$output" 
 
*** individuals datasets 

cd "$code"
include 1accords.do

cd "$code"
include 2mtl.do

cd "$code"
include 3controls.do


/*
cd "$code"
include 3bisIV.do 
*/


** global datasets
cd "$code"
include 4datasets.do



*** analysis 
**** 



cd "$code"
include 5contentpaper_june25.do




*** robustness to weighting  /* this should be run at the end */ 
cd "$code"
include 4bis_datasets_weighting.do


	display "All Good."

