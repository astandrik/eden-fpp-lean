import TiltDB
import TiltImport
import Zone0232
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0465

private noncomputable def pk1860 : Packet EdenMoment.prices 1860 Bundle0232.v4 :=
  witness% EdenMoment.prices 1860 Zone232.valid4 Bundle0232.v4
private theorem check1860 : test 1860 Bundle0232.v4 (EdenMoment.prices 1860) pk1860.result = true := by decide +kernel
theorem ok1860 : Done EdenMoment.prices 1860 := ⟨Bundle0232.v4,pk1860,check1860⟩

private noncomputable def pk1861 : Packet EdenMoment.prices 1861 Bundle0232.v5 :=
  witness% EdenMoment.prices 1861 Zone232.valid5 Bundle0232.v5
private theorem check1861 : test 1861 Bundle0232.v5 (EdenMoment.prices 1861) pk1861.result = true := by decide +kernel
theorem ok1861 : Done EdenMoment.prices 1861 := ⟨Bundle0232.v5,pk1861,check1861⟩

private noncomputable def pk1862 : Packet EdenMoment.prices 1862 Bundle0232.v6 :=
  witness% EdenMoment.prices 1862 Zone232.valid6 Bundle0232.v6
private theorem check1862 : test 1862 Bundle0232.v6 (EdenMoment.prices 1862) pk1862.result = true := by decide +kernel
theorem ok1862 : Done EdenMoment.prices 1862 := ⟨Bundle0232.v6,pk1862,check1862⟩

private noncomputable def pk1863 : Packet EdenMoment.prices 1863 Bundle0232.v7 :=
  witness% EdenMoment.prices 1863 Zone232.valid7 Bundle0232.v7
private theorem check1863 : test 1863 Bundle0232.v7 (EdenMoment.prices 1863) pk1863.result = true := by decide +kernel
theorem ok1863 : Done EdenMoment.prices 1863 := ⟨Bundle0232.v7,pk1863,check1863⟩
theorem ready : Complete prices 1860 1864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1860) (EdenMoment.single ok1861)) (EdenMoment.merge (EdenMoment.single ok1862) (EdenMoment.single ok1863)))
end TiltSeg0465
#print axioms TiltSeg0465.ready
