import TiltDB
import TiltImport
import Zone0708
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1417

private noncomputable def pk5668 : Packet EdenMoment.prices 5668 Bundle0708.v4 :=
  witness% EdenMoment.prices 5668 Zone708.valid4 Bundle0708.v4
private theorem check5668 : test 5668 Bundle0708.v4 (EdenMoment.prices 5668) pk5668.result = true := by decide +kernel
theorem ok5668 : Done EdenMoment.prices 5668 := ⟨Bundle0708.v4,pk5668,check5668⟩

private noncomputable def pk5669 : Packet EdenMoment.prices 5669 Bundle0708.v5 :=
  witness% EdenMoment.prices 5669 Zone708.valid5 Bundle0708.v5
private theorem check5669 : test 5669 Bundle0708.v5 (EdenMoment.prices 5669) pk5669.result = true := by decide +kernel
theorem ok5669 : Done EdenMoment.prices 5669 := ⟨Bundle0708.v5,pk5669,check5669⟩

private noncomputable def pk5670 : Packet EdenMoment.prices 5670 Bundle0708.v6 :=
  witness% EdenMoment.prices 5670 Zone708.valid6 Bundle0708.v6
private theorem check5670 : test 5670 Bundle0708.v6 (EdenMoment.prices 5670) pk5670.result = true := by decide +kernel
theorem ok5670 : Done EdenMoment.prices 5670 := ⟨Bundle0708.v6,pk5670,check5670⟩

private noncomputable def pk5671 : Packet EdenMoment.prices 5671 Bundle0708.v7 :=
  witness% EdenMoment.prices 5671 Zone708.valid7 Bundle0708.v7
private theorem check5671 : test 5671 Bundle0708.v7 (EdenMoment.prices 5671) pk5671.result = true := by decide +kernel
theorem ok5671 : Done EdenMoment.prices 5671 := ⟨Bundle0708.v7,pk5671,check5671⟩
theorem ready : Complete prices 5668 5672 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5668) (EdenMoment.single ok5669)) (EdenMoment.merge (EdenMoment.single ok5670) (EdenMoment.single ok5671)))
end TiltSeg1417
#print axioms TiltSeg1417.ready
