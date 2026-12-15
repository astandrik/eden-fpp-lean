import TiltDB
import TiltImport
import Zone0586
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1173

private noncomputable def pk4692 : Packet EdenMoment.prices 4692 Bundle0586.v4 :=
  witness% EdenMoment.prices 4692 Zone586.valid4 Bundle0586.v4
private theorem check4692 : test 4692 Bundle0586.v4 (EdenMoment.prices 4692) pk4692.result = true := by decide +kernel
theorem ok4692 : Done EdenMoment.prices 4692 := ⟨Bundle0586.v4,pk4692,check4692⟩

private noncomputable def pk4693 : Packet EdenMoment.prices 4693 Bundle0586.v5 :=
  witness% EdenMoment.prices 4693 Zone586.valid5 Bundle0586.v5
private theorem check4693 : test 4693 Bundle0586.v5 (EdenMoment.prices 4693) pk4693.result = true := by decide +kernel
theorem ok4693 : Done EdenMoment.prices 4693 := ⟨Bundle0586.v5,pk4693,check4693⟩

private noncomputable def pk4694 : Packet EdenMoment.prices 4694 Bundle0586.v6 :=
  witness% EdenMoment.prices 4694 Zone586.valid6 Bundle0586.v6
private theorem check4694 : test 4694 Bundle0586.v6 (EdenMoment.prices 4694) pk4694.result = true := by decide +kernel
theorem ok4694 : Done EdenMoment.prices 4694 := ⟨Bundle0586.v6,pk4694,check4694⟩

private noncomputable def pk4695 : Packet EdenMoment.prices 4695 Bundle0586.v7 :=
  witness% EdenMoment.prices 4695 Zone586.valid7 Bundle0586.v7
private theorem check4695 : test 4695 Bundle0586.v7 (EdenMoment.prices 4695) pk4695.result = true := by decide +kernel
theorem ok4695 : Done EdenMoment.prices 4695 := ⟨Bundle0586.v7,pk4695,check4695⟩
theorem ready : Complete prices 4692 4696 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4692) (EdenMoment.single ok4693)) (EdenMoment.merge (EdenMoment.single ok4694) (EdenMoment.single ok4695)))
end TiltSeg1173
#print axioms TiltSeg1173.ready
