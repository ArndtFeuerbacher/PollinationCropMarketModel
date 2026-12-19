* Builds conversion_matrix_revised.gdx from conversion_matrix_revised.csv (k,j,value), with domain check against the model sets.
* Run from this folder: gams build_conversion_matrix_gdx.gms idir=..
$include ../Model_sets.inc
Parameter ConversionMatrix(k,j) Revised conversion matrix: tonnes of primary crop k per tonne of traded item j /
$ondelim
$include conversion_matrix_revised.csv
$offdelim
/;
execute_unload 'conversion_matrix_revised.gdx', ConversionMatrix;
