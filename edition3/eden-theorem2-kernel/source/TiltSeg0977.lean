import TiltDB
import TiltImport
import Zone0488
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0977

private noncomputable def pk3908 : Packet EdenMoment.prices 3908 Bundle0488.v4 :=
  witness% EdenMoment.prices 3908 Zone488.valid4 Bundle0488.v4
private theorem check3908 : test 3908 Bundle0488.v4 (EdenMoment.prices 3908) pk3908.result = true := by decide +kernel
theorem ok3908 : Done EdenMoment.prices 3908 := ⟨Bundle0488.v4,pk3908,check3908⟩

private noncomputable def pk3909 : Packet EdenMoment.prices 3909 Bundle0488.v5 :=
  witness% EdenMoment.prices 3909 Zone488.valid5 Bundle0488.v5
private theorem check3909 : test 3909 Bundle0488.v5 (EdenMoment.prices 3909) pk3909.result = true := by decide +kernel
theorem ok3909 : Done EdenMoment.prices 3909 := ⟨Bundle0488.v5,pk3909,check3909⟩

private noncomputable def pk3910 : Packet EdenMoment.prices 3910 Bundle0488.v6 :=
  witness% EdenMoment.prices 3910 Zone488.valid6 Bundle0488.v6
private theorem check3910 : test 3910 Bundle0488.v6 (EdenMoment.prices 3910) pk3910.result = true := by decide +kernel
theorem ok3910 : Done EdenMoment.prices 3910 := ⟨Bundle0488.v6,pk3910,check3910⟩

private noncomputable def pk3911 : Packet EdenMoment.prices 3911 Bundle0488.v7 :=
  witness% EdenMoment.prices 3911 Zone488.valid7 Bundle0488.v7
private theorem check3911 : test 3911 Bundle0488.v7 (EdenMoment.prices 3911) pk3911.result = true := by decide +kernel
theorem ok3911 : Done EdenMoment.prices 3911 := ⟨Bundle0488.v7,pk3911,check3911⟩
theorem ready : Complete prices 3908 3912 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3908) (EdenMoment.single ok3909)) (EdenMoment.merge (EdenMoment.single ok3910) (EdenMoment.single ok3911)))
end TiltSeg0977
#print axioms TiltSeg0977.ready
