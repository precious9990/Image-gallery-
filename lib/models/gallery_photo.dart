/// A single gallery photo.
class GalleryPhoto {
  final String id;
  final String tag; // "Nature", "Recycling", or "Community"
  final String asset;
  final String? text;
  final String? description;
  final bool tall; // true renders taller in the grid, for visual variety

  const GalleryPhoto({
    required this.id,
    required this.tag,
    required this.asset,
    this.text,
    this.description,
    this.tall = false,
  });
}
