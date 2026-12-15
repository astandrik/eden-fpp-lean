import TiltDB
import TiltImport
import Zone0101
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0203

private noncomputable def pk812 : Packet EdenMoment.prices 812 Bundle0101.v4 :=
  witness% EdenMoment.prices 812 Zone101.valid4 Bundle0101.v4
private theorem check812 : test 812 Bundle0101.v4 (EdenMoment.prices 812) pk812.result = true := by decide +kernel
theorem ok812 : Done EdenMoment.prices 812 := ⟨Bundle0101.v4,pk812,check812⟩

private noncomputable def pk813 : Packet EdenMoment.prices 813 Bundle0101.v5 :=
  witness% EdenMoment.prices 813 Zone101.valid5 Bundle0101.v5
private theorem check813 : test 813 Bundle0101.v5 (EdenMoment.prices 813) pk813.result = true := by decide +kernel
theorem ok813 : Done EdenMoment.prices 813 := ⟨Bundle0101.v5,pk813,check813⟩

private noncomputable def pk814 : Packet EdenMoment.prices 814 Bundle0101.v6 :=
  witness% EdenMoment.prices 814 Zone101.valid6 Bundle0101.v6
private theorem check814 : test 814 Bundle0101.v6 (EdenMoment.prices 814) pk814.result = true := by decide +kernel
theorem ok814 : Done EdenMoment.prices 814 := ⟨Bundle0101.v6,pk814,check814⟩

private noncomputable def pk815 : Packet EdenMoment.prices 815 Bundle0101.v7 :=
  witness% EdenMoment.prices 815 Zone101.valid7 Bundle0101.v7
private theorem check815 : test 815 Bundle0101.v7 (EdenMoment.prices 815) pk815.result = true := by decide +kernel
theorem ok815 : Done EdenMoment.prices 815 := ⟨Bundle0101.v7,pk815,check815⟩
theorem ready : Complete prices 812 816 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok812) (EdenMoment.single ok813)) (EdenMoment.merge (EdenMoment.single ok814) (EdenMoment.single ok815)))
end TiltSeg0203
#print axioms TiltSeg0203.ready
