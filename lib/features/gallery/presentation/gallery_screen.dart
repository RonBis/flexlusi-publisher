import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:publisher/features/common/exports.dart';

import 'gallery_viewmodel.dart';

const _navBarHeight = 62.0 + 20;

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({super.key, required this.viewModel});

  final GalleryViewModel viewModel;

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

class _GalleryScreenState extends State<GalleryScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      // Set the FAB for this screen
      _setDefaultFab();

      widget.viewModel.galleryItemsState.addListener(() {
        if (widget.viewModel.galleryItemsState.value.isError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(widget.viewModel.galleryItemsState.value.errorMessage)),
          );
        }
      });

      widget.viewModel.pickedImagesState.addListener(() {
        if (widget.viewModel.pickedImagesState.value.isError) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text(widget.viewModel.pickedImagesState.value.errorMessage)),
          );
        }

        if (widget.viewModel.pickedImagesState.value.isUploading) {
          context.read<BottomNavigationFabProvider>().setFab(
            const BottomNavigationFab(
              onPressed: null,
              child: SizedBox(
                height: 15,
                width: 15,
                child: CircularProgressIndicator(strokeWidth: 3),
              ),
            ),
          );
        } else {
          _setDefaultFab();
        }
      });
    });
  }

  @override
  void dispose() {
    context.read<BottomNavigationFabProvider>().clearFab();
    super.dispose();
  }

  void _setDefaultFab() {
    context.read<BottomNavigationFabProvider>().setFab(
      BottomNavigationFab(
        onPressed: () => widget.viewModel.pickNewImages(),
        child: const Icon(Icons.add),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        surfaceTintColor: Colors.transparent,
        title: Container(
          padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 18),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(48),
          ),
          child: Text('Gallery'),
        ),
        flexibleSpace: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [Colors.black, Colors.transparent],
            ),
          ),
        ),
      ),
      body: Stack(
        children: [
          Positioned.fill(
            child: Column(children: [GalleryGrid(viewModel: widget.viewModel)]),
          ),

          // Picked images container
          ValueListenableBuilder(
            valueListenable: widget.viewModel.pickedImagesState,
            builder: (context, value, child) => Positioned(
              bottom: _navBarHeight,
              left: 0,
              right: 0,
              child: PickedImagesWidget(viewModel: widget.viewModel),
            ),
          ),
        ],
      ),
    );
  }
}

class GalleryGrid extends StatefulWidget {
  const GalleryGrid({super.key, required this.viewModel});

  final GalleryViewModel viewModel;

  @override
  State<GalleryGrid> createState() => _GalleryGridState();
}

class _GalleryGridState extends State<GalleryGrid> {
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();

    _scrollController.addListener(() {
      final position = _scrollController.position;
      final threshold = position.maxScrollExtent;

      if (position.pixels >= threshold && !widget.viewModel.galleryItemsState.value.isLoading) {
        widget.viewModel.getGalleryItems();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder(
      valueListenable: widget.viewModel.galleryItemsState,
      builder: (context, value, child) => Expanded(
        child: GridView.builder(
          controller: _scrollController,
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
          ),
          cacheExtent: MediaQuery.of(context).size.height * 10,
          itemCount: value.items.length + 3,
          itemBuilder: (context, index) {
            if (index >= value.items.length) {
              return SizedBox(
                height: MediaQuery.of(context).size.width / 3,
                width: MediaQuery.of(context).size.width / 3,
              );
            } else {
              final item = value.items[index];
              return CachedNetworkImage(imageUrl: item.galleryItem.url, fit: BoxFit.cover);
            }
          },
        ),
      ),
    );
  }
}

class PickedImagesWidget extends StatelessWidget {
  const PickedImagesWidget({super.key, required this.viewModel});

  final GalleryViewModel viewModel;

  @override
  Widget build(BuildContext context) {
    if (viewModel.pickedImagesState.value.images.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(bottom: 10, left: 20, right: 20),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(48),
        ),
        padding: const EdgeInsets.all(10),
        child: Row(
          spacing: 15,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  spacing: 6,
                  children: [
                    for (var image in viewModel.pickedImagesState.value.images)
                      Stack(
                        children: [
                          Container(
                            height: 48,
                            width: 48,
                            clipBehavior: Clip.antiAlias,
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
                            child: Image.file(File(image.path), fit: BoxFit.cover),
                          ),
                          Positioned(
                            top: -10,
                            right: -10,
                            child: IconButton(
                              onPressed: () => viewModel.removePickedImage(image),
                              icon: Icon(Icons.close),
                              iconSize: 15,
                            ),
                          ),
                        ],
                      ),
                  ],
                ),
              ),
            ),

            if (viewModel.pickedImagesState.value.isUploading)
              TextButton(onPressed: null, child: Text('Uploading...'))
            else
              TextButton(onPressed: () => viewModel.uploadImages(), child: Text('Upload')),
          ],
        ),
      ),
    );
  }
}
