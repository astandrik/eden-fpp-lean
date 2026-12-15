import TiltDB
import TiltImport
import Zone0164
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0329

private noncomputable def pk1316 : Packet EdenMoment.prices 1316 Bundle0164.v4 :=
  witness% EdenMoment.prices 1316 Zone164.valid4 Bundle0164.v4
private theorem check1316 : test 1316 Bundle0164.v4 (EdenMoment.prices 1316) pk1316.result = true := by decide +kernel
theorem ok1316 : Done EdenMoment.prices 1316 := ⟨Bundle0164.v4,pk1316,check1316⟩

private noncomputable def pk1317 : Packet EdenMoment.prices 1317 Bundle0164.v5 :=
  witness% EdenMoment.prices 1317 Zone164.valid5 Bundle0164.v5
private theorem check1317 : test 1317 Bundle0164.v5 (EdenMoment.prices 1317) pk1317.result = true := by decide +kernel
theorem ok1317 : Done EdenMoment.prices 1317 := ⟨Bundle0164.v5,pk1317,check1317⟩

private noncomputable def pk1318 : Packet EdenMoment.prices 1318 Bundle0164.v6 :=
  witness% EdenMoment.prices 1318 Zone164.valid6 Bundle0164.v6
private theorem check1318 : test 1318 Bundle0164.v6 (EdenMoment.prices 1318) pk1318.result = true := by decide +kernel
theorem ok1318 : Done EdenMoment.prices 1318 := ⟨Bundle0164.v6,pk1318,check1318⟩

private noncomputable def pk1319 : Packet EdenMoment.prices 1319 Bundle0164.v7 :=
  witness% EdenMoment.prices 1319 Zone164.valid7 Bundle0164.v7
private theorem check1319 : test 1319 Bundle0164.v7 (EdenMoment.prices 1319) pk1319.result = true := by decide +kernel
theorem ok1319 : Done EdenMoment.prices 1319 := ⟨Bundle0164.v7,pk1319,check1319⟩
theorem ready : Complete prices 1316 1320 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1316) (EdenMoment.single ok1317)) (EdenMoment.merge (EdenMoment.single ok1318) (EdenMoment.single ok1319)))
end TiltSeg0329
#print axioms TiltSeg0329.ready
