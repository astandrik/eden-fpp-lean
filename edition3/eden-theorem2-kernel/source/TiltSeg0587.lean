import TiltDB
import TiltImport
import Zone0293
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0587

private noncomputable def pk2348 : Packet EdenMoment.prices 2348 Bundle0293.v4 :=
  witness% EdenMoment.prices 2348 Zone293.valid4 Bundle0293.v4
private theorem check2348 : test 2348 Bundle0293.v4 (EdenMoment.prices 2348) pk2348.result = true := by decide +kernel
theorem ok2348 : Done EdenMoment.prices 2348 := ⟨Bundle0293.v4,pk2348,check2348⟩

private noncomputable def pk2349 : Packet EdenMoment.prices 2349 Bundle0293.v5 :=
  witness% EdenMoment.prices 2349 Zone293.valid5 Bundle0293.v5
private theorem check2349 : test 2349 Bundle0293.v5 (EdenMoment.prices 2349) pk2349.result = true := by decide +kernel
theorem ok2349 : Done EdenMoment.prices 2349 := ⟨Bundle0293.v5,pk2349,check2349⟩

private noncomputable def pk2350 : Packet EdenMoment.prices 2350 Bundle0293.v6 :=
  witness% EdenMoment.prices 2350 Zone293.valid6 Bundle0293.v6
private theorem check2350 : test 2350 Bundle0293.v6 (EdenMoment.prices 2350) pk2350.result = true := by decide +kernel
theorem ok2350 : Done EdenMoment.prices 2350 := ⟨Bundle0293.v6,pk2350,check2350⟩

private noncomputable def pk2351 : Packet EdenMoment.prices 2351 Bundle0293.v7 :=
  witness% EdenMoment.prices 2351 Zone293.valid7 Bundle0293.v7
private theorem check2351 : test 2351 Bundle0293.v7 (EdenMoment.prices 2351) pk2351.result = true := by decide +kernel
theorem ok2351 : Done EdenMoment.prices 2351 := ⟨Bundle0293.v7,pk2351,check2351⟩
theorem ready : Complete prices 2348 2352 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2348) (EdenMoment.single ok2349)) (EdenMoment.merge (EdenMoment.single ok2350) (EdenMoment.single ok2351)))
end TiltSeg0587
#print axioms TiltSeg0587.ready
