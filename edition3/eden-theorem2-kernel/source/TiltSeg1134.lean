import TiltDB
import TiltImport
import Zone0567
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1134

private noncomputable def pk4536 : Packet EdenMoment.prices 4536 Bundle0567.v0 :=
  witness% EdenMoment.prices 4536 Zone567.valid0 Bundle0567.v0
private theorem check4536 : test 4536 Bundle0567.v0 (EdenMoment.prices 4536) pk4536.result = true := by decide +kernel
theorem ok4536 : Done EdenMoment.prices 4536 := ⟨Bundle0567.v0,pk4536,check4536⟩

private noncomputable def pk4537 : Packet EdenMoment.prices 4537 Bundle0567.v1 :=
  witness% EdenMoment.prices 4537 Zone567.valid1 Bundle0567.v1
private theorem check4537 : test 4537 Bundle0567.v1 (EdenMoment.prices 4537) pk4537.result = true := by decide +kernel
theorem ok4537 : Done EdenMoment.prices 4537 := ⟨Bundle0567.v1,pk4537,check4537⟩

private noncomputable def pk4538 : Packet EdenMoment.prices 4538 Bundle0567.v2 :=
  witness% EdenMoment.prices 4538 Zone567.valid2 Bundle0567.v2
private theorem check4538 : test 4538 Bundle0567.v2 (EdenMoment.prices 4538) pk4538.result = true := by decide +kernel
theorem ok4538 : Done EdenMoment.prices 4538 := ⟨Bundle0567.v2,pk4538,check4538⟩

private noncomputable def pk4539 : Packet EdenMoment.prices 4539 Bundle0567.v3 :=
  witness% EdenMoment.prices 4539 Zone567.valid3 Bundle0567.v3
private theorem check4539 : test 4539 Bundle0567.v3 (EdenMoment.prices 4539) pk4539.result = true := by decide +kernel
theorem ok4539 : Done EdenMoment.prices 4539 := ⟨Bundle0567.v3,pk4539,check4539⟩
theorem ready : Complete prices 4536 4540 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4536) (EdenMoment.single ok4537)) (EdenMoment.merge (EdenMoment.single ok4538) (EdenMoment.single ok4539)))
end TiltSeg1134
#print axioms TiltSeg1134.ready
