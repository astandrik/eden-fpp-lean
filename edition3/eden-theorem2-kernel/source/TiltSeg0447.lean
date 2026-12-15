import TiltDB
import TiltImport
import Zone0223
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0447

private noncomputable def pk1788 : Packet EdenMoment.prices 1788 Bundle0223.v4 :=
  witness% EdenMoment.prices 1788 Zone223.valid4 Bundle0223.v4
private theorem check1788 : test 1788 Bundle0223.v4 (EdenMoment.prices 1788) pk1788.result = true := by decide +kernel
theorem ok1788 : Done EdenMoment.prices 1788 := ⟨Bundle0223.v4,pk1788,check1788⟩

private noncomputable def pk1789 : Packet EdenMoment.prices 1789 Bundle0223.v5 :=
  witness% EdenMoment.prices 1789 Zone223.valid5 Bundle0223.v5
private theorem check1789 : test 1789 Bundle0223.v5 (EdenMoment.prices 1789) pk1789.result = true := by decide +kernel
theorem ok1789 : Done EdenMoment.prices 1789 := ⟨Bundle0223.v5,pk1789,check1789⟩

private noncomputable def pk1790 : Packet EdenMoment.prices 1790 Bundle0223.v6 :=
  witness% EdenMoment.prices 1790 Zone223.valid6 Bundle0223.v6
private theorem check1790 : test 1790 Bundle0223.v6 (EdenMoment.prices 1790) pk1790.result = true := by decide +kernel
theorem ok1790 : Done EdenMoment.prices 1790 := ⟨Bundle0223.v6,pk1790,check1790⟩

private noncomputable def pk1791 : Packet EdenMoment.prices 1791 Bundle0223.v7 :=
  witness% EdenMoment.prices 1791 Zone223.valid7 Bundle0223.v7
private theorem check1791 : test 1791 Bundle0223.v7 (EdenMoment.prices 1791) pk1791.result = true := by decide +kernel
theorem ok1791 : Done EdenMoment.prices 1791 := ⟨Bundle0223.v7,pk1791,check1791⟩
theorem ready : Complete prices 1788 1792 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1788) (EdenMoment.single ok1789)) (EdenMoment.merge (EdenMoment.single ok1790) (EdenMoment.single ok1791)))
end TiltSeg0447
#print axioms TiltSeg0447.ready
