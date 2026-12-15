import TiltDB
import TiltImport
import Zone0235
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltSeg0471

private noncomputable def pk1884 : Packet EdenMoment.prices 1884 Bundle0235.v4 :=
  witness% EdenMoment.prices 1884 Zone235.valid4 Bundle0235.v4
private theorem check1884 : test 1884 Bundle0235.v4 (EdenMoment.prices 1884) pk1884.result = true := by decide +kernel
theorem ok1884 : Done EdenMoment.prices 1884 := ⟨Bundle0235.v4,pk1884,check1884⟩

private noncomputable def pk1885 : Packet EdenMoment.prices 1885 Bundle0235.v5 :=
  witness% EdenMoment.prices 1885 Zone235.valid5 Bundle0235.v5
private theorem check1885 : test 1885 Bundle0235.v5 (EdenMoment.prices 1885) pk1885.result = true := by decide +kernel
theorem ok1885 : Done EdenMoment.prices 1885 := ⟨Bundle0235.v5,pk1885,check1885⟩

private noncomputable def pk1886 : Packet EdenMoment.prices 1886 Bundle0235.v6 :=
  witness% EdenMoment.prices 1886 Zone235.valid6 Bundle0235.v6
private theorem check1886 : test 1886 Bundle0235.v6 (EdenMoment.prices 1886) pk1886.result = true := by decide +kernel
theorem ok1886 : Done EdenMoment.prices 1886 := ⟨Bundle0235.v6,pk1886,check1886⟩

private noncomputable def pk1887 : Packet EdenMoment.prices 1887 Bundle0235.v7 :=
  witness% EdenMoment.prices 1887 Zone235.valid7 Bundle0235.v7
private theorem check1887 : test 1887 Bundle0235.v7 (EdenMoment.prices 1887) pk1887.result = true := by decide +kernel
theorem ok1887 : Done EdenMoment.prices 1887 := ⟨Bundle0235.v7,pk1887,check1887⟩
theorem ready : Complete prices 1884 1888 := (EdenMoment.merge (EdenMoment.merge (EdenMoment.single ok1884) (EdenMoment.single ok1885)) (EdenMoment.merge (EdenMoment.single ok1886) (EdenMoment.single ok1887)))
end TiltSeg0471
#print axioms TiltSeg0471.ready
