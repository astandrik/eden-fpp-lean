import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads09
private theorem p144 : leaders 65536 (page 144) = true := by decide +kernel
private theorem p145 : leaders 65536 (page 145) = true := by decide +kernel
private theorem p146 : leaders 65536 (page 146) = true := by decide +kernel
private theorem p147 : leaders 65536 (page 147) = true := by decide +kernel
private theorem p148 : leaders 65536 (page 148) = true := by decide +kernel
private theorem p149 : leaders 65536 (page 149) = true := by decide +kernel
private theorem p150 : leaders 65536 (page 150) = true := by decide +kernel
private theorem p151 : leaders 65536 (page 151) = true := by decide +kernel
private theorem p152 : leaders 65536 (page 152) = true := by decide +kernel
private theorem p153 : leaders 65536 (page 153) = true := by decide +kernel
private theorem p154 : leaders 65536 (page 154) = true := by decide +kernel
private theorem p155 : leaders 65536 (page 155) = true := by decide +kernel
private theorem p156 : leaders 65536 (page 156) = true := by decide +kernel
private theorem p157 : leaders 65536 (page 157) = true := by decide +kernel
private theorem p158 : leaders 65536 (page 158) = true := by decide +kernel
private theorem p159 : leaders 65536 (page 159) = true := by decide +kernel
theorem ready : Led 144 160 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p144) (Led.single p145)) (Led.merge (Led.single p146) (Led.single p147))) (Led.merge (Led.merge (Led.single p148) (Led.single p149)) (Led.merge (Led.single p150) (Led.single p151)))) (Led.merge (Led.merge (Led.merge (Led.single p152) (Led.single p153)) (Led.merge (Led.single p154) (Led.single p155))) (Led.merge (Led.merge (Led.single p156) (Led.single p157)) (Led.merge (Led.single p158) (Led.single p159)))))
end TiltLeads09
#print axioms TiltLeads09.ready
