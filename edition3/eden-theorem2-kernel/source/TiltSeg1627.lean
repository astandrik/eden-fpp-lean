import TiltDB
import TiltImport
import Zone0813
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1627

private noncomputable def pk6508 : Packet EdenMoment.prices 6508 Bundle0813.v4 :=
  witness% EdenMoment.prices 6508 Zone813.valid4 Bundle0813.v4
private theorem check6508 : test 6508 Bundle0813.v4 (EdenMoment.prices 6508) pk6508.result = true := by decide +kernel
theorem ok6508 : Done EdenMoment.prices 6508 := ⟨Bundle0813.v4,pk6508,check6508⟩

private noncomputable def pk6509 : Packet EdenMoment.prices 6509 Bundle0813.v5 :=
  witness% EdenMoment.prices 6509 Zone813.valid5 Bundle0813.v5
private theorem check6509 : test 6509 Bundle0813.v5 (EdenMoment.prices 6509) pk6509.result = true := by decide +kernel
theorem ok6509 : Done EdenMoment.prices 6509 := ⟨Bundle0813.v5,pk6509,check6509⟩

private noncomputable def pk6510 : Packet EdenMoment.prices 6510 Bundle0813.v6 :=
  witness% EdenMoment.prices 6510 Zone813.valid6 Bundle0813.v6
private theorem check6510 : test 6510 Bundle0813.v6 (EdenMoment.prices 6510) pk6510.result = true := by decide +kernel
theorem ok6510 : Done EdenMoment.prices 6510 := ⟨Bundle0813.v6,pk6510,check6510⟩

private noncomputable def pk6511 : Packet EdenMoment.prices 6511 Bundle0813.v7 :=
  witness% EdenMoment.prices 6511 Zone813.valid7 Bundle0813.v7
private theorem check6511 : test 6511 Bundle0813.v7 (EdenMoment.prices 6511) pk6511.result = true := by decide +kernel
theorem ok6511 : Done EdenMoment.prices 6511 := ⟨Bundle0813.v7,pk6511,check6511⟩
theorem ready : Complete prices 6508 6512 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok6508) (EdenMoment.single ok6509)) (EdenMoment.merge (EdenMoment.single ok6510) (EdenMoment.single ok6511)))
end TiltSeg1627
#print axioms TiltSeg1627.ready
