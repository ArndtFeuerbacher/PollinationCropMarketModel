# Revised conversion matrix

`ConversionMatrix(k,j)` converts traded quantities of item `j` (FAOSTAT trade item, tonnes) into tonnes of primary
crop `k`, so that trade is measured on the same basis as production:

```
FAOexport(i,k,year) = SUM(j, ConversionMatrix(k,j) * FAOexport_allitems(i,j,year));
```

This folder contains a revised version of the matrix. `Main file.gms` loads it by default. Run with
`--convmatrix=original` to use the matrix as originally published and reproduce the results reported in
Feuerbacher (2025). The published code and data are also available as release `v1.0-published`.

## Files

| File | Content |
|---|---|
| `conversion_matrix_revised.xlsx` | Full documentation. Sheet `conversion_matrix` holds the values (layout of sheet `conversion_matrix` in `datainput.xlsx`). `New_matrix_labeled` shows the matrix with item names and the pollinator dependency ratio of each crop (column A). `Factors` lists every coefficient with yields, source and page. `Methodology` documents the allocation and its reconciliation checks. `Assumptions` holds all non-FAO inputs. |
| `conversion_matrix_revised.csv` | The same values as `k,j,value` (zeros omitted). |
| `conversion_matrix_revised.gdx` | The same values as a GAMS parameter, built with `build_conversion_matrix_gdx.gms`. |

## Method

**Coverage.** Every crop-derived trade item in the model data is mapped to its primary crop along the processing
routes of the FAO commodity trees. Animal products and aggregate categories (e.g. "Cereals, primary") are not
converted.

**Physical yields.** In order of preference:

1. FAO world average ("w.") from the commodity trees in FAO, *Technical Conversion Factors for Agricultural
   Commodities* (tcf.pdf, https://www.fao.org/fileadmin/templates/ess/documents/methodology/tcf.pdf);
2. FAO approximate rate ("≈") from the commodity trees;
3. where the trees give only ranges or bounds: the FAO country tables or an explicit assumption, marked as such in
   `Factors` column I.

Coffee uses the green-bean equivalents of the International Coffee Agreement. Tea uses the green-leaf to made-tea
ratio of the Sri Lanka Tea Board. Both are listed in sheet `Guide`.

**Joint products.** Where one primary input yields several products (oil and cake, palm oil and palm kernels, cocoa
butter, powder and shells, flour and bran), the input is allocated in proportion to the output masses of a fixed
product basket. Each product of the basket then has the coefficient 1/S, with S the sum of the output yields. The
complete output of one batch therefore adds up to exactly one unit of the primary crop, and no crop is counted twice.
Intermediates (e.g. palm kernels, cocoa paste) inherit the shares of their products. Oils have no production of their
own in the model data and are converted to the oilseed or fruit.

**Mixtures.** Margarine (oil content from FAO: 113% margarine and shortening per unit of oil) and chocolate
(cocoa-liquor share consistent with FAO: 1 t chocolate ≈ 0.5 t cocoa beans) are split by recipe. Flour and bran of
pulses are split by world production shares of the pulse crops (FAOprod, 2022). Recipe shares are listed in
`Assumptions`.

## Effect on the results

With the revised matrix, global welfare, price and nutrient results change by less than 0.3% (Model D welfare by
3.2%); regional results change for some regions, mainly in Model D. A comparison of all reported results is provided
in `../SensitivityAnalysis/Results_original_vs_revised_matrix.xlsx`. Sheet `Factors` of
`conversion_matrix_revised.xlsx` lists the published and the revised coefficient of every entry (columns Q and H).
