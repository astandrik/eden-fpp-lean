import TiltDB
import TiltImport
import Zone0243
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0486

private noncomputable def pk1944 : Packet EdenMoment.prices 1944 Bundle0243.v0 :=
  witness% EdenMoment.prices 1944 Zone243.valid0 Bundle0243.v0
private theorem check1944 : test 1944 Bundle0243.v0 (EdenMoment.prices 1944) pk1944.result = true := by decide +kernel
theorem ok1944 : Done EdenMoment.prices 1944 := ⟨Bundle0243.v0,pk1944,check1944⟩

private noncomputable def pk1945 : Packet EdenMoment.prices 1945 Bundle0243.v1 :=
  witness% EdenMoment.prices 1945 Zone243.valid1 Bundle0243.v1
private theorem check1945 : test 1945 Bundle0243.v1 (EdenMoment.prices 1945) pk1945.result = true := by decide +kernel
theorem ok1945 : Done EdenMoment.prices 1945 := ⟨Bundle0243.v1,pk1945,check1945⟩

private noncomputable def pk1946 : Packet EdenMoment.prices 1946 Bundle0243.v2 :=
  witness% EdenMoment.prices 1946 Zone243.valid2 Bundle0243.v2
private theorem check1946 : test 1946 Bundle0243.v2 (EdenMoment.prices 1946) pk1946.result = true := by decide +kernel
theorem ok1946 : Done EdenMoment.prices 1946 := ⟨Bundle0243.v2,pk1946,check1946⟩

private noncomputable def pk1947 : Packet EdenMoment.prices 1947 Bundle0243.v3 :=
  witness% EdenMoment.prices 1947 Zone243.valid3 Bundle0243.v3
private theorem check1947 : test 1947 Bundle0243.v3 (EdenMoment.prices 1947) pk1947.result = true := by decide +kernel
theorem ok1947 : Done EdenMoment.prices 1947 := ⟨Bundle0243.v3,pk1947,check1947⟩
theorem ready : Complete prices 1944 1948 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1944) (EdenMoment.single ok1945)) (EdenMoment.merge (EdenMoment.single ok1946) (EdenMoment.single ok1947)))
end TiltSeg0486
#print axioms TiltSeg0486.ready
