import TiltDB
import TiltImport
import Zone0006
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0013

private noncomputable def pk52 : Packet EdenMoment.prices 52 Bundle0006.v4 :=
  witness% EdenMoment.prices 52 Zone6.valid4 Bundle0006.v4
private theorem check52 : test 52 Bundle0006.v4 (EdenMoment.prices 52) pk52.result = true := by decide +kernel
theorem ok52 : Done EdenMoment.prices 52 := ⟨Bundle0006.v4,pk52,check52⟩

private noncomputable def pk53 : Packet EdenMoment.prices 53 Bundle0006.v5 :=
  witness% EdenMoment.prices 53 Zone6.valid5 Bundle0006.v5
private theorem check53 : test 53 Bundle0006.v5 (EdenMoment.prices 53) pk53.result = true := by decide +kernel
theorem ok53 : Done EdenMoment.prices 53 := ⟨Bundle0006.v5,pk53,check53⟩

private noncomputable def pk54 : Packet EdenMoment.prices 54 Bundle0006.v6 :=
  witness% EdenMoment.prices 54 Zone6.valid6 Bundle0006.v6
private theorem check54 : test 54 Bundle0006.v6 (EdenMoment.prices 54) pk54.result = true := by decide +kernel
theorem ok54 : Done EdenMoment.prices 54 := ⟨Bundle0006.v6,pk54,check54⟩

private noncomputable def pk55 : Packet EdenMoment.prices 55 Bundle0006.v7 :=
  witness% EdenMoment.prices 55 Zone6.valid7 Bundle0006.v7
private theorem check55 : test 55 Bundle0006.v7 (EdenMoment.prices 55) pk55.result = true := by decide +kernel
theorem ok55 : Done EdenMoment.prices 55 := ⟨Bundle0006.v7,pk55,check55⟩
theorem ready : Complete prices 52 56 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok52) (EdenMoment.single ok53)) (EdenMoment.merge (EdenMoment.single ok54) (EdenMoment.single ok55)))
end TiltSeg0013
#print axioms TiltSeg0013.ready
