import TiltDB
import TiltImport
import Zone0663
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1326

private noncomputable def pk5304 : Packet EdenMoment.prices 5304 Bundle0663.v0 :=
  witness% EdenMoment.prices 5304 Zone663.valid0 Bundle0663.v0
private theorem check5304 : test 5304 Bundle0663.v0 (EdenMoment.prices 5304) pk5304.result = true := by decide +kernel
theorem ok5304 : Done EdenMoment.prices 5304 := ⟨Bundle0663.v0,pk5304,check5304⟩

private noncomputable def pk5305 : Packet EdenMoment.prices 5305 Bundle0663.v1 :=
  witness% EdenMoment.prices 5305 Zone663.valid1 Bundle0663.v1
private theorem check5305 : test 5305 Bundle0663.v1 (EdenMoment.prices 5305) pk5305.result = true := by decide +kernel
theorem ok5305 : Done EdenMoment.prices 5305 := ⟨Bundle0663.v1,pk5305,check5305⟩

private noncomputable def pk5306 : Packet EdenMoment.prices 5306 Bundle0663.v2 :=
  witness% EdenMoment.prices 5306 Zone663.valid2 Bundle0663.v2
private theorem check5306 : test 5306 Bundle0663.v2 (EdenMoment.prices 5306) pk5306.result = true := by decide +kernel
theorem ok5306 : Done EdenMoment.prices 5306 := ⟨Bundle0663.v2,pk5306,check5306⟩

private noncomputable def pk5307 : Packet EdenMoment.prices 5307 Bundle0663.v3 :=
  witness% EdenMoment.prices 5307 Zone663.valid3 Bundle0663.v3
private theorem check5307 : test 5307 Bundle0663.v3 (EdenMoment.prices 5307) pk5307.result = true := by decide +kernel
theorem ok5307 : Done EdenMoment.prices 5307 := ⟨Bundle0663.v3,pk5307,check5307⟩
theorem ready : Complete prices 5304 5308 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5304) (EdenMoment.single ok5305)) (EdenMoment.merge (EdenMoment.single ok5306) (EdenMoment.single ok5307)))
end TiltSeg1326
#print axioms TiltSeg1326.ready
