import TiltDB
import TiltImport
import Zone0078
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0157

private noncomputable def pk628 : Packet EdenMoment.prices 628 Bundle0078.v4 :=
  witness% EdenMoment.prices 628 Zone78.valid4 Bundle0078.v4
private theorem check628 : test 628 Bundle0078.v4 (EdenMoment.prices 628) pk628.result = true := by decide +kernel
theorem ok628 : Done EdenMoment.prices 628 := ⟨Bundle0078.v4,pk628,check628⟩

private noncomputable def pk629 : Packet EdenMoment.prices 629 Bundle0078.v5 :=
  witness% EdenMoment.prices 629 Zone78.valid5 Bundle0078.v5
private theorem check629 : test 629 Bundle0078.v5 (EdenMoment.prices 629) pk629.result = true := by decide +kernel
theorem ok629 : Done EdenMoment.prices 629 := ⟨Bundle0078.v5,pk629,check629⟩

private noncomputable def pk630 : Packet EdenMoment.prices 630 Bundle0078.v6 :=
  witness% EdenMoment.prices 630 Zone78.valid6 Bundle0078.v6
private theorem check630 : test 630 Bundle0078.v6 (EdenMoment.prices 630) pk630.result = true := by decide +kernel
theorem ok630 : Done EdenMoment.prices 630 := ⟨Bundle0078.v6,pk630,check630⟩

private noncomputable def pk631 : Packet EdenMoment.prices 631 Bundle0078.v7 :=
  witness% EdenMoment.prices 631 Zone78.valid7 Bundle0078.v7
private theorem check631 : test 631 Bundle0078.v7 (EdenMoment.prices 631) pk631.result = true := by decide +kernel
theorem ok631 : Done EdenMoment.prices 631 := ⟨Bundle0078.v7,pk631,check631⟩
theorem ready : Complete prices 628 632 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok628) (EdenMoment.single ok629)) (EdenMoment.merge (EdenMoment.single ok630) (EdenMoment.single ok631)))
end TiltSeg0157
#print axioms TiltSeg0157.ready
