import TiltDB
import TiltImport
import Zone0208
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0416

private noncomputable def pk1664 : Packet EdenMoment.prices 1664 Bundle0208.v0 :=
  witness% EdenMoment.prices 1664 Zone208.valid0 Bundle0208.v0
private theorem check1664 : test 1664 Bundle0208.v0 (EdenMoment.prices 1664) pk1664.result = true := by decide +kernel
theorem ok1664 : Done EdenMoment.prices 1664 := ⟨Bundle0208.v0,pk1664,check1664⟩

private noncomputable def pk1665 : Packet EdenMoment.prices 1665 Bundle0208.v1 :=
  witness% EdenMoment.prices 1665 Zone208.valid1 Bundle0208.v1
private theorem check1665 : test 1665 Bundle0208.v1 (EdenMoment.prices 1665) pk1665.result = true := by decide +kernel
theorem ok1665 : Done EdenMoment.prices 1665 := ⟨Bundle0208.v1,pk1665,check1665⟩

private noncomputable def pk1666 : Packet EdenMoment.prices 1666 Bundle0208.v2 :=
  witness% EdenMoment.prices 1666 Zone208.valid2 Bundle0208.v2
private theorem check1666 : test 1666 Bundle0208.v2 (EdenMoment.prices 1666) pk1666.result = true := by decide +kernel
theorem ok1666 : Done EdenMoment.prices 1666 := ⟨Bundle0208.v2,pk1666,check1666⟩

private noncomputable def pk1667 : Packet EdenMoment.prices 1667 Bundle0208.v3 :=
  witness% EdenMoment.prices 1667 Zone208.valid3 Bundle0208.v3
private theorem check1667 : test 1667 Bundle0208.v3 (EdenMoment.prices 1667) pk1667.result = true := by decide +kernel
theorem ok1667 : Done EdenMoment.prices 1667 := ⟨Bundle0208.v3,pk1667,check1667⟩
theorem ready : Complete prices 1664 1668 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1664) (EdenMoment.single ok1665)) (EdenMoment.merge (EdenMoment.single ok1666) (EdenMoment.single ok1667)))
end TiltSeg0416
#print axioms TiltSeg0416.ready
