import 'dart:io';
import '../core/app_theme.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../core/native_bridge.dart';
import '../core/permission_service.dart';

class GalleryScreen extends StatefulWidget {
  const GalleryScreen({Key? key}) : super(key: key);

  @override
  State<GalleryScreen> createState() => _GalleryScreenState();
}

enum SortOption { date, size, name }

class _GalleryScreenState extends State<GalleryScreen> {
  // Direct path to Movies directory (Standard Android path)
  final Directory _videoDir = Directory('/storage/emulated/0/Movies/');
  List<FileSystemEntity> _videos = [];
  List<FileSystemEntity> _filteredVideos = [];
  bool _isLoading = true;

  // Search & Sort State
  final TextEditingController _searchController = TextEditingController();
  SortOption _currentSort = SortOption.date;

  // Design Colors
  static const Color kPrimaryColor = AppColors.primary;
  // static const Color kBackgroundDark = Color(0xFF102216); // Unused
  static const Color kSurfaceDark = AppColors.surfaceDark;
  static const Color kTextWhite = Colors.white;

  @override
  void initState() {
    super.initState();
    _loadVideos();
    _searchController.addListener(_onSearchChanged);
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _onSearchChanged() {
    _filterVideos(_searchController.text);
  }

  Future<void> _loadVideos() async {
    setState(() => _isLoading = true);

    // Ensure permissions are granted before listing
    await PermissionService.requestRecordingPermissions();

    try {
      if (await _videoDir.exists()) {
        final List<FileSystemEntity> files = _videoDir
            .listSync()
            .where((file) => file.path.endsWith('.mp4'))
            .toList();

        _videos = files;
        _sortVideos();
        _filterVideos(_searchController.text);

        setState(() => _isLoading = false);
      } else {
        setState(() {
          _videos = [];
          _filteredVideos = [];
          _isLoading = false;
        });
      }
    } catch (e) {
      debugPrint("Error loading videos: $e");
      setState(() => _isLoading = false);
    }
  }

  void _sortVideos() {
    switch (_currentSort) {
      case SortOption.date:
        _videos.sort(
            (a, b) => b.statSync().modified.compareTo(a.statSync().modified));
        break;
      case SortOption.size:
        _videos.sort((a, b) => b.statSync().size.compareTo(a.statSync().size));
        break;
      case SortOption.name:
        _videos.sort(
            (a, b) => a.path.split('/').last.compareTo(b.path.split('/').last));
        break;
    }
  }

  void _filterVideos(String query) {
    if (query.isEmpty) {
      setState(() => _filteredVideos = List.from(_videos));
    } else {
      setState(() {
        _filteredVideos = _videos.where((file) {
          final name = file.path.split('/').last.toLowerCase();
          return name.contains(query.toLowerCase());
        }).toList();
      });
    }
  }

  void _setSort(SortOption option) {
    setState(() {
      _currentSort = option;
      _sortVideos();
      _filterVideos(_searchController.text);
    });
  }

  Future<void> _deleteVideo(File file) async {
    try {
      if (await file.exists()) {
        await file.delete();
        await _loadVideos(); // Refresh list
        if (Get.isBottomSheetOpen ?? false) Get.back();
      }
    } catch (e) {
      Get.snackbar("Error", "Failed to delete file",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  Future<void> _renameVideo(File file, String newName) async {
    final success = await NativeBridge.renameVideo(file.absolute.path, newName);
    if (success) {
      Get.snackbar("Success", "Video renamed",
          backgroundColor: kPrimaryColor,
          colorText: Colors.black,
          duration: const Duration(seconds: 1));
      await _loadVideos(); // Refresh list
    } else {
      Get.snackbar(
          "Error", "Failed to rename. Try a shorter name/check permissions.",
          backgroundColor: Colors.red, colorText: Colors.white);
    }
  }

  // ... Bottom Sheet and Dialog Code (reused from previous step) ...
  void _showManagementBottomSheet(File file) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: kSurfaceDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(32)),
          border: Border(top: BorderSide(color: Colors.white10)),
          boxShadow: [
            BoxShadow(
                color: Colors.black54, blurRadius: 30, offset: Offset(0, -8))
          ],
        ),
        padding: const EdgeInsets.fromLTRB(24, 12, 24, 32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
                height: 6,
                width: 48,
                decoration: BoxDecoration(
                    color: Colors.white24,
                    borderRadius: BorderRadius.circular(3))),
            const SizedBox(height: 24),
            Row(
              children: [
                Container(
                  height: 48,
                  width: 48,
                  decoration: BoxDecoration(
                      color: Colors.grey[800],
                      borderRadius: BorderRadius.circular(8)),
                  child: const Icon(Icons.videocam, color: Colors.white54),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(file.path.split('/').last,
                          style: const TextStyle(
                              color: kTextWhite,
                              fontSize: 16,
                              fontWeight: FontWeight.bold),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis),
                      const SizedBox(height: 4),
                      Text(
                          "${_formatDate(file.lastModifiedSync())} • ${_formatFileSize(file.lengthSync())}",
                          style:
                              TextStyle(color: Colors.grey[400], fontSize: 12)),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            const Divider(color: Colors.white10),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildActionButton(Icons.ios_share, "Share", Colors.blue, () {
                  Get.back();
                  NativeBridge.shareVideo(file.absolute.path);
                }),
                _buildActionButton(Icons.content_cut, "Trim", Colors.orange,
                    () {
                  Get.back();
                  Get.snackbar(
                      "Coming Soon", "Trim feature not implemented yet",
                      colorText: Colors.white);
                }),
                _buildActionButton(Icons.edit, "Rename", Colors.grey, () {
                  Get.back();
                  _showRenameDialog(file);
                }),
                _buildActionButton(Icons.delete, "Delete", Colors.red, () {
                  _deleteVideo(file);
                }),
              ],
            )
          ],
        ),
      ),
    );
  }

  Widget _buildActionButton(
      IconData icon, String label, MaterialColor color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                  color: color.withOpacity(0.2), shape: BoxShape.circle),
              child: Icon(icon, color: color[400], size: 24)),
          const SizedBox(height: 8),
          Text(label,
              style: const TextStyle(
                  color: Colors.white70,
                  fontSize: 12,
                  fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  void _showRenameDialog(File file) {
    final TextEditingController _nameController = TextEditingController(
        text: file.path.split('/').last.replaceAll('.mp4', ''));
    Get.dialog(
      Dialog(
        backgroundColor: kSurfaceDark,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Text("Rename Video",
                  style: TextStyle(
                      color: Colors.white,
                      fontSize: 18,
                      fontWeight: FontWeight.bold)),
              const SizedBox(height: 16),
              TextField(
                controller: _nameController,
                style: const TextStyle(color: Colors.white),
                decoration: const InputDecoration(
                    filled: true,
                    fillColor: Colors.black26,
                    hintText: "Enter new name",
                    hintStyle: TextStyle(color: Colors.white30),
                    border: OutlineInputBorder(
                        borderRadius: BorderRadius.all(Radius.circular(12)),
                        borderSide: BorderSide.none)),
              ),
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                      onPressed: () => Get.back(),
                      child: const Text("Cancel",
                          style: TextStyle(color: Colors.white54))),
                  const SizedBox(width: 8),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor: kPrimaryColor,
                        foregroundColor: Colors.black,
                        shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12))),
                    onPressed: () {
                      final newName = _nameController.text.trim();
                      if (newName.isNotEmpty) {
                        _renameVideo(file, newName);
                        Get.back();
                      }
                    },
                    child: const Text("Save"),
                  ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundDark, // Use AppColors
      body: SafeArea(
        child: Column(
          children: [
            // Header with Search
            Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          "Recordings",
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      IconButton(
                        onPressed: _loadVideos,
                        icon: const Icon(Icons.refresh, color: Colors.white70),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Container(
                    decoration: BoxDecoration(
                      color: AppColors.cardSurface,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(color: AppColors.surfaceDark),
                    ),
                    child: TextField(
                      controller: _searchController,
                      style: const TextStyle(color: Colors.white),
                      decoration: InputDecoration(
                        hintText: "Search recordings...",
                        hintStyle: TextStyle(color: Colors.grey[600]),
                        prefixIcon: Icon(Icons.search, color: Colors.grey[600]),
                        border: InputBorder.none,
                        contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16, vertical: 14),
                        suffixIcon: _searchController.text.isNotEmpty
                            ? IconButton(
                                icon: const Icon(Icons.clear,
                                    color: Colors.white70),
                                onPressed: () {
                                  _searchController.clear();
                                  FocusScope.of(context).unfocus();
                                },
                              )
                            : null,
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // Video List
            Expanded(
              child: _isLoading
                  ? const Center(
                      child:
                          CircularProgressIndicator(color: AppColors.primary))
                  : _filteredVideos.isEmpty
                      ? _buildEmptyState()
                      : ListView.separated(
                          padding: const EdgeInsets.fromLTRB(
                              24, 0, 24, 100), // Bottom padding for FAB/Nav
                          itemCount: _filteredVideos.length,
                          separatorBuilder: (context, index) =>
                              const SizedBox(height: 12),
                          itemBuilder: (context, index) {
                            return _buildVideoListTile(
                                _filteredVideos[index] as File, index);
                          },
                        ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.videocam_off_outlined, size: 64, color: Colors.grey[800]),
          const SizedBox(height: 16),
          Text(
            "No recordings found",
            style: TextStyle(color: Colors.grey[600], fontSize: 16),
          ),
        ],
      ),
    );
  }

  Widget _buildVideoListTile(File file, int index) {
    // Generate gradient colors based on index to verify logic
    final List<List<Color>> gradients = [
      [Colors.orange, Colors.pink, Colors.purple],
      [Colors.blue, Colors.cyan, Colors.teal],
      [Colors.purple, Colors.pink, Colors.red],
      [Colors.green, Colors.teal, Colors.greenAccent],
    ];
    final currentGradient = gradients[index % gradients.length];

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.cardSurface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          // Leading Gradient Icon
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: currentGradient,
              ),
            ),
            child: const Center(
              child:
                  Icon(Icons.play_arrow_rounded, color: Colors.white, size: 28),
            ),
          ),
          const SizedBox(width: 16),

          // Content
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  file.path.split('/').last,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.w600,
                    fontSize: 16,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                const SizedBox(height: 4),
                Wrap(
                  crossAxisAlignment: WrapCrossAlignment.center,
                  spacing: 8,
                  runSpacing: 4,
                  children: [
                    _buildMetaDataText("00:00"),
                    const Text("•",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _buildMetaDataText(_formatFileSize(file.lengthSync())),
                    const Text("•",
                        style: TextStyle(color: Colors.grey, fontSize: 12)),
                    _buildMetaDataText(_formatDate(file.lastModifiedSync())),
                  ],
                ),
              ],
            ),
          ),

          // Actions
          Row(
            children: [
              IconButton(
                icon: const Icon(Icons.share_outlined,
                    color: Colors.grey, size: 20),
                onPressed: () => NativeBridge.shareVideo(file.absolute.path),
                tooltip: "Share",
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
              IconButton(
                icon: const Icon(Icons.more_vert, color: Colors.grey, size: 20),
                onPressed: () => _showManagementBottomSheet(file),
                tooltip: "More",
                constraints: const BoxConstraints(),
                padding: const EdgeInsets.all(8),
              ),
            ],
          )
        ],
      ),
    );
  }

  Widget _buildMetaDataText(String text) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey[400],
        fontSize: 12,
      ),
    );
  }

  String _formatDate(DateTime date) {
    return "${date.day}/${date.month}/${date.year}";
  }

  String _formatFileSize(int bytes) {
    if (bytes < 1024) return "$bytes B";
    if (bytes < 1048576) return "${(bytes / 1024).toStringAsFixed(1)} KB";
    return "${(bytes / 1048576).toStringAsFixed(1)} MB";
  }
}
