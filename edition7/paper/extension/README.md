# Adding one contact after compression

This package extends the proof in `eden-v7-physical-radii.zip`. The additional inequality comes from the permitted pair (1,8,8,38673,35953). Adding that same inequality to the 17-row and 75-row systems breaks equality of their unrestricted integer optima. The new maxima are 71,854,272,726 and 71,808,042,925. Every maximizer of the first violates row 14 of the original file, even if one replaces the displayed witness.

* `ExtraGates7` and `ExtraCell17` through `ExtraCell19` prove admissibility, support and the full expression of three physical tests. Row numbers in `input76.json` start at zero. Two rows are already in the larger list, at indices 14 and 20. The new contact is at index 75.
* `ExtraBound7` verifies the two integer upper bounds, using the original contact inequalities at unrounded prices. It proves that any integer change accepted by all physical tests has speed numerator at most 244709102146826103. At positive speed its price exceeds 0.40864846923429. This does not give a lower bound on the time constant.
* `ContactSplit7` gives exact integer witnesses and the uniform violation. A positive linear combination of the smaller system, row 14, and the inequality on gain proves strict negativity of the row at every maximizing point.
* `ExtraStatement7` states the restriction directly using rectangular weights. A control shows why exchanging ordinary labels can preserve geometry while changing the masses. The negative tests include changes to heights instead.

For the rational checks alone use `python3.12 -IB -S arithmetic.py`. For kernel replay use the Lean 4.33.1 environment of the main verification package. Set KIT to the extracted physical-radii package and CONTACTS to its successful proof work directory, including its complete fresh replay. Choose an unused directory WORK outside both and outside this package. Keep the same environment as for CONTACTS.

~~~sh
python3.12 -IB -S verify_split.py "$KIT" "$CONTACTS" "$WORK" --portable
python3.12 -IB -S verify_split.py "$KIT" "$CONTACTS" "$WORK" --portable --check
~~~

Omit `--portable` with the exact reference binaries and library objects. The first command validates the 102-module parent, builds the seven new modules, checks 41 additional axiom answers, reviews 17 deliberate type mismatches and invokes `leanchecker -v --fresh ExtraStatement7` on the entire 109-module closure. The second command rereads the evidence. Preserve completed modules after an interruption. The kernel process itself has no disk checkpoint.

The search on 76 rows used two independently computed optima. The mathematical result depends on the exact witnesses and the identities compiled in Lean. All Python checks use integers or rational arithmetic. The upper witness of the main article is unchanged. See the paper for attribution to the input constructions and details of the internal OpenResearch checks.
