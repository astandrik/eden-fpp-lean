import TiltDB
import TiltImport
import Zone0085
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0170

private noncomputable def pk680 : Packet EdenMoment.prices 680 Bundle0085.v0 :=
  witness% EdenMoment.prices 680 Zone85.valid0 Bundle0085.v0
private theorem check680 : test 680 Bundle0085.v0 (EdenMoment.prices 680) pk680.result = true := by decide +kernel
theorem ok680 : Done EdenMoment.prices 680 := ⟨Bundle0085.v0,pk680,check680⟩

private noncomputable def pk681 : Packet EdenMoment.prices 681 Bundle0085.v1 :=
  witness% EdenMoment.prices 681 Zone85.valid1 Bundle0085.v1
private theorem check681 : test 681 Bundle0085.v1 (EdenMoment.prices 681) pk681.result = true := by decide +kernel
theorem ok681 : Done EdenMoment.prices 681 := ⟨Bundle0085.v1,pk681,check681⟩

private noncomputable def pk682 : Packet EdenMoment.prices 682 Bundle0085.v2 :=
  witness% EdenMoment.prices 682 Zone85.valid2 Bundle0085.v2
private theorem check682 : test 682 Bundle0085.v2 (EdenMoment.prices 682) pk682.result = true := by decide +kernel
theorem ok682 : Done EdenMoment.prices 682 := ⟨Bundle0085.v2,pk682,check682⟩

private noncomputable def pk683 : Packet EdenMoment.prices 683 Bundle0085.v3 :=
  witness% EdenMoment.prices 683 Zone85.valid3 Bundle0085.v3
private theorem check683 : test 683 Bundle0085.v3 (EdenMoment.prices 683) pk683.result = true := by decide +kernel
theorem ok683 : Done EdenMoment.prices 683 := ⟨Bundle0085.v3,pk683,check683⟩
theorem ready : Complete prices 680 684 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok680) (EdenMoment.single ok681)) (EdenMoment.merge (EdenMoment.single ok682) (EdenMoment.single ok683)))
end TiltSeg0170
#print axioms TiltSeg0170.ready
