# État du gimbal D80, publié par gimbal_mavros (hexa_ws gimbal_driver) sur GIMBAL_STATE à chaque attitude
# reçue (20 Hz au plus ; 2 Hz par gimbal_target)
std_msgs/Header header   # stamp = heure de la mesure de l'attitude (gimbal_mavros) : à interpoler à l'heure d'une image
bool connected      # true quand le D80 répond
string mode         # gimbal_mavros : target (cap verrouillé), track_point (suit un point au sol), track_wait (suivi
                    # activé, pas encore de point), neutral, retract, no_attitude
float32 pitch       # deg, + = vers le haut
float32 yaw         # deg par rapport au drone, + = vers la gauche
float32 roll        # deg
float32 zoom        # facteur de zoom (2.5 = x2,5)
bool recording      # true pendant un enregistrement vidéo
bool link_lost      # true : plus de cible du sol depuis cmd_timeout ; le gimbal garde la dernière
