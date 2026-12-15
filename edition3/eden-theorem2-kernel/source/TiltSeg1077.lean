import TiltDB
import TiltImport
import Zone0538
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg1077

private noncomputable def pk4308 : Packet EdenMoment.prices 4308 Bundle0538.v4 :=
  witness% EdenMoment.prices 4308 Zone538.valid4 Bundle0538.v4
private theorem check4308 : test 4308 Bundle0538.v4 (EdenMoment.prices 4308) pk4308.result = true := by decide +kernel
theorem ok4308 : Done EdenMoment.prices 4308 := ⟨Bundle0538.v4,pk4308,check4308⟩

private noncomputable def pk4309 : Packet EdenMoment.prices 4309 Bundle0538.v5 :=
  witness% EdenMoment.prices 4309 Zone538.valid5 Bundle0538.v5
private theorem check4309 : test 4309 Bundle0538.v5 (EdenMoment.prices 4309) pk4309.result = true := by decide +kernel
theorem ok4309 : Done EdenMoment.prices 4309 := ⟨Bundle0538.v5,pk4309,check4309⟩

private noncomputable def pk4310 : Packet EdenMoment.prices 4310 Bundle0538.v6 :=
  witness% EdenMoment.prices 4310 Zone538.valid6 Bundle0538.v6
private theorem check4310 : test 4310 Bundle0538.v6 (EdenMoment.prices 4310) pk4310.result = true := by decide +kernel
theorem ok4310 : Done EdenMoment.prices 4310 := ⟨Bundle0538.v6,pk4310,check4310⟩

private noncomputable def pk4311 : Packet EdenMoment.prices 4311 Bundle0538.v7 :=
  witness% EdenMoment.prices 4311 Zone538.valid7 Bundle0538.v7
private theorem check4311 : test 4311 Bundle0538.v7 (EdenMoment.prices 4311) pk4311.result = true := by decide +kernel
theorem ok4311 : Done EdenMoment.prices 4311 := ⟨Bundle0538.v7,pk4311,check4311⟩
theorem ready : Complete prices 4308 4312 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok4308) (EdenMoment.single ok4309)) (EdenMoment.merge (EdenMoment.single ok4310) (EdenMoment.single ok4311)))
end TiltSeg1077
#print axioms TiltSeg1077.ready
