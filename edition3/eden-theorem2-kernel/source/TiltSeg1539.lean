import TiltDB
import TiltImport
import Zone0769
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1539

private noncomputable def pk6156 : Packet EdenMoment.prices 6156 Bundle0769.v4 :=
  witness% EdenMoment.prices 6156 Zone769.valid4 Bundle0769.v4
private theorem check6156 : test 6156 Bundle0769.v4 (EdenMoment.prices 6156) pk6156.result = true := by decide +kernel
theorem ok6156 : Done EdenMoment.prices 6156 := ⟨Bundle0769.v4,pk6156,check6156⟩

private noncomputable def pk6157 : Packet EdenMoment.prices 6157 Bundle0769.v5 :=
  witness% EdenMoment.prices 6157 Zone769.valid5 Bundle0769.v5
private theorem check6157 : test 6157 Bundle0769.v5 (EdenMoment.prices 6157) pk6157.result = true := by decide +kernel
theorem ok6157 : Done EdenMoment.prices 6157 := ⟨Bundle0769.v5,pk6157,check6157⟩

private noncomputable def pk6158 : Packet EdenMoment.prices 6158 Bundle0769.v6 :=
  witness% EdenMoment.prices 6158 Zone769.valid6 Bundle0769.v6
private theorem check6158 : test 6158 Bundle0769.v6 (EdenMoment.prices 6158) pk6158.result = true := by decide +kernel
theorem ok6158 : Done EdenMoment.prices 6158 := ⟨Bundle0769.v6,pk6158,check6158⟩

private noncomputable def pk6159 : Packet EdenMoment.prices 6159 Bundle0769.v7 :=
  witness% EdenMoment.prices 6159 Zone769.valid7 Bundle0769.v7
private theorem check6159 : test 6159 Bundle0769.v7 (EdenMoment.prices 6159) pk6159.result = true := by decide +kernel
theorem ok6159 : Done EdenMoment.prices 6159 := ⟨Bundle0769.v7,pk6159,check6159⟩
theorem ready : Complete prices 6156 6160 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6156) (EdenMoment.single ok6157)) (EdenMoment.merge (EdenMoment.single ok6158) (EdenMoment.single ok6159)))
end TiltSeg1539
#print axioms TiltSeg1539.ready
