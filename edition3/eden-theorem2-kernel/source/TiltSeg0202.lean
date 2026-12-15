import TiltDB
import TiltImport
import Zone0101
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0202

private noncomputable def pk808 : Packet EdenMoment.prices 808 Bundle0101.v0 :=
  witness% EdenMoment.prices 808 Zone101.valid0 Bundle0101.v0
private theorem check808 : test 808 Bundle0101.v0 (EdenMoment.prices 808) pk808.result = true := by decide +kernel
theorem ok808 : Done EdenMoment.prices 808 := ⟨Bundle0101.v0,pk808,check808⟩

private noncomputable def pk809 : Packet EdenMoment.prices 809 Bundle0101.v1 :=
  witness% EdenMoment.prices 809 Zone101.valid1 Bundle0101.v1
private theorem check809 : test 809 Bundle0101.v1 (EdenMoment.prices 809) pk809.result = true := by decide +kernel
theorem ok809 : Done EdenMoment.prices 809 := ⟨Bundle0101.v1,pk809,check809⟩

private noncomputable def pk810 : Packet EdenMoment.prices 810 Bundle0101.v2 :=
  witness% EdenMoment.prices 810 Zone101.valid2 Bundle0101.v2
private theorem check810 : test 810 Bundle0101.v2 (EdenMoment.prices 810) pk810.result = true := by decide +kernel
theorem ok810 : Done EdenMoment.prices 810 := ⟨Bundle0101.v2,pk810,check810⟩

private noncomputable def pk811 : Packet EdenMoment.prices 811 Bundle0101.v3 :=
  witness% EdenMoment.prices 811 Zone101.valid3 Bundle0101.v3
private theorem check811 : test 811 Bundle0101.v3 (EdenMoment.prices 811) pk811.result = true := by decide +kernel
theorem ok811 : Done EdenMoment.prices 811 := ⟨Bundle0101.v3,pk811,check811⟩
theorem ready : Complete prices 808 812 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok808) (EdenMoment.single ok809)) (EdenMoment.merge (EdenMoment.single ok810) (EdenMoment.single ok811)))
end TiltSeg0202
#print axioms TiltSeg0202.ready
