import TiltDB
import TiltImport
import Zone0516
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1032

private noncomputable def pk4128 : Packet EdenMoment.prices 4128 Bundle0516.v0 :=
  witness% EdenMoment.prices 4128 Zone516.valid0 Bundle0516.v0
private theorem check4128 : test 4128 Bundle0516.v0 (EdenMoment.prices 4128) pk4128.result = true := by decide +kernel
theorem ok4128 : Done EdenMoment.prices 4128 := ⟨Bundle0516.v0,pk4128,check4128⟩

private noncomputable def pk4129 : Packet EdenMoment.prices 4129 Bundle0516.v1 :=
  witness% EdenMoment.prices 4129 Zone516.valid1 Bundle0516.v1
private theorem check4129 : test 4129 Bundle0516.v1 (EdenMoment.prices 4129) pk4129.result = true := by decide +kernel
theorem ok4129 : Done EdenMoment.prices 4129 := ⟨Bundle0516.v1,pk4129,check4129⟩

private noncomputable def pk4130 : Packet EdenMoment.prices 4130 Bundle0516.v2 :=
  witness% EdenMoment.prices 4130 Zone516.valid2 Bundle0516.v2
private theorem check4130 : test 4130 Bundle0516.v2 (EdenMoment.prices 4130) pk4130.result = true := by decide +kernel
theorem ok4130 : Done EdenMoment.prices 4130 := ⟨Bundle0516.v2,pk4130,check4130⟩

private noncomputable def pk4131 : Packet EdenMoment.prices 4131 Bundle0516.v3 :=
  witness% EdenMoment.prices 4131 Zone516.valid3 Bundle0516.v3
private theorem check4131 : test 4131 Bundle0516.v3 (EdenMoment.prices 4131) pk4131.result = true := by decide +kernel
theorem ok4131 : Done EdenMoment.prices 4131 := ⟨Bundle0516.v3,pk4131,check4131⟩
theorem ready : Complete prices 4128 4132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4128) (EdenMoment.single ok4129)) (EdenMoment.merge (EdenMoment.single ok4130) (EdenMoment.single ok4131)))
end TiltSeg1032
#print axioms TiltSeg1032.ready
