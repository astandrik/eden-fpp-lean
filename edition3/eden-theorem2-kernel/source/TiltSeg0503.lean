import TiltDB
import TiltImport
import Zone0251
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0503

private noncomputable def pk2012 : Packet EdenMoment.prices 2012 Bundle0251.v4 :=
  witness% EdenMoment.prices 2012 Zone251.valid4 Bundle0251.v4
private theorem check2012 : test 2012 Bundle0251.v4 (EdenMoment.prices 2012) pk2012.result = true := by decide +kernel
theorem ok2012 : Done EdenMoment.prices 2012 := ⟨Bundle0251.v4,pk2012,check2012⟩

private noncomputable def pk2013 : Packet EdenMoment.prices 2013 Bundle0251.v5 :=
  witness% EdenMoment.prices 2013 Zone251.valid5 Bundle0251.v5
private theorem check2013 : test 2013 Bundle0251.v5 (EdenMoment.prices 2013) pk2013.result = true := by decide +kernel
theorem ok2013 : Done EdenMoment.prices 2013 := ⟨Bundle0251.v5,pk2013,check2013⟩

private noncomputable def pk2014 : Packet EdenMoment.prices 2014 Bundle0251.v6 :=
  witness% EdenMoment.prices 2014 Zone251.valid6 Bundle0251.v6
private theorem check2014 : test 2014 Bundle0251.v6 (EdenMoment.prices 2014) pk2014.result = true := by decide +kernel
theorem ok2014 : Done EdenMoment.prices 2014 := ⟨Bundle0251.v6,pk2014,check2014⟩

private noncomputable def pk2015 : Packet EdenMoment.prices 2015 Bundle0251.v7 :=
  witness% EdenMoment.prices 2015 Zone251.valid7 Bundle0251.v7
private theorem check2015 : test 2015 Bundle0251.v7 (EdenMoment.prices 2015) pk2015.result = true := by decide +kernel
theorem ok2015 : Done EdenMoment.prices 2015 := ⟨Bundle0251.v7,pk2015,check2015⟩
theorem ready : Complete prices 2012 2016 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2012) (EdenMoment.single ok2013)) (EdenMoment.merge (EdenMoment.single ok2014) (EdenMoment.single ok2015)))
end TiltSeg0503
#print axioms TiltSeg0503.ready
