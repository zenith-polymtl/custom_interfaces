# Où sont les manches du pilote (topics.PILOT_STICKS), publié par pilot_nav à chaque trame RC valide, dans tous
# les modes. Même calibration que la vitesse du pilote. Muet quand /mavros/rc/in l'est ou que
# les gaz sont sous throttle_failsafe_pwm. Radio du pilote perdue en vol : ArduPilot répète les dernières voies, donc ces
# messages continuent ; c'est son failsafe radio qui agit (sortie de GUIDED).

std_msgs/Header header
float32 deflection   # manche le plus loin de son centre, de 0 (centre) à 1 (bout), avant la zone morte
string stick         # son nom : roulis, tangage, gaz ou lacet
bool centered        # les quatre manches dans la zone morte de pilot_nav
