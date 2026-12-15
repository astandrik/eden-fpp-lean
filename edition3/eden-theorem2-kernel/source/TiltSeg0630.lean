import TiltDB
import TiltImport
import Zone0315
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0630

private noncomputable def pk2520 : Packet EdenMoment.prices 2520 Bundle0315.v0 :=
  witness% EdenMoment.prices 2520 Zone315.valid0 Bundle0315.v0
private theorem check2520 : test 2520 Bundle0315.v0 (EdenMoment.prices 2520) pk2520.result = true := by decide +kernel
theorem ok2520 : Done EdenMoment.prices 2520 := ⟨Bundle0315.v0,pk2520,check2520⟩

private noncomputable def pk2521 : Packet EdenMoment.prices 2521 Bundle0315.v1 :=
  witness% EdenMoment.prices 2521 Zone315.valid1 Bundle0315.v1
private theorem check2521 : test 2521 Bundle0315.v1 (EdenMoment.prices 2521) pk2521.result = true := by decide +kernel
theorem ok2521 : Done EdenMoment.prices 2521 := ⟨Bundle0315.v1,pk2521,check2521⟩

private noncomputable def pk2522 : Packet EdenMoment.prices 2522 Bundle0315.v2 :=
  witness% EdenMoment.prices 2522 Zone315.valid2 Bundle0315.v2
private theorem check2522 : test 2522 Bundle0315.v2 (EdenMoment.prices 2522) pk2522.result = true := by decide +kernel
theorem ok2522 : Done EdenMoment.prices 2522 := ⟨Bundle0315.v2,pk2522,check2522⟩

private noncomputable def pk2523 : Packet EdenMoment.prices 2523 Bundle0315.v3 :=
  witness% EdenMoment.prices 2523 Zone315.valid3 Bundle0315.v3
private theorem check2523 : test 2523 Bundle0315.v3 (EdenMoment.prices 2523) pk2523.result = true := by decide +kernel
theorem ok2523 : Done EdenMoment.prices 2523 := ⟨Bundle0315.v3,pk2523,check2523⟩
theorem ready : Complete prices 2520 2524 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2520) (EdenMoment.single ok2521)) (EdenMoment.merge (EdenMoment.single ok2522) (EdenMoment.single ok2523)))
end TiltSeg0630
#print axioms TiltSeg0630.ready
