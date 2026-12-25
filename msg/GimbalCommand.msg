# Ordre pour le gimbal, lu par gimbal_mavros. Publié par gimbal_rc_interface (manette) sur GIMBAL_CMD,
# et par l'écran vidéo de l'UI sur GIMBAL_GCS_CMD ; la manette est prioritaire.
std_msgs/Header header

uint8 ACTION_NONE=0
uint8 ACTION_CENTER=1
uint8 ACTION_PHOTO=2
uint8 ACTION_RECORD_START=3
uint8 ACTION_RECORD_STOP=4

float32 yaw_rate     # deg/s, + = vers la gauche (convention ROS)
float32 pitch_rate   # deg/s, + = vers le haut
float32 zoom_rate    # -1 (arrière) à +1 (avant)
uint8 action         # une des constantes ACTION_*
bool track           # interrupteur de suivi : true = garder le même point au sol quand les manches de visée sont
                     # au neutre. C'est sa position, pas un front. Lu sur GIMBAL_CMD seulement (manette).
