# État de « va là » (topics.GOTO_STATUS), publié par goto_nav à 1 Hz et à chaque changement.

uint8 NONE = 0        # rien de récent
uint8 ACCEPTED = 1    # demande acceptée, le drone y va
uint8 REFUSED = 2     # demande refusée : raison dans note. Un trajet déjà en cours continue (active reste vrai)
uint8 DONE = 3        # arrivé, main rendue au pilote
uint8 CANCELLED = 4   # interrompu : raison dans note

std_msgs/Header header
bool active               # un trajet est en cours ; les champs qui suivent la note le décrivent
uint8 result              # constante ci-dessus, dernier événement ; NONE après 10 s
string note               # texte court pour l'opérateur ; vide après 10 s
builtin_interfaces/Time request_stamp   # date de la dernière demande traitée : l'UI sait ainsi si la sienne a eu une réponse

float64 start_latitude    # degrés, où était le drone quand le trajet a été accepté
float64 start_longitude
float64 target_latitude   # degrés, le point visé
float64 target_longitude
float64 arrival_latitude  # degrés, où le drone s'arrête (le point visé, ou standoff_m avant)
float64 arrival_longitude
float32 distance_m        # distance horizontale qui reste jusqu'à l'arrivée, m
