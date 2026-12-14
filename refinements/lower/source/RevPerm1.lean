import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_1 : revCheck 9 6 20 = true := by decide +kernel
#print axioms EdenReads.perm_1
end EdenReads
