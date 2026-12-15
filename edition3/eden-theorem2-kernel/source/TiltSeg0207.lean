import TiltDB
import TiltImport
import Zone0103
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0207

private noncomputable def pk828 : Packet EdenMoment.prices 828 Bundle0103.v4 :=
  witness% EdenMoment.prices 828 Zone103.valid4 Bundle0103.v4
private theorem check828 : test 828 Bundle0103.v4 (EdenMoment.prices 828) pk828.result = true := by decide +kernel
theorem ok828 : Done EdenMoment.prices 828 := ⟨Bundle0103.v4,pk828,check828⟩

private noncomputable def pk829 : Packet EdenMoment.prices 829 Bundle0103.v5 :=
  witness% EdenMoment.prices 829 Zone103.valid5 Bundle0103.v5
private theorem check829 : test 829 Bundle0103.v5 (EdenMoment.prices 829) pk829.result = true := by decide +kernel
theorem ok829 : Done EdenMoment.prices 829 := ⟨Bundle0103.v5,pk829,check829⟩

private noncomputable def pk830 : Packet EdenMoment.prices 830 Bundle0103.v6 :=
  witness% EdenMoment.prices 830 Zone103.valid6 Bundle0103.v6
private theorem check830 : test 830 Bundle0103.v6 (EdenMoment.prices 830) pk830.result = true := by decide +kernel
theorem ok830 : Done EdenMoment.prices 830 := ⟨Bundle0103.v6,pk830,check830⟩

private noncomputable def pk831 : Packet EdenMoment.prices 831 Bundle0103.v7 :=
  witness% EdenMoment.prices 831 Zone103.valid7 Bundle0103.v7
private theorem check831 : test 831 Bundle0103.v7 (EdenMoment.prices 831) pk831.result = true := by decide +kernel
theorem ok831 : Done EdenMoment.prices 831 := ⟨Bundle0103.v7,pk831,check831⟩
theorem ready : Complete prices 828 832 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok828) (EdenMoment.single ok829)) (EdenMoment.merge (EdenMoment.single ok830) (EdenMoment.single ok831)))
end TiltSeg0207
#print axioms TiltSeg0207.ready
