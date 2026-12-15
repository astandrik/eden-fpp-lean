import TiltDB
import TiltImport
import Zone0266
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0532

private noncomputable def pk2128 : Packet EdenMoment.prices 2128 Bundle0266.v0 :=
  witness% EdenMoment.prices 2128 Zone266.valid0 Bundle0266.v0
private theorem check2128 : test 2128 Bundle0266.v0 (EdenMoment.prices 2128) pk2128.result = true := by decide +kernel
theorem ok2128 : Done EdenMoment.prices 2128 := ⟨Bundle0266.v0,pk2128,check2128⟩

private noncomputable def pk2129 : Packet EdenMoment.prices 2129 Bundle0266.v1 :=
  witness% EdenMoment.prices 2129 Zone266.valid1 Bundle0266.v1
private theorem check2129 : test 2129 Bundle0266.v1 (EdenMoment.prices 2129) pk2129.result = true := by decide +kernel
theorem ok2129 : Done EdenMoment.prices 2129 := ⟨Bundle0266.v1,pk2129,check2129⟩

private noncomputable def pk2130 : Packet EdenMoment.prices 2130 Bundle0266.v2 :=
  witness% EdenMoment.prices 2130 Zone266.valid2 Bundle0266.v2
private theorem check2130 : test 2130 Bundle0266.v2 (EdenMoment.prices 2130) pk2130.result = true := by decide +kernel
theorem ok2130 : Done EdenMoment.prices 2130 := ⟨Bundle0266.v2,pk2130,check2130⟩

private noncomputable def pk2131 : Packet EdenMoment.prices 2131 Bundle0266.v3 :=
  witness% EdenMoment.prices 2131 Zone266.valid3 Bundle0266.v3
private theorem check2131 : test 2131 Bundle0266.v3 (EdenMoment.prices 2131) pk2131.result = true := by decide +kernel
theorem ok2131 : Done EdenMoment.prices 2131 := ⟨Bundle0266.v3,pk2131,check2131⟩
theorem ready : Complete prices 2128 2132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2128) (EdenMoment.single ok2129)) (EdenMoment.merge (EdenMoment.single ok2130) (EdenMoment.single ok2131)))
end TiltSeg0532
#print axioms TiltSeg0532.ready
