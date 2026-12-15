import TiltDB
import TiltImport
import Zone0225
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0451

private noncomputable def pk1804 : Packet EdenMoment.prices 1804 Bundle0225.v4 :=
  witness% EdenMoment.prices 1804 Zone225.valid4 Bundle0225.v4
private theorem check1804 : test 1804 Bundle0225.v4 (EdenMoment.prices 1804) pk1804.result = true := by decide +kernel
theorem ok1804 : Done EdenMoment.prices 1804 := ⟨Bundle0225.v4,pk1804,check1804⟩

private noncomputable def pk1805 : Packet EdenMoment.prices 1805 Bundle0225.v5 :=
  witness% EdenMoment.prices 1805 Zone225.valid5 Bundle0225.v5
private theorem check1805 : test 1805 Bundle0225.v5 (EdenMoment.prices 1805) pk1805.result = true := by decide +kernel
theorem ok1805 : Done EdenMoment.prices 1805 := ⟨Bundle0225.v5,pk1805,check1805⟩

private noncomputable def pk1806 : Packet EdenMoment.prices 1806 Bundle0225.v6 :=
  witness% EdenMoment.prices 1806 Zone225.valid6 Bundle0225.v6
private theorem check1806 : test 1806 Bundle0225.v6 (EdenMoment.prices 1806) pk1806.result = true := by decide +kernel
theorem ok1806 : Done EdenMoment.prices 1806 := ⟨Bundle0225.v6,pk1806,check1806⟩

private noncomputable def pk1807 : Packet EdenMoment.prices 1807 Bundle0225.v7 :=
  witness% EdenMoment.prices 1807 Zone225.valid7 Bundle0225.v7
private theorem check1807 : test 1807 Bundle0225.v7 (EdenMoment.prices 1807) pk1807.result = true := by decide +kernel
theorem ok1807 : Done EdenMoment.prices 1807 := ⟨Bundle0225.v7,pk1807,check1807⟩
theorem ready : Complete prices 1804 1808 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1804) (EdenMoment.single ok1805)) (EdenMoment.merge (EdenMoment.single ok1806) (EdenMoment.single ok1807)))
end TiltSeg0451
#print axioms TiltSeg0451.ready
