# Un passage obligé d'une référence (NavIntent), en général un WP des tours : la demi-droite qui part du WP
# vers l'extérieur du parcours, le long de la bissectrice. Elle est passée quand le drone la franchit dans le
# sens du parcours, sans distance maximale ; à l'intérieur du WP, même de 10 cm, elle est manquée
# (GuidanceStatus.gates_missed). Calcul : nav_stack/gates.py.

uint32 index       # numéro d'ordre du passage dans la référence, pour les logs
float64 s_apex     # abscisse où la référence franchit la porte, m
float64 x          # position du WP, m (local ENU, map)
float64 y
float64 out_x      # vers l'extérieur du parcours, vecteur unitaire
float64 out_y
float64 along_x    # sens du passage, vecteur unitaire perpendiculaire
float64 along_y
float32 margin_m   # distance de la référence au WP et au côté intérieur de sa ligne (au plus la marge visée), m
