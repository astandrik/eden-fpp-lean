import TiltDB
import TiltImport
import Zone0766
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1532

private noncomputable def pk6128 : Packet EdenMoment.prices 6128 Bundle0766.v0 :=
  witness% EdenMoment.prices 6128 Zone766.valid0 Bundle0766.v0
private theorem check6128 : test 6128 Bundle0766.v0 (EdenMoment.prices 6128) pk6128.result = true := by decide +kernel
theorem ok6128 : Done EdenMoment.prices 6128 := ⟨Bundle0766.v0,pk6128,check6128⟩

private noncomputable def pk6129 : Packet EdenMoment.prices 6129 Bundle0766.v1 :=
  witness% EdenMoment.prices 6129 Zone766.valid1 Bundle0766.v1
private theorem check6129 : test 6129 Bundle0766.v1 (EdenMoment.prices 6129) pk6129.result = true := by decide +kernel
theorem ok6129 : Done EdenMoment.prices 6129 := ⟨Bundle0766.v1,pk6129,check6129⟩

private noncomputable def pk6130 : Packet EdenMoment.prices 6130 Bundle0766.v2 :=
  witness% EdenMoment.prices 6130 Zone766.valid2 Bundle0766.v2
private theorem check6130 : test 6130 Bundle0766.v2 (EdenMoment.prices 6130) pk6130.result = true := by decide +kernel
theorem ok6130 : Done EdenMoment.prices 6130 := ⟨Bundle0766.v2,pk6130,check6130⟩

private noncomputable def pk6131 : Packet EdenMoment.prices 6131 Bundle0766.v3 :=
  witness% EdenMoment.prices 6131 Zone766.valid3 Bundle0766.v3
private theorem check6131 : test 6131 Bundle0766.v3 (EdenMoment.prices 6131) pk6131.result = true := by decide +kernel
theorem ok6131 : Done EdenMoment.prices 6131 := ⟨Bundle0766.v3,pk6131,check6131⟩
theorem ready : Complete prices 6128 6132 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6128) (EdenMoment.single ok6129)) (EdenMoment.merge (EdenMoment.single ok6130) (EdenMoment.single ok6131)))
end TiltSeg1532
#print axioms TiltSeg1532.ready
