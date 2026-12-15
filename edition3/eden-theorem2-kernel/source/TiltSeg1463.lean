import TiltDB
import TiltImport
import Zone0731
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1463

private noncomputable def pk5852 : Packet EdenMoment.prices 5852 Bundle0731.v4 :=
  witness% EdenMoment.prices 5852 Zone731.valid4 Bundle0731.v4
private theorem check5852 : test 5852 Bundle0731.v4 (EdenMoment.prices 5852) pk5852.result = true := by decide +kernel
theorem ok5852 : Done EdenMoment.prices 5852 := ⟨Bundle0731.v4,pk5852,check5852⟩

private noncomputable def pk5853 : Packet EdenMoment.prices 5853 Bundle0731.v5 :=
  witness% EdenMoment.prices 5853 Zone731.valid5 Bundle0731.v5
private theorem check5853 : test 5853 Bundle0731.v5 (EdenMoment.prices 5853) pk5853.result = true := by decide +kernel
theorem ok5853 : Done EdenMoment.prices 5853 := ⟨Bundle0731.v5,pk5853,check5853⟩

private noncomputable def pk5854 : Packet EdenMoment.prices 5854 Bundle0731.v6 :=
  witness% EdenMoment.prices 5854 Zone731.valid6 Bundle0731.v6
private theorem check5854 : test 5854 Bundle0731.v6 (EdenMoment.prices 5854) pk5854.result = true := by decide +kernel
theorem ok5854 : Done EdenMoment.prices 5854 := ⟨Bundle0731.v6,pk5854,check5854⟩

private noncomputable def pk5855 : Packet EdenMoment.prices 5855 Bundle0731.v7 :=
  witness% EdenMoment.prices 5855 Zone731.valid7 Bundle0731.v7
private theorem check5855 : test 5855 Bundle0731.v7 (EdenMoment.prices 5855) pk5855.result = true := by decide +kernel
theorem ok5855 : Done EdenMoment.prices 5855 := ⟨Bundle0731.v7,pk5855,check5855⟩
theorem ready : Complete prices 5852 5856 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5852) (EdenMoment.single ok5853)) (EdenMoment.merge (EdenMoment.single ok5854) (EdenMoment.single ok5855)))
end TiltSeg1463
#print axioms TiltSeg1463.ready
