# Un morceau du rapport de la Tâche 1 (ReportStatus) que l'opérateur peut corriger seul : la valeur d'une des trois
# premières lignes, ou la phrase d'une anomalie.
string label        # l'étiquette de la ligne (« Total deer »), ou le nom de l'anomalie
string text         # ce qui est remis
string generated    # ce que donne le calcul maintenant ; à renvoyer dans EditReport.basis avec une correction
bool fixed          # corrigé par l'opérateur
bool stale          # corrigé, et le calcul a changé depuis : à vérifier
