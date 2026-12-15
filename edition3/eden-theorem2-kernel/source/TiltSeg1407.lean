import TiltDB
import TiltImport
import Zone0703
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1407

private noncomputable def pk5628 : Packet EdenMoment.prices 5628 Bundle0703.v4 :=
  witness% EdenMoment.prices 5628 Zone703.valid4 Bundle0703.v4
private theorem check5628 : test 5628 Bundle0703.v4 (EdenMoment.prices 5628) pk5628.result = true := by decide +kernel
theorem ok5628 : Done EdenMoment.prices 5628 := ⟨Bundle0703.v4,pk5628,check5628⟩

private noncomputable def pk5629 : Packet EdenMoment.prices 5629 Bundle0703.v5 :=
  witness% EdenMoment.prices 5629 Zone703.valid5 Bundle0703.v5
private theorem check5629 : test 5629 Bundle0703.v5 (EdenMoment.prices 5629) pk5629.result = true := by decide +kernel
theorem ok5629 : Done EdenMoment.prices 5629 := ⟨Bundle0703.v5,pk5629,check5629⟩

private noncomputable def pk5630 : Packet EdenMoment.prices 5630 Bundle0703.v6 :=
  witness% EdenMoment.prices 5630 Zone703.valid6 Bundle0703.v6
private theorem check5630 : test 5630 Bundle0703.v6 (EdenMoment.prices 5630) pk5630.result = true := by decide +kernel
theorem ok5630 : Done EdenMoment.prices 5630 := ⟨Bundle0703.v6,pk5630,check5630⟩

private noncomputable def pk5631 : Packet EdenMoment.prices 5631 Bundle0703.v7 :=
  witness% EdenMoment.prices 5631 Zone703.valid7 Bundle0703.v7
private theorem check5631 : test 5631 Bundle0703.v7 (EdenMoment.prices 5631) pk5631.result = true := by decide +kernel
theorem ok5631 : Done EdenMoment.prices 5631 := ⟨Bundle0703.v7,pk5631,check5631⟩
theorem ready : Complete prices 5628 5632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok5628) (EdenMoment.single ok5629)) (EdenMoment.merge (EdenMoment.single ok5630) (EdenMoment.single ok5631)))
end TiltSeg1407
#print axioms TiltSeg1407.ready
