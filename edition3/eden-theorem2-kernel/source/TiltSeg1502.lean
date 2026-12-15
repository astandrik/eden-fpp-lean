import TiltDB
import TiltImport
import Zone0751
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1502

private noncomputable def pk6008 : Packet EdenMoment.prices 6008 Bundle0751.v0 :=
  witness% EdenMoment.prices 6008 Zone751.valid0 Bundle0751.v0
private theorem check6008 : test 6008 Bundle0751.v0 (EdenMoment.prices 6008) pk6008.result = true := by decide +kernel
theorem ok6008 : Done EdenMoment.prices 6008 := ⟨Bundle0751.v0,pk6008,check6008⟩

private noncomputable def pk6009 : Packet EdenMoment.prices 6009 Bundle0751.v1 :=
  witness% EdenMoment.prices 6009 Zone751.valid1 Bundle0751.v1
private theorem check6009 : test 6009 Bundle0751.v1 (EdenMoment.prices 6009) pk6009.result = true := by decide +kernel
theorem ok6009 : Done EdenMoment.prices 6009 := ⟨Bundle0751.v1,pk6009,check6009⟩

private noncomputable def pk6010 : Packet EdenMoment.prices 6010 Bundle0751.v2 :=
  witness% EdenMoment.prices 6010 Zone751.valid2 Bundle0751.v2
private theorem check6010 : test 6010 Bundle0751.v2 (EdenMoment.prices 6010) pk6010.result = true := by decide +kernel
theorem ok6010 : Done EdenMoment.prices 6010 := ⟨Bundle0751.v2,pk6010,check6010⟩

private noncomputable def pk6011 : Packet EdenMoment.prices 6011 Bundle0751.v3 :=
  witness% EdenMoment.prices 6011 Zone751.valid3 Bundle0751.v3
private theorem check6011 : test 6011 Bundle0751.v3 (EdenMoment.prices 6011) pk6011.result = true := by decide +kernel
theorem ok6011 : Done EdenMoment.prices 6011 := ⟨Bundle0751.v3,pk6011,check6011⟩
theorem ready : Complete prices 6008 6012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6008) (EdenMoment.single ok6009)) (EdenMoment.merge (EdenMoment.single ok6010) (EdenMoment.single ok6011)))
end TiltSeg1502
#print axioms TiltSeg1502.ready
