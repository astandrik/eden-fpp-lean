import TiltDB
import TiltImport
import Zone0213
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0427

private noncomputable def pk1708 : Packet EdenMoment.prices 1708 Bundle0213.v4 :=
  witness% EdenMoment.prices 1708 Zone213.valid4 Bundle0213.v4
private theorem check1708 : test 1708 Bundle0213.v4 (EdenMoment.prices 1708) pk1708.result = true := by decide +kernel
theorem ok1708 : Done EdenMoment.prices 1708 := ⟨Bundle0213.v4,pk1708,check1708⟩

private noncomputable def pk1709 : Packet EdenMoment.prices 1709 Bundle0213.v5 :=
  witness% EdenMoment.prices 1709 Zone213.valid5 Bundle0213.v5
private theorem check1709 : test 1709 Bundle0213.v5 (EdenMoment.prices 1709) pk1709.result = true := by decide +kernel
theorem ok1709 : Done EdenMoment.prices 1709 := ⟨Bundle0213.v5,pk1709,check1709⟩

private noncomputable def pk1710 : Packet EdenMoment.prices 1710 Bundle0213.v6 :=
  witness% EdenMoment.prices 1710 Zone213.valid6 Bundle0213.v6
private theorem check1710 : test 1710 Bundle0213.v6 (EdenMoment.prices 1710) pk1710.result = true := by decide +kernel
theorem ok1710 : Done EdenMoment.prices 1710 := ⟨Bundle0213.v6,pk1710,check1710⟩

private noncomputable def pk1711 : Packet EdenMoment.prices 1711 Bundle0213.v7 :=
  witness% EdenMoment.prices 1711 Zone213.valid7 Bundle0213.v7
private theorem check1711 : test 1711 Bundle0213.v7 (EdenMoment.prices 1711) pk1711.result = true := by decide +kernel
theorem ok1711 : Done EdenMoment.prices 1711 := ⟨Bundle0213.v7,pk1711,check1711⟩
theorem ready : Complete prices 1708 1712 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1708) (EdenMoment.single ok1709)) (EdenMoment.merge (EdenMoment.single ok1710) (EdenMoment.single ok1711)))
end TiltSeg0427
#print axioms TiltSeg0427.ready
