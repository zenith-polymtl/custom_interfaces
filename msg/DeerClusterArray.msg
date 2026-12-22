# Les cerfs recensés pendant le vol, regroupés en grappes à 10 m.
# Sur DEER_CLUSTERS (deer_feed, drone, latched, 1 Hz) puis GCS_CLUSTERS (deer_review, sol, avec les
# décisions de l'opérateur). Calculé depuis DEER_CENTROIDS de deer_survey (vision_ws).
std_msgs/Header header
string session       # identifiant du démarrage de deer_feed : les numéros des cerfs ne valent que dans une session
DeerCluster[] clusters
string report         # la phrase de deer_survey (DEER_REPORT) : « 10 deer total in clusters of 4, 3, 2 and 1. »
bool final            # true : figé en fin de vol (DEER_CENTROIDS_FINAL)
