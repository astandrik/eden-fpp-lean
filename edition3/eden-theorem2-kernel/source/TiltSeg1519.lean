import TiltDB
import TiltImport
import Zone0759
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1519

private noncomputable def pk6076 : Packet EdenMoment.prices 6076 Bundle0759.v4 :=
  witness% EdenMoment.prices 6076 Zone759.valid4 Bundle0759.v4
private theorem check6076 : test 6076 Bundle0759.v4 (EdenMoment.prices 6076) pk6076.result = true := by decide +kernel
theorem ok6076 : Done EdenMoment.prices 6076 := ⟨Bundle0759.v4,pk6076,check6076⟩

private noncomputable def pk6077 : Packet EdenMoment.prices 6077 Bundle0759.v5 :=
  witness% EdenMoment.prices 6077 Zone759.valid5 Bundle0759.v5
private theorem check6077 : test 6077 Bundle0759.v5 (EdenMoment.prices 6077) pk6077.result = true := by decide +kernel
theorem ok6077 : Done EdenMoment.prices 6077 := ⟨Bundle0759.v5,pk6077,check6077⟩

private noncomputable def pk6078 : Packet EdenMoment.prices 6078 Bundle0759.v6 :=
  witness% EdenMoment.prices 6078 Zone759.valid6 Bundle0759.v6
private theorem check6078 : test 6078 Bundle0759.v6 (EdenMoment.prices 6078) pk6078.result = true := by decide +kernel
theorem ok6078 : Done EdenMoment.prices 6078 := ⟨Bundle0759.v6,pk6078,check6078⟩

private noncomputable def pk6079 : Packet EdenMoment.prices 6079 Bundle0759.v7 :=
  witness% EdenMoment.prices 6079 Zone759.valid7 Bundle0759.v7
private theorem check6079 : test 6079 Bundle0759.v7 (EdenMoment.prices 6079) pk6079.result = true := by decide +kernel
theorem ok6079 : Done EdenMoment.prices 6079 := ⟨Bundle0759.v7,pk6079,check6079⟩
theorem ready : Complete prices 6076 6080 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6076) (EdenMoment.single ok6077)) (EdenMoment.merge (EdenMoment.single ok6078) (EdenMoment.single ok6079)))
end TiltSeg1519
#print axioms TiltSeg1519.ready
