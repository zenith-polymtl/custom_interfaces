# Point au sol visé par le centre de l'image du D80, au moment d'une demande de ping.
# Calculé sur le drone par gimbal_ping (hexa_ws gimbal_driver) et publié sur GIMBAL_PING, une fois par
# demande reçue sur GIMBAL_PING_REQUEST : marqueur sur la carte de la GCS, réponse au clavier.
# Projection : rayon de l'axe optique depuis la caméra, coupé avec un sol plat (voir ground_model).
std_msgs/Header header

uint32 id                 # numéro du ping depuis le lancement de gimbal_ping (1, 2, 3...)
string label              # texte de la demande (vide au clavier)
bool valid                # false : pas de point, la raison est dans note
string note               # raison d'un ping invalide ; vide sinon

float64 latitude          # degrés, point visé (valid seulement)
float64 longitude         # degrés
float32 ground_range_m    # distance horizontale du drone au point, m
float32 bearing_deg       # cap absolu de l'axe optique, degrés vrais (0 = nord, 90 = est)
float32 pitch_deg         # tangage de l'axe optique par rapport à l'horizon, degrés (-90 = nadir)
float32 height_m          # hauteur de la caméra au-dessus du sol plat utilisé, m
string ground_model       # 'rangefinder' (télémètre sous le drone) ou 'takeoff' (altitude du décollage, moins juste)

float64 drone_latitude    # degrés, position du drone au moment du calcul
float64 drone_longitude   # degrés
