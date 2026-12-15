import TiltDB
import TiltImport
import Zone0708
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1416

private noncomputable def pk5664 : Packet EdenMoment.prices 5664 Bundle0708.v0 :=
  witness% EdenMoment.prices 5664 Zone708.valid0 Bundle0708.v0
private theorem check5664 : test 5664 Bundle0708.v0 (EdenMoment.prices 5664) pk5664.result = true := by decide +kernel
theorem ok5664 : Done EdenMoment.prices 5664 := ⟨Bundle0708.v0,pk5664,check5664⟩

private noncomputable def pk5665 : Packet EdenMoment.prices 5665 Bundle0708.v1 :=
  witness% EdenMoment.prices 5665 Zone708.valid1 Bundle0708.v1
private theorem check5665 : test 5665 Bundle0708.v1 (EdenMoment.prices 5665) pk5665.result = true := by decide +kernel
theorem ok5665 : Done EdenMoment.prices 5665 := ⟨Bundle0708.v1,pk5665,check5665⟩

private noncomputable def pk5666 : Packet EdenMoment.prices 5666 Bundle0708.v2 :=
  witness% EdenMoment.prices 5666 Zone708.valid2 Bundle0708.v2
private theorem check5666 : test 5666 Bundle0708.v2 (EdenMoment.prices 5666) pk5666.result = true := by decide +kernel
theorem ok5666 : Done EdenMoment.prices 5666 := ⟨Bundle0708.v2,pk5666,check5666⟩

private noncomputable def pk5667 : Packet EdenMoment.prices 5667 Bundle0708.v3 :=
  witness% EdenMoment.prices 5667 Zone708.valid3 Bundle0708.v3
private theorem check5667 : test 5667 Bundle0708.v3 (EdenMoment.prices 5667) pk5667.result = true := by decide +kernel
theorem ok5667 : Done EdenMoment.prices 5667 := ⟨Bundle0708.v3,pk5667,check5667⟩
theorem ready : Complete prices 5664 5668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5664) (EdenMoment.single ok5665)) (EdenMoment.merge (EdenMoment.single ok5666) (EdenMoment.single ok5667)))
end TiltSeg1416
#print axioms TiltSeg1416.ready
