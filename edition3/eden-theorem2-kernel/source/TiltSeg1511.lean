import TiltDB
import TiltImport
import Zone0755
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1511

private noncomputable def pk6044 : Packet EdenMoment.prices 6044 Bundle0755.v4 :=
  witness% EdenMoment.prices 6044 Zone755.valid4 Bundle0755.v4
private theorem check6044 : test 6044 Bundle0755.v4 (EdenMoment.prices 6044) pk6044.result = true := by decide +kernel
theorem ok6044 : Done EdenMoment.prices 6044 := ⟨Bundle0755.v4,pk6044,check6044⟩

private noncomputable def pk6045 : Packet EdenMoment.prices 6045 Bundle0755.v5 :=
  witness% EdenMoment.prices 6045 Zone755.valid5 Bundle0755.v5
private theorem check6045 : test 6045 Bundle0755.v5 (EdenMoment.prices 6045) pk6045.result = true := by decide +kernel
theorem ok6045 : Done EdenMoment.prices 6045 := ⟨Bundle0755.v5,pk6045,check6045⟩

private noncomputable def pk6046 : Packet EdenMoment.prices 6046 Bundle0755.v6 :=
  witness% EdenMoment.prices 6046 Zone755.valid6 Bundle0755.v6
private theorem check6046 : test 6046 Bundle0755.v6 (EdenMoment.prices 6046) pk6046.result = true := by decide +kernel
theorem ok6046 : Done EdenMoment.prices 6046 := ⟨Bundle0755.v6,pk6046,check6046⟩

private noncomputable def pk6047 : Packet EdenMoment.prices 6047 Bundle0755.v7 :=
  witness% EdenMoment.prices 6047 Zone755.valid7 Bundle0755.v7
private theorem check6047 : test 6047 Bundle0755.v7 (EdenMoment.prices 6047) pk6047.result = true := by decide +kernel
theorem ok6047 : Done EdenMoment.prices 6047 := ⟨Bundle0755.v7,pk6047,check6047⟩
theorem ready : Complete prices 6044 6048 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6044) (EdenMoment.single ok6045)) (EdenMoment.merge (EdenMoment.single ok6046) (EdenMoment.single ok6047)))
end TiltSeg1511
#print axioms TiltSeg1511.ready
