import TiltDB
import TiltImport
import Zone0039
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0079

private noncomputable def pk316 : Packet EdenMoment.prices 316 Bundle0039.v4 :=
  witness% EdenMoment.prices 316 Zone39.valid4 Bundle0039.v4
private theorem check316 : test 316 Bundle0039.v4 (EdenMoment.prices 316) pk316.result = true := by decide +kernel
theorem ok316 : Done EdenMoment.prices 316 := ⟨Bundle0039.v4,pk316,check316⟩

private noncomputable def pk317 : Packet EdenMoment.prices 317 Bundle0039.v5 :=
  witness% EdenMoment.prices 317 Zone39.valid5 Bundle0039.v5
private theorem check317 : test 317 Bundle0039.v5 (EdenMoment.prices 317) pk317.result = true := by decide +kernel
theorem ok317 : Done EdenMoment.prices 317 := ⟨Bundle0039.v5,pk317,check317⟩

private noncomputable def pk318 : Packet EdenMoment.prices 318 Bundle0039.v6 :=
  witness% EdenMoment.prices 318 Zone39.valid6 Bundle0039.v6
private theorem check318 : test 318 Bundle0039.v6 (EdenMoment.prices 318) pk318.result = true := by decide +kernel
theorem ok318 : Done EdenMoment.prices 318 := ⟨Bundle0039.v6,pk318,check318⟩

private noncomputable def pk319 : Packet EdenMoment.prices 319 Bundle0039.v7 :=
  witness% EdenMoment.prices 319 Zone39.valid7 Bundle0039.v7
private theorem check319 : test 319 Bundle0039.v7 (EdenMoment.prices 319) pk319.result = true := by decide +kernel
theorem ok319 : Done EdenMoment.prices 319 := ⟨Bundle0039.v7,pk319,check319⟩
theorem ready : Complete prices 316 320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok316) (EdenMoment.single ok317)) (EdenMoment.merge (EdenMoment.single ok318) (EdenMoment.single ok319)))
end TiltSeg0079
#print axioms TiltSeg0079.ready
