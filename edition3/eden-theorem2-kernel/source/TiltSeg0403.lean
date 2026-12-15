import TiltDB
import TiltImport
import Zone0201
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0403

private noncomputable def pk1612 : Packet EdenMoment.prices 1612 Bundle0201.v4 :=
  witness% EdenMoment.prices 1612 Zone201.valid4 Bundle0201.v4
private theorem check1612 : test 1612 Bundle0201.v4 (EdenMoment.prices 1612) pk1612.result = true := by decide +kernel
theorem ok1612 : Done EdenMoment.prices 1612 := ⟨Bundle0201.v4,pk1612,check1612⟩

private noncomputable def pk1613 : Packet EdenMoment.prices 1613 Bundle0201.v5 :=
  witness% EdenMoment.prices 1613 Zone201.valid5 Bundle0201.v5
private theorem check1613 : test 1613 Bundle0201.v5 (EdenMoment.prices 1613) pk1613.result = true := by decide +kernel
theorem ok1613 : Done EdenMoment.prices 1613 := ⟨Bundle0201.v5,pk1613,check1613⟩

private noncomputable def pk1614 : Packet EdenMoment.prices 1614 Bundle0201.v6 :=
  witness% EdenMoment.prices 1614 Zone201.valid6 Bundle0201.v6
private theorem check1614 : test 1614 Bundle0201.v6 (EdenMoment.prices 1614) pk1614.result = true := by decide +kernel
theorem ok1614 : Done EdenMoment.prices 1614 := ⟨Bundle0201.v6,pk1614,check1614⟩

private noncomputable def pk1615 : Packet EdenMoment.prices 1615 Bundle0201.v7 :=
  witness% EdenMoment.prices 1615 Zone201.valid7 Bundle0201.v7
private theorem check1615 : test 1615 Bundle0201.v7 (EdenMoment.prices 1615) pk1615.result = true := by decide +kernel
theorem ok1615 : Done EdenMoment.prices 1615 := ⟨Bundle0201.v7,pk1615,check1615⟩
theorem ready : Complete prices 1612 1616 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1612) (EdenMoment.single ok1613)) (EdenMoment.merge (EdenMoment.single ok1614) (EdenMoment.single ok1615)))
end TiltSeg0403
#print axioms TiltSeg0403.ready
