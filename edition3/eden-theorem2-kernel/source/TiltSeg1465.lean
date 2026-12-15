import TiltDB
import TiltImport
import Zone0732
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1465

private noncomputable def pk5860 : Packet EdenMoment.prices 5860 Bundle0732.v4 :=
  witness% EdenMoment.prices 5860 Zone732.valid4 Bundle0732.v4
private theorem check5860 : test 5860 Bundle0732.v4 (EdenMoment.prices 5860) pk5860.result = true := by decide +kernel
theorem ok5860 : Done EdenMoment.prices 5860 := ⟨Bundle0732.v4,pk5860,check5860⟩

private noncomputable def pk5861 : Packet EdenMoment.prices 5861 Bundle0732.v5 :=
  witness% EdenMoment.prices 5861 Zone732.valid5 Bundle0732.v5
private theorem check5861 : test 5861 Bundle0732.v5 (EdenMoment.prices 5861) pk5861.result = true := by decide +kernel
theorem ok5861 : Done EdenMoment.prices 5861 := ⟨Bundle0732.v5,pk5861,check5861⟩

private noncomputable def pk5862 : Packet EdenMoment.prices 5862 Bundle0732.v6 :=
  witness% EdenMoment.prices 5862 Zone732.valid6 Bundle0732.v6
private theorem check5862 : test 5862 Bundle0732.v6 (EdenMoment.prices 5862) pk5862.result = true := by decide +kernel
theorem ok5862 : Done EdenMoment.prices 5862 := ⟨Bundle0732.v6,pk5862,check5862⟩

private noncomputable def pk5863 : Packet EdenMoment.prices 5863 Bundle0732.v7 :=
  witness% EdenMoment.prices 5863 Zone732.valid7 Bundle0732.v7
private theorem check5863 : test 5863 Bundle0732.v7 (EdenMoment.prices 5863) pk5863.result = true := by decide +kernel
theorem ok5863 : Done EdenMoment.prices 5863 := ⟨Bundle0732.v7,pk5863,check5863⟩
theorem ready : Complete prices 5860 5864 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5860) (EdenMoment.single ok5861)) (EdenMoment.merge (EdenMoment.single ok5862) (EdenMoment.single ok5863)))
end TiltSeg1465
#print axioms TiltSeg1465.ready
