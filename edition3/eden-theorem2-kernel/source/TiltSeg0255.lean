import TiltDB
import TiltImport
import Zone0127
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0255

private noncomputable def pk1020 : Packet EdenMoment.prices 1020 Bundle0127.v4 :=
  witness% EdenMoment.prices 1020 Zone127.valid4 Bundle0127.v4
private theorem check1020 : test 1020 Bundle0127.v4 (EdenMoment.prices 1020) pk1020.result = true := by decide +kernel
theorem ok1020 : Done EdenMoment.prices 1020 := ⟨Bundle0127.v4,pk1020,check1020⟩

private noncomputable def pk1021 : Packet EdenMoment.prices 1021 Bundle0127.v5 :=
  witness% EdenMoment.prices 1021 Zone127.valid5 Bundle0127.v5
private theorem check1021 : test 1021 Bundle0127.v5 (EdenMoment.prices 1021) pk1021.result = true := by decide +kernel
theorem ok1021 : Done EdenMoment.prices 1021 := ⟨Bundle0127.v5,pk1021,check1021⟩

private noncomputable def pk1022 : Packet EdenMoment.prices 1022 Bundle0127.v6 :=
  witness% EdenMoment.prices 1022 Zone127.valid6 Bundle0127.v6
private theorem check1022 : test 1022 Bundle0127.v6 (EdenMoment.prices 1022) pk1022.result = true := by decide +kernel
theorem ok1022 : Done EdenMoment.prices 1022 := ⟨Bundle0127.v6,pk1022,check1022⟩

private noncomputable def pk1023 : Packet EdenMoment.prices 1023 Bundle0127.v7 :=
  witness% EdenMoment.prices 1023 Zone127.valid7 Bundle0127.v7
private theorem check1023 : test 1023 Bundle0127.v7 (EdenMoment.prices 1023) pk1023.result = true := by decide +kernel
theorem ok1023 : Done EdenMoment.prices 1023 := ⟨Bundle0127.v7,pk1023,check1023⟩
theorem ready : Complete prices 1020 1024 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1020) (EdenMoment.single ok1021)) (EdenMoment.merge (EdenMoment.single ok1022) (EdenMoment.single ok1023)))
end TiltSeg0255
#print axioms TiltSeg0255.ready
