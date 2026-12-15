import TiltDB
import TiltImport
import Zone0478
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0957

private noncomputable def pk3828 : Packet EdenMoment.prices 3828 Bundle0478.v4 :=
  witness% EdenMoment.prices 3828 Zone478.valid4 Bundle0478.v4
private theorem check3828 : test 3828 Bundle0478.v4 (EdenMoment.prices 3828) pk3828.result = true := by decide +kernel
theorem ok3828 : Done EdenMoment.prices 3828 := ⟨Bundle0478.v4,pk3828,check3828⟩

private noncomputable def pk3829 : Packet EdenMoment.prices 3829 Bundle0478.v5 :=
  witness% EdenMoment.prices 3829 Zone478.valid5 Bundle0478.v5
private theorem check3829 : test 3829 Bundle0478.v5 (EdenMoment.prices 3829) pk3829.result = true := by decide +kernel
theorem ok3829 : Done EdenMoment.prices 3829 := ⟨Bundle0478.v5,pk3829,check3829⟩

private noncomputable def pk3830 : Packet EdenMoment.prices 3830 Bundle0478.v6 :=
  witness% EdenMoment.prices 3830 Zone478.valid6 Bundle0478.v6
private theorem check3830 : test 3830 Bundle0478.v6 (EdenMoment.prices 3830) pk3830.result = true := by decide +kernel
theorem ok3830 : Done EdenMoment.prices 3830 := ⟨Bundle0478.v6,pk3830,check3830⟩

private noncomputable def pk3831 : Packet EdenMoment.prices 3831 Bundle0478.v7 :=
  witness% EdenMoment.prices 3831 Zone478.valid7 Bundle0478.v7
private theorem check3831 : test 3831 Bundle0478.v7 (EdenMoment.prices 3831) pk3831.result = true := by decide +kernel
theorem ok3831 : Done EdenMoment.prices 3831 := ⟨Bundle0478.v7,pk3831,check3831⟩
theorem ready : Complete prices 3828 3832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok3828) (EdenMoment.single ok3829)) (EdenMoment.merge (EdenMoment.single ok3830) (EdenMoment.single ok3831)))
end TiltSeg0957
#print axioms TiltSeg0957.ready
