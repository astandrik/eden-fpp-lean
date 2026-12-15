import TiltDB
import TiltImport
import Zone0265
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0531

private noncomputable def pk2124 : Packet EdenMoment.prices 2124 Bundle0265.v4 :=
  witness% EdenMoment.prices 2124 Zone265.valid4 Bundle0265.v4
private theorem check2124 : test 2124 Bundle0265.v4 (EdenMoment.prices 2124) pk2124.result = true := by decide +kernel
theorem ok2124 : Done EdenMoment.prices 2124 := ⟨Bundle0265.v4,pk2124,check2124⟩

private noncomputable def pk2125 : Packet EdenMoment.prices 2125 Bundle0265.v5 :=
  witness% EdenMoment.prices 2125 Zone265.valid5 Bundle0265.v5
private theorem check2125 : test 2125 Bundle0265.v5 (EdenMoment.prices 2125) pk2125.result = true := by decide +kernel
theorem ok2125 : Done EdenMoment.prices 2125 := ⟨Bundle0265.v5,pk2125,check2125⟩

private noncomputable def pk2126 : Packet EdenMoment.prices 2126 Bundle0265.v6 :=
  witness% EdenMoment.prices 2126 Zone265.valid6 Bundle0265.v6
private theorem check2126 : test 2126 Bundle0265.v6 (EdenMoment.prices 2126) pk2126.result = true := by decide +kernel
theorem ok2126 : Done EdenMoment.prices 2126 := ⟨Bundle0265.v6,pk2126,check2126⟩

private noncomputable def pk2127 : Packet EdenMoment.prices 2127 Bundle0265.v7 :=
  witness% EdenMoment.prices 2127 Zone265.valid7 Bundle0265.v7
private theorem check2127 : test 2127 Bundle0265.v7 (EdenMoment.prices 2127) pk2127.result = true := by decide +kernel
theorem ok2127 : Done EdenMoment.prices 2127 := ⟨Bundle0265.v7,pk2127,check2127⟩
theorem ready : Complete prices 2124 2128 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2124) (EdenMoment.single ok2125)) (EdenMoment.merge (EdenMoment.single ok2126) (EdenMoment.single ok2127)))
end TiltSeg0531
#print axioms TiltSeg0531.ready
