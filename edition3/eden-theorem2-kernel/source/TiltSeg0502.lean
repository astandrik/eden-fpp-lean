import TiltDB
import TiltImport
import Zone0251
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0502

private noncomputable def pk2008 : Packet EdenMoment.prices 2008 Bundle0251.v0 :=
  witness% EdenMoment.prices 2008 Zone251.valid0 Bundle0251.v0
private theorem check2008 : test 2008 Bundle0251.v0 (EdenMoment.prices 2008) pk2008.result = true := by decide +kernel
theorem ok2008 : Done EdenMoment.prices 2008 := ⟨Bundle0251.v0,pk2008,check2008⟩

private noncomputable def pk2009 : Packet EdenMoment.prices 2009 Bundle0251.v1 :=
  witness% EdenMoment.prices 2009 Zone251.valid1 Bundle0251.v1
private theorem check2009 : test 2009 Bundle0251.v1 (EdenMoment.prices 2009) pk2009.result = true := by decide +kernel
theorem ok2009 : Done EdenMoment.prices 2009 := ⟨Bundle0251.v1,pk2009,check2009⟩

private noncomputable def pk2010 : Packet EdenMoment.prices 2010 Bundle0251.v2 :=
  witness% EdenMoment.prices 2010 Zone251.valid2 Bundle0251.v2
private theorem check2010 : test 2010 Bundle0251.v2 (EdenMoment.prices 2010) pk2010.result = true := by decide +kernel
theorem ok2010 : Done EdenMoment.prices 2010 := ⟨Bundle0251.v2,pk2010,check2010⟩

private noncomputable def pk2011 : Packet EdenMoment.prices 2011 Bundle0251.v3 :=
  witness% EdenMoment.prices 2011 Zone251.valid3 Bundle0251.v3
private theorem check2011 : test 2011 Bundle0251.v3 (EdenMoment.prices 2011) pk2011.result = true := by decide +kernel
theorem ok2011 : Done EdenMoment.prices 2011 := ⟨Bundle0251.v3,pk2011,check2011⟩
theorem ready : Complete prices 2008 2012 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2008) (EdenMoment.single ok2009)) (EdenMoment.merge (EdenMoment.single ok2010) (EdenMoment.single ok2011)))
end TiltSeg0502
#print axioms TiltSeg0502.ready
