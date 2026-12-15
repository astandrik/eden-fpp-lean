import TiltDB
import TiltImport
import Zone0166
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0333

private noncomputable def pk1332 : Packet EdenMoment.prices 1332 Bundle0166.v4 :=
  witness% EdenMoment.prices 1332 Zone166.valid4 Bundle0166.v4
private theorem check1332 : test 1332 Bundle0166.v4 (EdenMoment.prices 1332) pk1332.result = true := by decide +kernel
theorem ok1332 : Done EdenMoment.prices 1332 := ⟨Bundle0166.v4,pk1332,check1332⟩

private noncomputable def pk1333 : Packet EdenMoment.prices 1333 Bundle0166.v5 :=
  witness% EdenMoment.prices 1333 Zone166.valid5 Bundle0166.v5
private theorem check1333 : test 1333 Bundle0166.v5 (EdenMoment.prices 1333) pk1333.result = true := by decide +kernel
theorem ok1333 : Done EdenMoment.prices 1333 := ⟨Bundle0166.v5,pk1333,check1333⟩

private noncomputable def pk1334 : Packet EdenMoment.prices 1334 Bundle0166.v6 :=
  witness% EdenMoment.prices 1334 Zone166.valid6 Bundle0166.v6
private theorem check1334 : test 1334 Bundle0166.v6 (EdenMoment.prices 1334) pk1334.result = true := by decide +kernel
theorem ok1334 : Done EdenMoment.prices 1334 := ⟨Bundle0166.v6,pk1334,check1334⟩

private noncomputable def pk1335 : Packet EdenMoment.prices 1335 Bundle0166.v7 :=
  witness% EdenMoment.prices 1335 Zone166.valid7 Bundle0166.v7
private theorem check1335 : test 1335 Bundle0166.v7 (EdenMoment.prices 1335) pk1335.result = true := by decide +kernel
theorem ok1335 : Done EdenMoment.prices 1335 := ⟨Bundle0166.v7,pk1335,check1335⟩
theorem ready : Complete prices 1332 1336 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1332) (EdenMoment.single ok1333)) (EdenMoment.merge (EdenMoment.single ok1334) (EdenMoment.single ok1335)))
end TiltSeg0333
#print axioms TiltSeg0333.ready
