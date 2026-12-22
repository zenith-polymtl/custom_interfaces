# Le rapport de la Tâche 1 (<team>_task1_survey.txt, CONOPS §5.2.3 point 9), tenu par report_builder au sol,
# pour l'UI : GCS_REPORT_STATUS, latched, à chaque changement. Généré depuis les cerfs revus (GCS_CLUSTERS)
# et les anomalies ; l'opérateur peut modifier le texte avant de le remettre (drive_uploader).

uint8 STATE_DRAFT = 0          # rien de remis
uint8 STATE_UPLOADING = 1      # remise demandée, drive_uploader répond
uint8 STATE_UPLOADED = 2       # submitted_text est sur le Drive
uint8 STATE_FAILED = 3         # la dernière remise a échoué (message) ; une remise précédente reste valable

std_msgs/Header header
string text                    # le fichier tel qu'il serait remis maintenant
string generated               # le texte généré depuis les cerfs et les anomalies ; text en diffère si edited
bool edited                    # text modifié à la main par l'opérateur (il ne suit plus les cerfs)
bool count_pending             # faux : seuls les cerfs confirmés comptent ; vrai : aussi les non revus
uint32 total                   # ce que dit generated
uint32[] clusters              # tailles des grappes (chaîne à 10 m), décroissantes
string[] tags
uint32 confirmed               # cerfs de GCS_CLUSTERS par statut
uint32 pending
uint32 rejected
string[] anomaly_kinds         # une entrée par anomalie, dans l'ordre : la clé d'EditReport.kind
string[] anomaly_sentences     # la phrase en anglais
uint32[] anomaly_deer          # numéro actuel du cerf porteur, 0 : aucun ou plus vu
string[] errors                # validation de drive_uploader (validate_task1) sur text : bloquent la remise
string[] warnings              # idem : la remise demande une confirmation
uint8 state                    # STATE_*
string message                 # une phrase pour l'opérateur (dernière réponse de drive_uploader)
string remote_name             # nom sur le Drive
string submitted_text          # le texte remis en dernier, '' : rien de remis
string submitted_time          # heure de cette remise (horloge du Drive, RFC 3339)
float32 submitted_window_s     # temps restant dans la fenêtre à cette remise (MISSION_STATUS) ; NaN : inconnu
