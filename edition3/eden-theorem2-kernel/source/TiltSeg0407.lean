import TiltDB
import TiltImport
import Zone0203
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0407

private noncomputable def pk1628 : Packet EdenMoment.prices 1628 Bundle0203.v4 :=
  witness% EdenMoment.prices 1628 Zone203.valid4 Bundle0203.v4
private theorem check1628 : test 1628 Bundle0203.v4 (EdenMoment.prices 1628) pk1628.result = true := by decide +kernel
theorem ok1628 : Done EdenMoment.prices 1628 := ⟨Bundle0203.v4,pk1628,check1628⟩

private noncomputable def pk1629 : Packet EdenMoment.prices 1629 Bundle0203.v5 :=
  witness% EdenMoment.prices 1629 Zone203.valid5 Bundle0203.v5
private theorem check1629 : test 1629 Bundle0203.v5 (EdenMoment.prices 1629) pk1629.result = true := by decide +kernel
theorem ok1629 : Done EdenMoment.prices 1629 := ⟨Bundle0203.v5,pk1629,check1629⟩

private noncomputable def pk1630 : Packet EdenMoment.prices 1630 Bundle0203.v6 :=
  witness% EdenMoment.prices 1630 Zone203.valid6 Bundle0203.v6
private theorem check1630 : test 1630 Bundle0203.v6 (EdenMoment.prices 1630) pk1630.result = true := by decide +kernel
theorem ok1630 : Done EdenMoment.prices 1630 := ⟨Bundle0203.v6,pk1630,check1630⟩

private noncomputable def pk1631 : Packet EdenMoment.prices 1631 Bundle0203.v7 :=
  witness% EdenMoment.prices 1631 Zone203.valid7 Bundle0203.v7
private theorem check1631 : test 1631 Bundle0203.v7 (EdenMoment.prices 1631) pk1631.result = true := by decide +kernel
theorem ok1631 : Done EdenMoment.prices 1631 := ⟨Bundle0203.v7,pk1631,check1631⟩
theorem ready : Complete prices 1628 1632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1628) (EdenMoment.single ok1629)) (EdenMoment.merge (EdenMoment.single ok1630) (EdenMoment.single ok1631)))
end TiltSeg0407
#print axioms TiltSeg0407.ready
