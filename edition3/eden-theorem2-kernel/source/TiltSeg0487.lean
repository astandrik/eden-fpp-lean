import TiltDB
import TiltImport
import Zone0243
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0487

private noncomputable def pk1948 : Packet EdenMoment.prices 1948 Bundle0243.v4 :=
  witness% EdenMoment.prices 1948 Zone243.valid4 Bundle0243.v4
private theorem check1948 : test 1948 Bundle0243.v4 (EdenMoment.prices 1948) pk1948.result = true := by decide +kernel
theorem ok1948 : Done EdenMoment.prices 1948 := ⟨Bundle0243.v4,pk1948,check1948⟩

private noncomputable def pk1949 : Packet EdenMoment.prices 1949 Bundle0243.v5 :=
  witness% EdenMoment.prices 1949 Zone243.valid5 Bundle0243.v5
private theorem check1949 : test 1949 Bundle0243.v5 (EdenMoment.prices 1949) pk1949.result = true := by decide +kernel
theorem ok1949 : Done EdenMoment.prices 1949 := ⟨Bundle0243.v5,pk1949,check1949⟩

private noncomputable def pk1950 : Packet EdenMoment.prices 1950 Bundle0243.v6 :=
  witness% EdenMoment.prices 1950 Zone243.valid6 Bundle0243.v6
private theorem check1950 : test 1950 Bundle0243.v6 (EdenMoment.prices 1950) pk1950.result = true := by decide +kernel
theorem ok1950 : Done EdenMoment.prices 1950 := ⟨Bundle0243.v6,pk1950,check1950⟩

private noncomputable def pk1951 : Packet EdenMoment.prices 1951 Bundle0243.v7 :=
  witness% EdenMoment.prices 1951 Zone243.valid7 Bundle0243.v7
private theorem check1951 : test 1951 Bundle0243.v7 (EdenMoment.prices 1951) pk1951.result = true := by decide +kernel
theorem ok1951 : Done EdenMoment.prices 1951 := ⟨Bundle0243.v7,pk1951,check1951⟩
theorem ready : Complete prices 1948 1952 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1948) (EdenMoment.single ok1949)) (EdenMoment.merge (EdenMoment.single ok1950) (EdenMoment.single ok1951)))
end TiltSeg0487
#print axioms TiltSeg0487.ready
