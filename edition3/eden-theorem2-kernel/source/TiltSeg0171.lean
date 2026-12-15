import TiltDB
import TiltImport
import Zone0085
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0171

private noncomputable def pk684 : Packet EdenMoment.prices 684 Bundle0085.v4 :=
  witness% EdenMoment.prices 684 Zone85.valid4 Bundle0085.v4
private theorem check684 : test 684 Bundle0085.v4 (EdenMoment.prices 684) pk684.result = true := by decide +kernel
theorem ok684 : Done EdenMoment.prices 684 := ⟨Bundle0085.v4,pk684,check684⟩

private noncomputable def pk685 : Packet EdenMoment.prices 685 Bundle0085.v5 :=
  witness% EdenMoment.prices 685 Zone85.valid5 Bundle0085.v5
private theorem check685 : test 685 Bundle0085.v5 (EdenMoment.prices 685) pk685.result = true := by decide +kernel
theorem ok685 : Done EdenMoment.prices 685 := ⟨Bundle0085.v5,pk685,check685⟩

private noncomputable def pk686 : Packet EdenMoment.prices 686 Bundle0085.v6 :=
  witness% EdenMoment.prices 686 Zone85.valid6 Bundle0085.v6
private theorem check686 : test 686 Bundle0085.v6 (EdenMoment.prices 686) pk686.result = true := by decide +kernel
theorem ok686 : Done EdenMoment.prices 686 := ⟨Bundle0085.v6,pk686,check686⟩

private noncomputable def pk687 : Packet EdenMoment.prices 687 Bundle0085.v7 :=
  witness% EdenMoment.prices 687 Zone85.valid7 Bundle0085.v7
private theorem check687 : test 687 Bundle0085.v7 (EdenMoment.prices 687) pk687.result = true := by decide +kernel
theorem ok687 : Done EdenMoment.prices 687 := ⟨Bundle0085.v7,pk687,check687⟩
theorem ready : Complete prices 684 688 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok684) (EdenMoment.single ok685)) (EdenMoment.merge (EdenMoment.single ok686) (EdenMoment.single ok687)))
end TiltSeg0171
#print axioms TiltSeg0171.ready
