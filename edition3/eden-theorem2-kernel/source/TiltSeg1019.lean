import TiltDB
import TiltImport
import Zone0509
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1019

private noncomputable def pk4076 : Packet EdenMoment.prices 4076 Bundle0509.v4 :=
  witness% EdenMoment.prices 4076 Zone509.valid4 Bundle0509.v4
private theorem check4076 : test 4076 Bundle0509.v4 (EdenMoment.prices 4076) pk4076.result = true := by decide +kernel
theorem ok4076 : Done EdenMoment.prices 4076 := ⟨Bundle0509.v4,pk4076,check4076⟩

private noncomputable def pk4077 : Packet EdenMoment.prices 4077 Bundle0509.v5 :=
  witness% EdenMoment.prices 4077 Zone509.valid5 Bundle0509.v5
private theorem check4077 : test 4077 Bundle0509.v5 (EdenMoment.prices 4077) pk4077.result = true := by decide +kernel
theorem ok4077 : Done EdenMoment.prices 4077 := ⟨Bundle0509.v5,pk4077,check4077⟩

private noncomputable def pk4078 : Packet EdenMoment.prices 4078 Bundle0509.v6 :=
  witness% EdenMoment.prices 4078 Zone509.valid6 Bundle0509.v6
private theorem check4078 : test 4078 Bundle0509.v6 (EdenMoment.prices 4078) pk4078.result = true := by decide +kernel
theorem ok4078 : Done EdenMoment.prices 4078 := ⟨Bundle0509.v6,pk4078,check4078⟩

private noncomputable def pk4079 : Packet EdenMoment.prices 4079 Bundle0509.v7 :=
  witness% EdenMoment.prices 4079 Zone509.valid7 Bundle0509.v7
private theorem check4079 : test 4079 Bundle0509.v7 (EdenMoment.prices 4079) pk4079.result = true := by decide +kernel
theorem ok4079 : Done EdenMoment.prices 4079 := ⟨Bundle0509.v7,pk4079,check4079⟩
theorem ready : Complete prices 4076 4080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4076) (EdenMoment.single ok4077)) (EdenMoment.merge (EdenMoment.single ok4078) (EdenMoment.single ok4079)))
end TiltSeg1019
#print axioms TiltSeg1019.ready
