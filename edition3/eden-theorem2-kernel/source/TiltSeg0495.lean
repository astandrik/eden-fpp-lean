import TiltDB
import TiltImport
import Zone0247
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0495

private noncomputable def pk1980 : Packet EdenMoment.prices 1980 Bundle0247.v4 :=
  witness% EdenMoment.prices 1980 Zone247.valid4 Bundle0247.v4
private theorem check1980 : test 1980 Bundle0247.v4 (EdenMoment.prices 1980) pk1980.result = true := by decide +kernel
theorem ok1980 : Done EdenMoment.prices 1980 := ⟨Bundle0247.v4,pk1980,check1980⟩

private noncomputable def pk1981 : Packet EdenMoment.prices 1981 Bundle0247.v5 :=
  witness% EdenMoment.prices 1981 Zone247.valid5 Bundle0247.v5
private theorem check1981 : test 1981 Bundle0247.v5 (EdenMoment.prices 1981) pk1981.result = true := by decide +kernel
theorem ok1981 : Done EdenMoment.prices 1981 := ⟨Bundle0247.v5,pk1981,check1981⟩

private noncomputable def pk1982 : Packet EdenMoment.prices 1982 Bundle0247.v6 :=
  witness% EdenMoment.prices 1982 Zone247.valid6 Bundle0247.v6
private theorem check1982 : test 1982 Bundle0247.v6 (EdenMoment.prices 1982) pk1982.result = true := by decide +kernel
theorem ok1982 : Done EdenMoment.prices 1982 := ⟨Bundle0247.v6,pk1982,check1982⟩

private noncomputable def pk1983 : Packet EdenMoment.prices 1983 Bundle0247.v7 :=
  witness% EdenMoment.prices 1983 Zone247.valid7 Bundle0247.v7
private theorem check1983 : test 1983 Bundle0247.v7 (EdenMoment.prices 1983) pk1983.result = true := by decide +kernel
theorem ok1983 : Done EdenMoment.prices 1983 := ⟨Bundle0247.v7,pk1983,check1983⟩
theorem ready : Complete prices 1980 1984 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1980) (EdenMoment.single ok1981)) (EdenMoment.merge (EdenMoment.single ok1982) (EdenMoment.single ok1983)))
end TiltSeg0495
#print axioms TiltSeg0495.ready
