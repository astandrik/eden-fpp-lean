import ReadMirror
namespace EdenReads
set_option maxRecDepth 8192
set_option maxHeartbeats 6000000
theorem perm_0 : revCheck 14 5 20 = true := by decide +kernel
#print axioms EdenReads.perm_0
end EdenReads
