import TiltDB
import TiltImport
import Zone0090
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0180

private noncomputable def pk720 : Packet EdenMoment.prices 720 Bundle0090.v0 :=
  witness% EdenMoment.prices 720 Zone90.valid0 Bundle0090.v0
private theorem check720 : test 720 Bundle0090.v0 (EdenMoment.prices 720) pk720.result = true := by decide +kernel
theorem ok720 : Done EdenMoment.prices 720 := ⟨Bundle0090.v0,pk720,check720⟩

private noncomputable def pk721 : Packet EdenMoment.prices 721 Bundle0090.v1 :=
  witness% EdenMoment.prices 721 Zone90.valid1 Bundle0090.v1
private theorem check721 : test 721 Bundle0090.v1 (EdenMoment.prices 721) pk721.result = true := by decide +kernel
theorem ok721 : Done EdenMoment.prices 721 := ⟨Bundle0090.v1,pk721,check721⟩

private noncomputable def pk722 : Packet EdenMoment.prices 722 Bundle0090.v2 :=
  witness% EdenMoment.prices 722 Zone90.valid2 Bundle0090.v2
private theorem check722 : test 722 Bundle0090.v2 (EdenMoment.prices 722) pk722.result = true := by decide +kernel
theorem ok722 : Done EdenMoment.prices 722 := ⟨Bundle0090.v2,pk722,check722⟩

private noncomputable def pk723 : Packet EdenMoment.prices 723 Bundle0090.v3 :=
  witness% EdenMoment.prices 723 Zone90.valid3 Bundle0090.v3
private theorem check723 : test 723 Bundle0090.v3 (EdenMoment.prices 723) pk723.result = true := by decide +kernel
theorem ok723 : Done EdenMoment.prices 723 := ⟨Bundle0090.v3,pk723,check723⟩
theorem ready : Complete prices 720 724 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok720) (EdenMoment.single ok721)) (EdenMoment.merge (EdenMoment.single ok722) (EdenMoment.single ok723)))
end TiltSeg0180
#print axioms TiltSeg0180.ready
