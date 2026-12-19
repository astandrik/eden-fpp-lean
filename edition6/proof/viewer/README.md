# Offline proof reader

Open [eden-fpp-v6-map.html](../eden-fpp-v6-map.html) in a browser with JavaScript enabled. No server, network connection or package installation is needed. The language button switches between English and Russian. The selected declaration and language are preserved in the URL fragment, so a bookmark can point directly to a theorem.

The four large buttons select the lower bound, the upper bound, the million-step statement and the stopping rule. Use the smaller menu for results such as the earlier windows, the common probability field and uniqueness. You can also search by any declaration or module name in the recorded graph. Press Enter for the first match and Escape to clear the search. For the 16 principal statements, expand **Exact Lean type and axioms** to see the actual checked type and allowed axiom list from the reference run.

## Two examples

* Choose the lower side with gap 0 and marks 1 and 2. Both possible donor sides are needed. The four buttons give the central proof, the fitted matrix and the two separate comparisons. At gap 16 only mark zero is needed on the lower leader.
* Choose the upper side with gap 0 and indices 0 and 10. The numerical comparison uses matrix 170 with endpoint 4. It must use the maximum of the first 13 entries when projecting the left boundary. The two navigation buttons give the comparison and the theorem about that matrix.

A dependency arrow goes from a declaration to something it references. The default filter follows occurrences in declaration values. Clear the checkbox to include links that occur only in types or structural declarations. The letters are V for value only, T for type only, B for both and S for structural. The displayed path starts at the joint result when possible. Some results and controls are independent roots. The graph contains the recorded closure of inspected roots, including controls, so its count of module owners can differ from the number of build inputs.

Lean can generate an equation theorem when another file asks for the defining equation. For instance, `Carry.packed.eq_1` can be reported under `SepDigits` while its underlying definition `Carry.packed` belongs to `Carry`. The viewer retains the reported owner and links to the underlying definition when it differs. This common equation does not import the lower numerical certificate into the upper proof. See the ownership checks in [audit.json](../reference/audit/audit.json).

The article section numbers are reading aids. Selected small source files are embedded. For larger files and files reconstructed from external material, the page gives the path and hash of the exact compilation input. The complete local graph is [proof.tsv](../reference/audit/proof.tsv). Its first three fields are module, kind and declaration name. Each further field starts with its edge marker, followed by the referenced name. External libraries are excluded. The hash belongs to the reference run. Different enumeration orders can produce a different trace digest.

## Rebuild the viewer

From the proof directory, choose a new destination outside the extraction. The builder reads the supplied trace, its associated audit, the pinned sources and the support counts from the optional sign report.

~~~sh
python3.12 -IB -S viewer/build_map.py /absolute/path/to/new-map.html
cmp /absolute/path/to/new-map.html eden-fpp-v6-map.html
~~~

The reader can be rebuilt without Lean. Doing so checks the displayed material against the archived trace. It does not replay the proof.
