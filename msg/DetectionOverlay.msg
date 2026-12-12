# Les détections d'une image du D-80, légères, pour les dessiner sur la vidéo au sol (écran vidéo de gcs_ui).
# Publié par deer_detector (vision_ws) sur VISION_OVERLAY, à overlay_rate_hz au plus ; traverse la radio.
std_msgs/Header header   # stamp = capture estimée de l'image, comme VISION_DETECTIONS
uint32 image_width       # taille de l'image analysée (px) : le rapport largeur/hauteur pour placer les boîtes
uint32 image_height
float32[] boxes          # 4 valeurs par détection, normalisées de 0 à 1 : centre x, centre y, largeur, hauteur
float32[] scores         # un score par détection, dans le même ordre
bool paused              # true : détections suspendues (zoom au-dessus de max_zoom, ou zoom en cours depuis moins de zoom_settle_s), boxes vide
