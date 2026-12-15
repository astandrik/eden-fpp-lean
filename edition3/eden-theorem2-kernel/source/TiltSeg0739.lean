import TiltDB
import TiltImport
import Zone0369
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0739

private noncomputable def pk2956 : Packet EdenMoment.prices 2956 Bundle0369.v4 :=
  witness% EdenMoment.prices 2956 Zone369.valid4 Bundle0369.v4
private theorem check2956 : test 2956 Bundle0369.v4 (EdenMoment.prices 2956) pk2956.result = true := by decide +kernel
theorem ok2956 : Done EdenMoment.prices 2956 := ⟨Bundle0369.v4,pk2956,check2956⟩

private noncomputable def pk2957 : Packet EdenMoment.prices 2957 Bundle0369.v5 :=
  witness% EdenMoment.prices 2957 Zone369.valid5 Bundle0369.v5
private theorem check2957 : test 2957 Bundle0369.v5 (EdenMoment.prices 2957) pk2957.result = true := by decide +kernel
theorem ok2957 : Done EdenMoment.prices 2957 := ⟨Bundle0369.v5,pk2957,check2957⟩

private noncomputable def pk2958 : Packet EdenMoment.prices 2958 Bundle0369.v6 :=
  witness% EdenMoment.prices 2958 Zone369.valid6 Bundle0369.v6
private theorem check2958 : test 2958 Bundle0369.v6 (EdenMoment.prices 2958) pk2958.result = true := by decide +kernel
theorem ok2958 : Done EdenMoment.prices 2958 := ⟨Bundle0369.v6,pk2958,check2958⟩

private noncomputable def pk2959 : Packet EdenMoment.prices 2959 Bundle0369.v7 :=
  witness% EdenMoment.prices 2959 Zone369.valid7 Bundle0369.v7
private theorem check2959 : test 2959 Bundle0369.v7 (EdenMoment.prices 2959) pk2959.result = true := by decide +kernel
theorem ok2959 : Done EdenMoment.prices 2959 := ⟨Bundle0369.v7,pk2959,check2959⟩
theorem ready : Complete prices 2956 2960 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2956) (EdenMoment.single ok2957)) (EdenMoment.merge (EdenMoment.single ok2958) (EdenMoment.single ok2959)))
end TiltSeg0739
#print axioms TiltSeg0739.ready
