import TiltDB
import TiltImport
import Zone0225
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0450

private noncomputable def pk1800 : Packet EdenMoment.prices 1800 Bundle0225.v0 :=
  witness% EdenMoment.prices 1800 Zone225.valid0 Bundle0225.v0
private theorem check1800 : test 1800 Bundle0225.v0 (EdenMoment.prices 1800) pk1800.result = true := by decide +kernel
theorem ok1800 : Done EdenMoment.prices 1800 := ⟨Bundle0225.v0,pk1800,check1800⟩

private noncomputable def pk1801 : Packet EdenMoment.prices 1801 Bundle0225.v1 :=
  witness% EdenMoment.prices 1801 Zone225.valid1 Bundle0225.v1
private theorem check1801 : test 1801 Bundle0225.v1 (EdenMoment.prices 1801) pk1801.result = true := by decide +kernel
theorem ok1801 : Done EdenMoment.prices 1801 := ⟨Bundle0225.v1,pk1801,check1801⟩

private noncomputable def pk1802 : Packet EdenMoment.prices 1802 Bundle0225.v2 :=
  witness% EdenMoment.prices 1802 Zone225.valid2 Bundle0225.v2
private theorem check1802 : test 1802 Bundle0225.v2 (EdenMoment.prices 1802) pk1802.result = true := by decide +kernel
theorem ok1802 : Done EdenMoment.prices 1802 := ⟨Bundle0225.v2,pk1802,check1802⟩

private noncomputable def pk1803 : Packet EdenMoment.prices 1803 Bundle0225.v3 :=
  witness% EdenMoment.prices 1803 Zone225.valid3 Bundle0225.v3
private theorem check1803 : test 1803 Bundle0225.v3 (EdenMoment.prices 1803) pk1803.result = true := by decide +kernel
theorem ok1803 : Done EdenMoment.prices 1803 := ⟨Bundle0225.v3,pk1803,check1803⟩
theorem ready : Complete prices 1800 1804 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1800) (EdenMoment.single ok1801)) (EdenMoment.merge (EdenMoment.single ok1802) (EdenMoment.single ok1803)))
end TiltSeg0450
#print axioms TiltSeg0450.ready
