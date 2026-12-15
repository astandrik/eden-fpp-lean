import TiltDB
import TiltImport
import Zone0126
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0253

private noncomputable def pk1012 : Packet EdenMoment.prices 1012 Bundle0126.v4 :=
  witness% EdenMoment.prices 1012 Zone126.valid4 Bundle0126.v4
private theorem check1012 : test 1012 Bundle0126.v4 (EdenMoment.prices 1012) pk1012.result = true := by decide +kernel
theorem ok1012 : Done EdenMoment.prices 1012 := ⟨Bundle0126.v4,pk1012,check1012⟩

private noncomputable def pk1013 : Packet EdenMoment.prices 1013 Bundle0126.v5 :=
  witness% EdenMoment.prices 1013 Zone126.valid5 Bundle0126.v5
private theorem check1013 : test 1013 Bundle0126.v5 (EdenMoment.prices 1013) pk1013.result = true := by decide +kernel
theorem ok1013 : Done EdenMoment.prices 1013 := ⟨Bundle0126.v5,pk1013,check1013⟩

private noncomputable def pk1014 : Packet EdenMoment.prices 1014 Bundle0126.v6 :=
  witness% EdenMoment.prices 1014 Zone126.valid6 Bundle0126.v6
private theorem check1014 : test 1014 Bundle0126.v6 (EdenMoment.prices 1014) pk1014.result = true := by decide +kernel
theorem ok1014 : Done EdenMoment.prices 1014 := ⟨Bundle0126.v6,pk1014,check1014⟩

private noncomputable def pk1015 : Packet EdenMoment.prices 1015 Bundle0126.v7 :=
  witness% EdenMoment.prices 1015 Zone126.valid7 Bundle0126.v7
private theorem check1015 : test 1015 Bundle0126.v7 (EdenMoment.prices 1015) pk1015.result = true := by decide +kernel
theorem ok1015 : Done EdenMoment.prices 1015 := ⟨Bundle0126.v7,pk1015,check1015⟩
theorem ready : Complete prices 1012 1016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1012) (EdenMoment.single ok1013)) (EdenMoment.merge (EdenMoment.single ok1014) (EdenMoment.single ok1015)))
end TiltSeg0253
#print axioms TiltSeg0253.ready
