import TiltDB
import TiltImport
import Zone0603
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1207

private noncomputable def pk4828 : Packet EdenMoment.prices 4828 Bundle0603.v4 :=
  witness% EdenMoment.prices 4828 Zone603.valid4 Bundle0603.v4
private theorem check4828 : test 4828 Bundle0603.v4 (EdenMoment.prices 4828) pk4828.result = true := by decide +kernel
theorem ok4828 : Done EdenMoment.prices 4828 := ⟨Bundle0603.v4,pk4828,check4828⟩

private noncomputable def pk4829 : Packet EdenMoment.prices 4829 Bundle0603.v5 :=
  witness% EdenMoment.prices 4829 Zone603.valid5 Bundle0603.v5
private theorem check4829 : test 4829 Bundle0603.v5 (EdenMoment.prices 4829) pk4829.result = true := by decide +kernel
theorem ok4829 : Done EdenMoment.prices 4829 := ⟨Bundle0603.v5,pk4829,check4829⟩

private noncomputable def pk4830 : Packet EdenMoment.prices 4830 Bundle0603.v6 :=
  witness% EdenMoment.prices 4830 Zone603.valid6 Bundle0603.v6
private theorem check4830 : test 4830 Bundle0603.v6 (EdenMoment.prices 4830) pk4830.result = true := by decide +kernel
theorem ok4830 : Done EdenMoment.prices 4830 := ⟨Bundle0603.v6,pk4830,check4830⟩

private noncomputable def pk4831 : Packet EdenMoment.prices 4831 Bundle0603.v7 :=
  witness% EdenMoment.prices 4831 Zone603.valid7 Bundle0603.v7
private theorem check4831 : test 4831 Bundle0603.v7 (EdenMoment.prices 4831) pk4831.result = true := by decide +kernel
theorem ok4831 : Done EdenMoment.prices 4831 := ⟨Bundle0603.v7,pk4831,check4831⟩
theorem ready : Complete prices 4828 4832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4828) (EdenMoment.single ok4829)) (EdenMoment.merge (EdenMoment.single ok4830) (EdenMoment.single ok4831)))
end TiltSeg1207
#print axioms TiltSeg1207.ready
