import TiltDB
import TiltImport
import Zone0128
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0257

private noncomputable def pk1028 : Packet EdenMoment.prices 1028 Bundle0128.v4 :=
  witness% EdenMoment.prices 1028 Zone128.valid4 Bundle0128.v4
private theorem check1028 : test 1028 Bundle0128.v4 (EdenMoment.prices 1028) pk1028.result = true := by decide +kernel
theorem ok1028 : Done EdenMoment.prices 1028 := ⟨Bundle0128.v4,pk1028,check1028⟩

private noncomputable def pk1029 : Packet EdenMoment.prices 1029 Bundle0128.v5 :=
  witness% EdenMoment.prices 1029 Zone128.valid5 Bundle0128.v5
private theorem check1029 : test 1029 Bundle0128.v5 (EdenMoment.prices 1029) pk1029.result = true := by decide +kernel
theorem ok1029 : Done EdenMoment.prices 1029 := ⟨Bundle0128.v5,pk1029,check1029⟩

private noncomputable def pk1030 : Packet EdenMoment.prices 1030 Bundle0128.v6 :=
  witness% EdenMoment.prices 1030 Zone128.valid6 Bundle0128.v6
private theorem check1030 : test 1030 Bundle0128.v6 (EdenMoment.prices 1030) pk1030.result = true := by decide +kernel
theorem ok1030 : Done EdenMoment.prices 1030 := ⟨Bundle0128.v6,pk1030,check1030⟩

private noncomputable def pk1031 : Packet EdenMoment.prices 1031 Bundle0128.v7 :=
  witness% EdenMoment.prices 1031 Zone128.valid7 Bundle0128.v7
private theorem check1031 : test 1031 Bundle0128.v7 (EdenMoment.prices 1031) pk1031.result = true := by decide +kernel
theorem ok1031 : Done EdenMoment.prices 1031 := ⟨Bundle0128.v7,pk1031,check1031⟩
theorem ready : Complete prices 1028 1032 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1028) (EdenMoment.single ok1029)) (EdenMoment.merge (EdenMoment.single ok1030) (EdenMoment.single ok1031)))
end TiltSeg0257
#print axioms TiltSeg0257.ready
