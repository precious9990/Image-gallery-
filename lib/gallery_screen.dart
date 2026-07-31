import 'dart:io';
import 'package:flutter/material.dart';
import 'models/gallery_photo.dart';
import 'data/nature_photos.dart';
import 'data/recycling_photos.dart';
import 'data/community_photos.dart';

const Color sand = Color(0xFFF4EEDD);
const Color olive = Color(0xFF3D4A2A);
const Color oliveLight = Color(0xFFE4E9D8);
const Color pageBg = Color(0xFFFBFAF6);

const List<String> _categories = ['Nature', 'Recycling', 'Community'];
const List<String> _filters = ['All', ..._categories];

// The grid is powered by three separate files (data/nature_photos.dart,
// recycling_photos.dart, community_photos.dart) merged together here.
// Add photos by editing those files individually — see the README.
final List<GalleryPhoto> _starterPhotos = [
  ...naturePhotos,
  ...recyclingPhotos,
  ...communityPhotos,
];

/// A photo added at runtime through the in-app picker. Kept separate from
/// GalleryPhoto since it holds a live File instead of an asset path.
class _PickedPhoto {
  final String id;
  final String tag;
  final File file;
  final String caption;
  const _PickedPhoto({
    required this.id,
    required this.tag,
    required this.file,
    required this.caption,
  });
}

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key});

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  String _active = 'All';
  final List<_PickedPhoto> _pickedPhotos = [];

  List<_GridEntry> get _visible {
    final fromAssets = _starterPhotos
        .where((p) => _active == 'All' || p.tag == _active)
        .map((p) => _GridEntry.fromAsset(p));
    final fromPicked = _pickedPhotos
        .where((p) => _active == 'All' || p.tag == _active)
        .map((p) => _GridEntry.fromFile(p));
    return [...fromPicked, ...fromAssets];
  }

  @override
  Widget build(BuildContext context) {
    final photos = _visible;
    return Scaffold(
      backgroundColor: pageBg,
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            _buildFilterPills(),
            Expanded(
              child: photos.isEmpty
                  ? const Center(
                      child: Text(
                        'No photos in this category yet.',
                        style: TextStyle(color: Color(0xFF8A897E), fontSize: 14),
                      ),
                    )
                  : _buildGrid(photos),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: () => Navigator.maybePop(context),
            icon: const Icon(Icons.arrow_back, color: Color(0xFF2A2A22)),
          ),
          const Expanded(
            child: Text(
              'Gallery',
              textAlign: TextAlign.center,
              style: TextStyle(fontWeight: FontWeight.w600, fontSize: 18, color: olive),
            ),
          ),
          const SizedBox(width: 48),
        ],
      ),
    );
  }

  Widget _buildFilterPills() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final filter = _filters[index];
          final isActive = filter == _active;
          return GestureDetector(
            onTap: () => setState(() => _active = filter),
            child: Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                color: isActive ? oliveLight : Colors.white,
                borderRadius: BorderRadius.circular(999),
                border: Border.all(
                  color: isActive ? olive : const Color(0xFFE3DFD3),
                ),
              ),
              child: Text(
                filter,
                style: TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: isActive ? olive : const Color(0xFF6B6A62),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildGrid(List<_GridEntry> photos) {
    return MasonryStaggeredGrid(
      crossAxisCount: 3,
      spacing: 8,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: photos.map((entry) {
        final child = entry.file != null
            ? Image.file(entry.file!, fit: BoxFit.cover)
            : Image.asset(entry.asset!, fit: BoxFit.cover);
        return GestureDetector(
          onTap: () => _showPhotoDetail(entry),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              mainAxisSize: MainAxisSize.min,
              children: [
                AspectRatio(
                  aspectRatio: entry.tall ? 4 / 5 : 1,
                  child: child,
                ),
                Container(
                  width: double.infinity,
                  decoration: const BoxDecoration(
                    color: sand,
                    borderRadius: BorderRadius.vertical(bottom: Radius.circular(10)),
                  ),
                  padding: const EdgeInsets.fromLTRB(10, 8, 10, 10),
                  child: Text(
                    entry.caption ?? entry.tag,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF4D4B46),
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      }).toList(),
    );
  }

  void _showPhotoDetail(_GridEntry entry) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
      ),
      isScrollControlled: true,
      builder: (context) {
        // Cap the sheet's height so it never tries to grow past the
        // visible screen (this is what was causing the 240px overflow).
        final maxSheetHeight = MediaQuery.of(context).size.height * 0.9;

        return ConstrainedBox(
          constraints: BoxConstraints(maxHeight: maxSheetHeight),
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Container(
                  width: 40,
                  height: 4,
                  margin: const EdgeInsets.only(bottom: 16),
                  decoration: BoxDecoration(
                    color: const Color(0xFFD6D6D2),
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                Align(
                  alignment: Alignment.centerRight,
                  child: FractionallySizedBox(
                    widthFactor: 0.75,
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: AspectRatio(
                        // Give the image a bounded height instead of letting it
                        // size itself freely inside the sheet.
                        aspectRatio: entry.tall ? 4 / 5 : 4 / 3,
                        child: entry.file != null
                            ? Image.file(entry.file!, fit: BoxFit.cover)
                            : Image.asset(entry.asset!, fit: BoxFit.cover),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  entry.caption ?? entry.tag,
                  style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600, color: Color(0xFF2A2A22)),
                ),
                const SizedBox(height: 10),
                Text(
                  'Category: ${entry.tag}',
                  style: const TextStyle(fontSize: 14, color: Color(0xFF6B6A62)),
                ),
                if (entry.description != null) ...[
                  const SizedBox(height: 10),
                  Text(
                    entry.description!,
                    style: const TextStyle(fontSize: 14, height: 1.4, color: Color(0xFF4D4B46)),
                  ),
                ],
                const SizedBox(height: 20),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _GridEntry {
  final String? asset;
  final File? file;
  final String? caption;
  final String? description;
  final String tag;
  final bool tall;

  _GridEntry.fromAsset(GalleryPhoto p)
      : asset = p.asset,
        file = null,
        caption = p.text,
        description = p.description,
        tag = p.tag,
        tall = p.tall;

  _GridEntry.fromFile(_PickedPhoto p)
      : asset = null,
        file = p.file,
        caption = p.caption,
        description = null,
        tag = p.tag,
        tall = false;
}

/// A minimal staggered-column grid (no external package required).
/// Distributes children into [crossAxisCount] columns in order, so items
/// stack top-to-bottom per column like a masonry layout.
class MasonryStaggeredGrid extends StatelessWidget {
  final int crossAxisCount;
  final double spacing;
  final EdgeInsets padding;
  final List<Widget> children;

  const MasonryStaggeredGrid({
    super.key,
    required this.crossAxisCount,
    required this.children,
    this.spacing = 8,
    this.padding = EdgeInsets.zero,
  });

  @override
  Widget build(BuildContext context) {
    final columns = List.generate(crossAxisCount, (_) => <Widget>[]);
    for (var i = 0; i < children.length; i++) {
      columns[i % crossAxisCount].add(
        Padding(
          padding: EdgeInsets.only(bottom: spacing),
          child: children[i],
        ),
      );
    }
    return SingleChildScrollView(
      padding: padding,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: List.generate(crossAxisCount, (col) {
          return Expanded(
            child: Padding(
              padding: EdgeInsets.only(
                left: col == 0 ? 0 : spacing / 2,
                right: col == crossAxisCount - 1 ? 0 : spacing / 2,
              ),
              child: Column(children: columns[col]),
            ),
          );
        }),
      ),
    );
  }
}