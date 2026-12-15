import TiltDB
import TiltImport
import Zone0582
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1164

private noncomputable def pk4656 : Packet EdenMoment.prices 4656 Bundle0582.v0 :=
  witness% EdenMoment.prices 4656 Zone582.valid0 Bundle0582.v0
private theorem check4656 : test 4656 Bundle0582.v0 (EdenMoment.prices 4656) pk4656.result = true := by decide +kernel
theorem ok4656 : Done EdenMoment.prices 4656 := ⟨Bundle0582.v0,pk4656,check4656⟩

private noncomputable def pk4657 : Packet EdenMoment.prices 4657 Bundle0582.v1 :=
  witness% EdenMoment.prices 4657 Zone582.valid1 Bundle0582.v1
private theorem check4657 : test 4657 Bundle0582.v1 (EdenMoment.prices 4657) pk4657.result = true := by decide +kernel
theorem ok4657 : Done EdenMoment.prices 4657 := ⟨Bundle0582.v1,pk4657,check4657⟩

private noncomputable def pk4658 : Packet EdenMoment.prices 4658 Bundle0582.v2 :=
  witness% EdenMoment.prices 4658 Zone582.valid2 Bundle0582.v2
private theorem check4658 : test 4658 Bundle0582.v2 (EdenMoment.prices 4658) pk4658.result = true := by decide +kernel
theorem ok4658 : Done EdenMoment.prices 4658 := ⟨Bundle0582.v2,pk4658,check4658⟩

private noncomputable def pk4659 : Packet EdenMoment.prices 4659 Bundle0582.v3 :=
  witness% EdenMoment.prices 4659 Zone582.valid3 Bundle0582.v3
private theorem check4659 : test 4659 Bundle0582.v3 (EdenMoment.prices 4659) pk4659.result = true := by decide +kernel
theorem ok4659 : Done EdenMoment.prices 4659 := ⟨Bundle0582.v3,pk4659,check4659⟩
theorem ready : Complete prices 4656 4660 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4656) (EdenMoment.single ok4657)) (EdenMoment.merge (EdenMoment.single ok4658) (EdenMoment.single ok4659)))
end TiltSeg1164
#print axioms TiltSeg1164.ready
