import 'dart:async';

import 'package:cross_file/cross_file.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:publisher/features/gallery/exports.dart';
import 'package:publisher/utils/exports.dart';

part 'gallery_viewmodel.freezed.dart';

class GalleryViewModel extends ViewModel {
  GalleryViewModel({required GalleryRepository galleryRepository})
    : _galleryRepository = galleryRepository {
    init();
  }

  final GalleryRepository _galleryRepository;

  final ValueNotifier<GalleryItemsState> galleryItemsState = ValueNotifier(GalleryItemsState());
  final ValueNotifier<PickedImagesState> pickedImagesState = ValueNotifier(PickedImagesState());

  @override
  Future<void> init() async {
    await getGalleryItemCount();
    getGalleryItems();
  }

  Future<void> getGalleryItemCount() async {
    galleryItemsState.value = galleryItemsState.value.copyWith(isLoading: true);

    final result = await _galleryRepository.getGalleryItemCount();
    if (result.isSuccess) {
      galleryItemsState.value = galleryItemsState.value.copyWith(
        lastItemIndex: result.data!,
        isLoading: false,
      );
    } else {
      galleryItemsState.value = galleryItemsState.value.copyWith(
        isLoading: false,
        isError: true,
        errorMessage: result.error!.message,
      );
    }
  }

  Future<void> getGalleryItems() async {
    if (galleryItemsState.value.lastItemIndex == 0) {
      return;
    }

    galleryItemsState.value = galleryItemsState.value.copyWith(isLoading: true);

    final result = await _galleryRepository.getGalleryItems(
      galleryItemsState.value.lastItemIndex - 1,
    );
    if (result.isSuccess) {
      galleryItemsState.value = galleryItemsState.value.copyWith(
        items: [...galleryItemsState.value.items, ...result.data!],
        lastItemIndex: result.data!.last.photoIndex,
        isLoading: false,
        isError: false,
      );
    } else {
      galleryItemsState.value = galleryItemsState.value.copyWith(
        isLoading: false,
        isError: true,
        errorMessage: result.error!.message,
      );
    }
  }

  void pickNewImages() async {
    final result = await FilePicker.platform.pickFiles(type: FileType.image, allowMultiple: true);
    if (result == null) return;
    pickedImagesState.value = pickedImagesState.value.copyWith(
      images: [...pickedImagesState.value.images, ...result.xFiles],
    );
  }

  void removePickedImage(XFile image) {
    pickedImagesState.value.images.remove(image);
    pickedImagesState.notifyListeners();
  }

  Future<void> uploadImages() async {
    if (pickedImagesState.value.images.isEmpty) return;

    pickedImagesState.value = pickedImagesState.value.copyWith(isUploading: true, isError: false);

    final erroredImages = <XFile>[];
    for (var file in pickedImagesState.value.images) {
      final result = await _galleryRepository.uploadImage(file.path);
      if (result.isFailure) {
        erroredImages.add(file);
      } else {
        galleryItemsState.value = galleryItemsState.value.copyWith(
          items: [result.data!, ...galleryItemsState.value.items],
        );
      }
    }

    if (erroredImages.isEmpty) {
      pickedImagesState.value = pickedImagesState.value.copyWith(
        images: [],
        isUploading: false,
        isError: false,
      );
    } else {
      pickedImagesState.value = pickedImagesState.value.copyWith(
        images: erroredImages,
        isUploading: false,
        isError: true,
        errorMessage: 'Some images failed to upload',
      );
    }
  }
}

@freezed
abstract class GalleryItemsState with _$GalleryItemsState {
  const factory GalleryItemsState({
    @Default([]) List<GalleryItem> items,
    @Default(-1) int lastItemIndex,
    @Default(true) bool isLoading,
    @Default(false) bool isError,
    @Default('') String errorMessage,
  }) = _GalleryItemsState;
}

@freezed
abstract class PickedImagesState with _$PickedImagesState {
  const factory PickedImagesState({
    @Default([]) List<XFile> images,
    @Default(false) bool isError,
    @Default(false) bool isUploading,
    @Default('') String errorMessage,
  }) = _PickedImagesState;
}
