import TiltLeads00
import TiltLeads01
import TiltLeads02
import TiltLeads03
import TiltLeads04
import TiltLeads05
import TiltLeads06
import TiltLeads07
import TiltLeads08
import TiltLeads09
import TiltLeads10
import TiltLeads11
import TiltLeads12

theorem EdenMoment.allLed : EdenMoment.Led 0 206 := (EdenMoment.Led.merge (EdenMoment.Led.merge (EdenMoment.Led.merge TiltLeads00.ready (EdenMoment.Led.merge TiltLeads01.ready TiltLeads02.ready)) (EdenMoment.Led.merge TiltLeads03.ready (EdenMoment.Led.merge TiltLeads04.ready TiltLeads05.ready))) (EdenMoment.Led.merge (EdenMoment.Led.merge TiltLeads06.ready (EdenMoment.Led.merge TiltLeads07.ready TiltLeads08.ready)) (EdenMoment.Led.merge (EdenMoment.Led.merge TiltLeads09.ready TiltLeads10.ready) (EdenMoment.Led.merge TiltLeads11.ready TiltLeads12.ready))))
#print axioms EdenMoment.allLed
