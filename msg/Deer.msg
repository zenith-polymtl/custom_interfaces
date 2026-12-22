# Un cerf du recensement de la Tâche 1, en lat/lon. Élément de DeerCluster.
# Champs choisis pour l'interface de la GCS (gcs_ui, src/panels/DeerPanel.tsx).
uint32 id             # numéro stable pendant le vol (deer_feed suit chaque cerf d'une seconde à l'autre)
string tag            # 2 caractères lus sur le cerf ; '' tant que personne ne l'a lu
uint32 detections     # nombre de détections projetées près de ce cerf depuis le décollage
float64 latitude
float64 longitude
string status         # 'pending', 'validated' ou 'rejected' (décision de l'opérateur, deer_review au sol)
