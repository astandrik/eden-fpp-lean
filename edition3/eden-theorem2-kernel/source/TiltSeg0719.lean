import TiltDB
import TiltImport
import Zone0359
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0719

private noncomputable def pk2876 : Packet EdenMoment.prices 2876 Bundle0359.v4 :=
  witness% EdenMoment.prices 2876 Zone359.valid4 Bundle0359.v4
private theorem check2876 : test 2876 Bundle0359.v4 (EdenMoment.prices 2876) pk2876.result = true := by decide +kernel
theorem ok2876 : Done EdenMoment.prices 2876 := ⟨Bundle0359.v4,pk2876,check2876⟩

private noncomputable def pk2877 : Packet EdenMoment.prices 2877 Bundle0359.v5 :=
  witness% EdenMoment.prices 2877 Zone359.valid5 Bundle0359.v5
private theorem check2877 : test 2877 Bundle0359.v5 (EdenMoment.prices 2877) pk2877.result = true := by decide +kernel
theorem ok2877 : Done EdenMoment.prices 2877 := ⟨Bundle0359.v5,pk2877,check2877⟩

private noncomputable def pk2878 : Packet EdenMoment.prices 2878 Bundle0359.v6 :=
  witness% EdenMoment.prices 2878 Zone359.valid6 Bundle0359.v6
private theorem check2878 : test 2878 Bundle0359.v6 (EdenMoment.prices 2878) pk2878.result = true := by decide +kernel
theorem ok2878 : Done EdenMoment.prices 2878 := ⟨Bundle0359.v6,pk2878,check2878⟩

private noncomputable def pk2879 : Packet EdenMoment.prices 2879 Bundle0359.v7 :=
  witness% EdenMoment.prices 2879 Zone359.valid7 Bundle0359.v7
private theorem check2879 : test 2879 Bundle0359.v7 (EdenMoment.prices 2879) pk2879.result = true := by decide +kernel
theorem ok2879 : Done EdenMoment.prices 2879 := ⟨Bundle0359.v7,pk2879,check2879⟩
theorem ready : Complete prices 2876 2880 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok2876) (EdenMoment.single ok2877)) (EdenMoment.merge (EdenMoment.single ok2878) (EdenMoment.single ok2879)))
end TiltSeg0719
#print axioms TiltSeg0719.ready
