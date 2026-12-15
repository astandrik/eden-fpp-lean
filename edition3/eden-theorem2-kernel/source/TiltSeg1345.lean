import TiltDB
import TiltImport
import Zone0672
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1345

private noncomputable def pk5380 : Packet EdenMoment.prices 5380 Bundle0672.v4 :=
  witness% EdenMoment.prices 5380 Zone672.valid4 Bundle0672.v4
private theorem check5380 : test 5380 Bundle0672.v4 (EdenMoment.prices 5380) pk5380.result = true := by decide +kernel
theorem ok5380 : Done EdenMoment.prices 5380 := ⟨Bundle0672.v4,pk5380,check5380⟩

private noncomputable def pk5381 : Packet EdenMoment.prices 5381 Bundle0672.v5 :=
  witness% EdenMoment.prices 5381 Zone672.valid5 Bundle0672.v5
private theorem check5381 : test 5381 Bundle0672.v5 (EdenMoment.prices 5381) pk5381.result = true := by decide +kernel
theorem ok5381 : Done EdenMoment.prices 5381 := ⟨Bundle0672.v5,pk5381,check5381⟩

private noncomputable def pk5382 : Packet EdenMoment.prices 5382 Bundle0672.v6 :=
  witness% EdenMoment.prices 5382 Zone672.valid6 Bundle0672.v6
private theorem check5382 : test 5382 Bundle0672.v6 (EdenMoment.prices 5382) pk5382.result = true := by decide +kernel
theorem ok5382 : Done EdenMoment.prices 5382 := ⟨Bundle0672.v6,pk5382,check5382⟩

private noncomputable def pk5383 : Packet EdenMoment.prices 5383 Bundle0672.v7 :=
  witness% EdenMoment.prices 5383 Zone672.valid7 Bundle0672.v7
private theorem check5383 : test 5383 Bundle0672.v7 (EdenMoment.prices 5383) pk5383.result = true := by decide +kernel
theorem ok5383 : Done EdenMoment.prices 5383 := ⟨Bundle0672.v7,pk5383,check5383⟩
theorem ready : Complete prices 5380 5384 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5380) (EdenMoment.single ok5381)) (EdenMoment.merge (EdenMoment.single ok5382) (EdenMoment.single ok5383)))
end TiltSeg1345
#print axioms TiltSeg1345.ready
