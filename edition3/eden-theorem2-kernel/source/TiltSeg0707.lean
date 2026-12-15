import TiltDB
import TiltImport
import Zone0353
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0707

private noncomputable def pk2828 : Packet EdenMoment.prices 2828 Bundle0353.v4 :=
  witness% EdenMoment.prices 2828 Zone353.valid4 Bundle0353.v4
private theorem check2828 : test 2828 Bundle0353.v4 (EdenMoment.prices 2828) pk2828.result = true := by decide +kernel
theorem ok2828 : Done EdenMoment.prices 2828 := ⟨Bundle0353.v4,pk2828,check2828⟩

private noncomputable def pk2829 : Packet EdenMoment.prices 2829 Bundle0353.v5 :=
  witness% EdenMoment.prices 2829 Zone353.valid5 Bundle0353.v5
private theorem check2829 : test 2829 Bundle0353.v5 (EdenMoment.prices 2829) pk2829.result = true := by decide +kernel
theorem ok2829 : Done EdenMoment.prices 2829 := ⟨Bundle0353.v5,pk2829,check2829⟩

private noncomputable def pk2830 : Packet EdenMoment.prices 2830 Bundle0353.v6 :=
  witness% EdenMoment.prices 2830 Zone353.valid6 Bundle0353.v6
private theorem check2830 : test 2830 Bundle0353.v6 (EdenMoment.prices 2830) pk2830.result = true := by decide +kernel
theorem ok2830 : Done EdenMoment.prices 2830 := ⟨Bundle0353.v6,pk2830,check2830⟩

private noncomputable def pk2831 : Packet EdenMoment.prices 2831 Bundle0353.v7 :=
  witness% EdenMoment.prices 2831 Zone353.valid7 Bundle0353.v7
private theorem check2831 : test 2831 Bundle0353.v7 (EdenMoment.prices 2831) pk2831.result = true := by decide +kernel
theorem ok2831 : Done EdenMoment.prices 2831 := ⟨Bundle0353.v7,pk2831,check2831⟩
theorem ready : Complete prices 2828 2832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2828) (EdenMoment.single ok2829)) (EdenMoment.merge (EdenMoment.single ok2830) (EdenMoment.single ok2831)))
end TiltSeg0707
#print axioms TiltSeg0707.ready
