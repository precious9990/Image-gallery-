import '../models/gallery_photo.dart';

/// Recycling photos for the Gallery screen.
/// Add your own images to assets/photos/recycling/ and list them here.
final List<GalleryPhoto> recyclingPhotos = [
  const GalleryPhoto(
    id: 'recycling-1',
    tag: 'Recycling',
    text: 'Plastic',
    description: 'Plastic doesn\'t disappear—It stays for generations. Plastic waste doesn\'t decompose the way organic materials do. Instead, it lingers in landfills and oceans for hundreds of years, harming wildlife and polluting our environment. By reducing, reusing, and recycling plastic, we can help create a cleaner and healthier planet for everyone.',
    asset: 'assets/photos/recycling/load.jpg',
  ),
  const GalleryPhoto(
    id: 'recycling-2',
    tag: 'Recycling',
    text: 'Paper Recycling',
    description: 'Paper Recycling: Your guide to a zero-waste lifestyle. Discover the right way to recycle paper and make a positive impact on the environment. Learn simple, practical recycling tips that help reduce waste, conserve natural resources, and support a cleaner, greener future. Every sheet of paper recycled brings us one step closer to a sustainable world.',
    asset: 'assets/photos/recycling/paper recycling.jpeg',
    tall: true,
  ),
  const GalleryPhoto(
    id: 'recycling-3',
    tag: 'Recycling',
    text: 'Recycle',
    description: 'Recycle today, protect tomorrow. Recycling is one of the simplest ways to care for our planet. By properly disposing of plastic bottles, cans, paper, and other recyclable materials, we reduce pollution, conserve natural resources, and keep our communities clean. Every item you recycle helps create a healthier environment for future generations.',
    asset: 'assets/photos/recycling/recyling.jpeg',
  ),

    const GalleryPhoto(
    id: 'recycling-3',
    tag: 'Recycling',
    text: 'Sell Your Household Scrap',
    description: 'Sell your unwanted household scrap and turn it into cash. We purchase a wide range of recyclable materials, including newspapers, books, paper, cardboard, iron, steel, and other metals. Enjoy a quick, reliable, and eco-friendly scrap collection service while helping to protect the environment.',
    asset: 'assets/photos/recycling/scrap.jpeg',
  ),
];