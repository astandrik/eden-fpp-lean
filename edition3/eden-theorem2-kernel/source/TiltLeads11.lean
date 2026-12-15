import TiltSeed
open EdenMoment EdenWorld
open EdenMoment
set_option Elab.async false
set_option maxHeartbeats 120000000
set_option maxRecDepth 32768
set_option exponentiation.threshold 1400000
namespace TiltLeads11
private theorem p176 : leaders 65536 (page 176) = true := by decide +kernel
private theorem p177 : leaders 65536 (page 177) = true := by decide +kernel
private theorem p178 : leaders 65536 (page 178) = true := by decide +kernel
private theorem p179 : leaders 65536 (page 179) = true := by decide +kernel
private theorem p180 : leaders 65536 (page 180) = true := by decide +kernel
private theorem p181 : leaders 65536 (page 181) = true := by decide +kernel
private theorem p182 : leaders 65536 (page 182) = true := by decide +kernel
private theorem p183 : leaders 65536 (page 183) = true := by decide +kernel
private theorem p184 : leaders 65536 (page 184) = true := by decide +kernel
private theorem p185 : leaders 65536 (page 185) = true := by decide +kernel
private theorem p186 : leaders 65536 (page 186) = true := by decide +kernel
private theorem p187 : leaders 65536 (page 187) = true := by decide +kernel
private theorem p188 : leaders 65536 (page 188) = true := by decide +kernel
private theorem p189 : leaders 65536 (page 189) = true := by decide +kernel
private theorem p190 : leaders 65536 (page 190) = true := by decide +kernel
private theorem p191 : leaders 65536 (page 191) = true := by decide +kernel
theorem ready : Led 176 192 := (Led.merge (Led.merge (Led.merge (Led.merge (Led.single p176) (Led.single p177)) (Led.merge (Led.single p178) (Led.single p179))) (Led.merge (Led.merge (Led.single p180) (Led.single p181)) (Led.merge (Led.single p182) (Led.single p183)))) (Led.merge (Led.merge (Led.merge (Led.single p184) (Led.single p185)) (Led.merge (Led.single p186) (Led.single p187))) (Led.merge (Led.merge (Led.single p188) (Led.single p189)) (Led.merge (Led.single p190) (Led.single p191)))))
end TiltLeads11
#print axioms TiltLeads11.ready
