# « Va là » : demande d'envoyer le drone au point du sol visé par le centre de l'image (topics.GOTO_REQUEST),
# un message par appui, jamais latched. Le drone part tout de suite si goto_nav accepte.

std_msgs/Header header   # stamp : heure du DRONE à l'appui. L'UI recopie le stamp du dernier GimbalState reçu : les
                         # horloges du sol et du drone n'ont pas à être synchronisées. Sans date ou trop vieille : refusée.
string label             # d'où vient la demande (ui, manette)
bool cancel              # vrai : arrêter le trajet en cours (lu par goto_nav ; gimbal_ping l'ignore). Sans date, vaut aussi
