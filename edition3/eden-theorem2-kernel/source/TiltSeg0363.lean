import TiltDB
import TiltImport
import Zone0181
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0363

private noncomputable def pk1452 : Packet EdenMoment.prices 1452 Bundle0181.v4 :=
  witness% EdenMoment.prices 1452 Zone181.valid4 Bundle0181.v4
private theorem check1452 : test 1452 Bundle0181.v4 (EdenMoment.prices 1452) pk1452.result = true := by decide +kernel
theorem ok1452 : Done EdenMoment.prices 1452 := ⟨Bundle0181.v4,pk1452,check1452⟩

private noncomputable def pk1453 : Packet EdenMoment.prices 1453 Bundle0181.v5 :=
  witness% EdenMoment.prices 1453 Zone181.valid5 Bundle0181.v5
private theorem check1453 : test 1453 Bundle0181.v5 (EdenMoment.prices 1453) pk1453.result = true := by decide +kernel
theorem ok1453 : Done EdenMoment.prices 1453 := ⟨Bundle0181.v5,pk1453,check1453⟩

private noncomputable def pk1454 : Packet EdenMoment.prices 1454 Bundle0181.v6 :=
  witness% EdenMoment.prices 1454 Zone181.valid6 Bundle0181.v6
private theorem check1454 : test 1454 Bundle0181.v6 (EdenMoment.prices 1454) pk1454.result = true := by decide +kernel
theorem ok1454 : Done EdenMoment.prices 1454 := ⟨Bundle0181.v6,pk1454,check1454⟩

private noncomputable def pk1455 : Packet EdenMoment.prices 1455 Bundle0181.v7 :=
  witness% EdenMoment.prices 1455 Zone181.valid7 Bundle0181.v7
private theorem check1455 : test 1455 Bundle0181.v7 (EdenMoment.prices 1455) pk1455.result = true := by decide +kernel
theorem ok1455 : Done EdenMoment.prices 1455 := ⟨Bundle0181.v7,pk1455,check1455⟩
theorem ready : Complete prices 1452 1456 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1452) (EdenMoment.single ok1453)) (EdenMoment.merge (EdenMoment.single ok1454) (EdenMoment.single ok1455)))
end TiltSeg0363
#print axioms TiltSeg0363.ready
