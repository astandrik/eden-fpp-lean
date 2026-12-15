import TiltDB
import TiltImport
import Zone0090
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0181

private noncomputable def pk724 : Packet EdenMoment.prices 724 Bundle0090.v4 :=
  witness% EdenMoment.prices 724 Zone90.valid4 Bundle0090.v4
private theorem check724 : test 724 Bundle0090.v4 (EdenMoment.prices 724) pk724.result = true := by decide +kernel
theorem ok724 : Done EdenMoment.prices 724 := ⟨Bundle0090.v4,pk724,check724⟩

private noncomputable def pk725 : Packet EdenMoment.prices 725 Bundle0090.v5 :=
  witness% EdenMoment.prices 725 Zone90.valid5 Bundle0090.v5
private theorem check725 : test 725 Bundle0090.v5 (EdenMoment.prices 725) pk725.result = true := by decide +kernel
theorem ok725 : Done EdenMoment.prices 725 := ⟨Bundle0090.v5,pk725,check725⟩

private noncomputable def pk726 : Packet EdenMoment.prices 726 Bundle0090.v6 :=
  witness% EdenMoment.prices 726 Zone90.valid6 Bundle0090.v6
private theorem check726 : test 726 Bundle0090.v6 (EdenMoment.prices 726) pk726.result = true := by decide +kernel
theorem ok726 : Done EdenMoment.prices 726 := ⟨Bundle0090.v6,pk726,check726⟩

private noncomputable def pk727 : Packet EdenMoment.prices 727 Bundle0090.v7 :=
  witness% EdenMoment.prices 727 Zone90.valid7 Bundle0090.v7
private theorem check727 : test 727 Bundle0090.v7 (EdenMoment.prices 727) pk727.result = true := by decide +kernel
theorem ok727 : Done EdenMoment.prices 727 := ⟨Bundle0090.v7,pk727,check727⟩
theorem ready : Complete prices 724 728 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok724) (EdenMoment.single ok725)) (EdenMoment.merge (EdenMoment.single ok726) (EdenMoment.single ok727)))
end TiltSeg0181
#print axioms TiltSeg0181.ready
