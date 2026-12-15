import TiltDB
import TiltImport
import Zone0578
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1157

private noncomputable def pk4628 : Packet EdenMoment.prices 4628 Bundle0578.v4 :=
  witness% EdenMoment.prices 4628 Zone578.valid4 Bundle0578.v4
private theorem check4628 : test 4628 Bundle0578.v4 (EdenMoment.prices 4628) pk4628.result = true := by decide +kernel
theorem ok4628 : Done EdenMoment.prices 4628 := ⟨Bundle0578.v4,pk4628,check4628⟩

private noncomputable def pk4629 : Packet EdenMoment.prices 4629 Bundle0578.v5 :=
  witness% EdenMoment.prices 4629 Zone578.valid5 Bundle0578.v5
private theorem check4629 : test 4629 Bundle0578.v5 (EdenMoment.prices 4629) pk4629.result = true := by decide +kernel
theorem ok4629 : Done EdenMoment.prices 4629 := ⟨Bundle0578.v5,pk4629,check4629⟩

private noncomputable def pk4630 : Packet EdenMoment.prices 4630 Bundle0578.v6 :=
  witness% EdenMoment.prices 4630 Zone578.valid6 Bundle0578.v6
private theorem check4630 : test 4630 Bundle0578.v6 (EdenMoment.prices 4630) pk4630.result = true := by decide +kernel
theorem ok4630 : Done EdenMoment.prices 4630 := ⟨Bundle0578.v6,pk4630,check4630⟩

private noncomputable def pk4631 : Packet EdenMoment.prices 4631 Bundle0578.v7 :=
  witness% EdenMoment.prices 4631 Zone578.valid7 Bundle0578.v7
private theorem check4631 : test 4631 Bundle0578.v7 (EdenMoment.prices 4631) pk4631.result = true := by decide +kernel
theorem ok4631 : Done EdenMoment.prices 4631 := ⟨Bundle0578.v7,pk4631,check4631⟩
theorem ready : Complete prices 4628 4632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4628) (EdenMoment.single ok4629)) (EdenMoment.merge (EdenMoment.single ok4630) (EdenMoment.single ok4631)))
end TiltSeg1157
#print axioms TiltSeg1157.ready
