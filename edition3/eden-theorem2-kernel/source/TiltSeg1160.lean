import TiltDB
import TiltImport
import Zone0580
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1160

private noncomputable def pk4640 : Packet EdenMoment.prices 4640 Bundle0580.v0 :=
  witness% EdenMoment.prices 4640 Zone580.valid0 Bundle0580.v0
private theorem check4640 : test 4640 Bundle0580.v0 (EdenMoment.prices 4640) pk4640.result = true := by decide +kernel
theorem ok4640 : Done EdenMoment.prices 4640 := ⟨Bundle0580.v0,pk4640,check4640⟩

private noncomputable def pk4641 : Packet EdenMoment.prices 4641 Bundle0580.v1 :=
  witness% EdenMoment.prices 4641 Zone580.valid1 Bundle0580.v1
private theorem check4641 : test 4641 Bundle0580.v1 (EdenMoment.prices 4641) pk4641.result = true := by decide +kernel
theorem ok4641 : Done EdenMoment.prices 4641 := ⟨Bundle0580.v1,pk4641,check4641⟩

private noncomputable def pk4642 : Packet EdenMoment.prices 4642 Bundle0580.v2 :=
  witness% EdenMoment.prices 4642 Zone580.valid2 Bundle0580.v2
private theorem check4642 : test 4642 Bundle0580.v2 (EdenMoment.prices 4642) pk4642.result = true := by decide +kernel
theorem ok4642 : Done EdenMoment.prices 4642 := ⟨Bundle0580.v2,pk4642,check4642⟩

private noncomputable def pk4643 : Packet EdenMoment.prices 4643 Bundle0580.v3 :=
  witness% EdenMoment.prices 4643 Zone580.valid3 Bundle0580.v3
private theorem check4643 : test 4643 Bundle0580.v3 (EdenMoment.prices 4643) pk4643.result = true := by decide +kernel
theorem ok4643 : Done EdenMoment.prices 4643 := ⟨Bundle0580.v3,pk4643,check4643⟩
theorem ready : Complete prices 4640 4644 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4640) (EdenMoment.single ok4641)) (EdenMoment.merge (EdenMoment.single ok4642) (EdenMoment.single ok4643)))
end TiltSeg1160
#print axioms TiltSeg1160.ready
