// dashboard_layout.dart

import 'dart:convert';
import 'package:flutter/material.dart';
// Note: Adjust these imports to match your project's actual paths
// import 'ticket_view_card.dart';
// import 'post_like_card.dart';
// import 'post_comments_card.dart';

// FeedCard receives a single post as a map/object and fetches its attachments
class FeedCard extends StatefulWidget {
  final Map<String, dynamic> post;

  const FeedCard({super.key, required this.post});

  @override
  State<FeedCard> createState() => _FeedCardState();
}

class _FeedCardState extends State<FeedCard> {
  List<dynamic> _attachments = [];
  int? _currentIndex; // Track active image index for modal gallery viewer

  @override
  void initState() {
    super.initState();
    _fetchAttachments();
  }

  Future<void> _fetchAttachments() async {
    final ticketId = widget.post['id'] ?? widget.post['ticketId'] ?? widget.post['ticket']?['id'];
    if (ticketId == null) return;

    try {
      // TODO: Replace with your actual Attachment API call
      // const attachmentApi = AttachmentResourceApi();
      // final response = await attachmentApi.getAllAttachments(ticketIdEquals: Number(ticketId));
      // final rawData = response?.data ?? response;
      // setState(() {
      //   _attachments = rawData is List ? rawData : [];
      // });
    } catch (e) {
      debugPrint("Error fetching attachments for ticket $ticketId: $e");
      setState(() {
        _attachments = [];
      });
    }
  }

  String _getImageSrc(Map<String, dynamic> att) {
    final base64Data = att['file'] ?? att['fileData'] ?? att['content'];
    final contentType = att['fileContentType'] ?? att['fileDataContentType'] ?? att['fileType'] ?? 'image/jpeg';

    if (base64Data != null) {
      return 'data:$contentType;base64,$base64Data';
    }
    return att['filePath'] ?? att['url'] ?? '';
  }

  void _handleNext() {
    if (_currentIndex != null && _attachments.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex! + 1) % _attachments.length;
      });
    }
  }

  void _handlePrev() {
    if (_currentIndex != null && _attachments.isNotEmpty) {
      setState(() {
        _currentIndex = (_currentIndex! - 1 + _attachments.length) % _attachments.length;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final post = widget.post;
    final ticketId = post['id'] ?? post['ticketId'] ?? post['ticket']?['id'];
    final reportedBy = post['reportedBy'] is Map ? post['reportedBy']['login'] : (post['reportedBy'] ?? 'Anonymous');
    final descriptionText = post['desc'] ??
        post['description'] ??
        post['details'] ??
        post['ticketDescription'] ??
        post['complaintDetails'] ??
        post['comment'] ??
        'No description provided';

    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Post Text Details
            Text(
              reportedBy,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 4),
            Text(
              'Ticket Id : $ticketId',
              style: TextStyle(color: Colors.grey.shade600, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Text(
              post['title'] ?? post['complaintType'] ?? 'Untitled Complaint',
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 8),
            Text(
              descriptionText,
              style: const TextStyle(fontSize: 14, color: Colors.black87),
            ),

            // Attachments Preview Images
            if (_attachments.isNotEmpty) ...[
              const SizedBox(height: 12),
              SizedBox(
                height: 100,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  itemCount: _attachments.length,
                  itemBuilder: (context, index) {
                    final att = _attachments[index];
                    final imageSrc = _getImageSrc(att);

                    return GestureDetector(
                      onTap: () => setState(() => _currentIndex = index),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        width: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: Colors.grey.shade300),
                          image: DecorationImage(
                            image: imageSrc.startsWith('data:')
                                ? MemoryImage(base64Decode(imageSrc.split(',').last))
                                : NetworkImage(imageSrc) as ImageProvider,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ),
            ],

            const Divider(height: 24),

            // Post Actions (Like, Comments, View)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // PostLikeCard(myTicket: ticketId),
                // PostCommentsCard(myTicket: ticketId),
                IconButton(
                  icon: const Icon(Icons.share_outlined, size: 20),
                  onPressed: () {},
                ),
                TextButton(
                  onPressed: () {
                    // Navigate to Ticket View details page
                    // Navigator.pushNamed(context, '/ticket-view/$ticketId');
                  },
                  child: const Text('View'),
                ),
              ],
            ),

            // Full-screen Carousel Modal Viewer Overlay
            if (_currentIndex != null)
              Stack(
                children: [
                  Positioned.fill(
                    child: GestureDetector(
                      onTap: () => setState(() => _currentIndex = null),
                      child: Container(
                        color: Colors.black.withOpacity(0.9),
                        child: Center(
                          child: InteractiveViewer(
                            child: Image.network(
                              _getImageSrc(_attachments[_currentIndex!]),
                              fit: BoxFit.contain,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                  // Close Button
                  Positioned(
                    top: 40,
                    right: 20,
                    child: IconButton(
                      icon: const Icon(Icons.close, color: Colors.white, size: 28),
                      onPressed: () => setState(() => _currentIndex = null),
                    ),
                  ),
                  // Navigation Arrows
                  if (_attachments.length > 1) ...[
                    Positioned(
                      left: 20,
                      top: MediaQuery.of(context).size.height / 2,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_left, color: Colors.white, size: 36),
                        onPressed: () => _handlePrev(),
                      ),
                    ),
                    Positioned(
                      right: 20,
                      top: MediaQuery.of(context).size.height / 2,
                      child: IconButton(
                        icon: const Icon(Icons.chevron_right, color: Colors.white, size: 36),
                        onPressed: () => _handleNext(),
                      ),
                    ),
                    Positioned(
                      bottom: 30,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: Colors.black54,
                            borderRadius: BorderRadius.circular(20),
                          ),
                          child: Text(
                            '${_currentIndex! + 1} / ${_attachments.length}',
                            style: const TextStyle(color: Colors.white, fontSize: 14),
                          ),
                        ),
                      ),
                    ),
                  ],
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class DashboardLayout extends StatefulWidget {
  const DashboardLayout({super.key});

  @override
  State<DashboardLayout> createState() => _DashboardLayoutState();
}

class _DashboardLayoutState extends State<DashboardLayout> {
  bool _showSettings = false;
  static const int _pageSize = 3;

  List<dynamic> _posts = [];
  List<dynamic> _allFetchedData = [];
  bool _loading = false;
  bool _hasMore = true;

  int _currentPage = 1;
  final ScrollController _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _fetchTickets();
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _fetchTickets() async {
    setState(() => _loading = true);
    try {
      // TODO: Replace with your actual Ticket API call
      // const ticketApi = TicketResourceApi();
      // final response = await ticketApi.getAllTickets(page: 0, size: 1000);
      // final rawData = response?.data ?? response;
      // List<dynamic> ticketList = rawData is List ? rawData : [];

      List<dynamic> ticketList = []; // Mocked placeholder

      // Sort descending by ID (newest first) using Number comparison
      ticketList.sort((a, b) => Number(b['id']).compareTo(Number(a['id'])));

      setState(() {
        _allFetchedData = ticketList;
        _posts = ticketList.take(_pageSize).toList();
        _hasMore = ticketList.length > _pageSize;
      });
    } catch (e) {
      debugPrint("Error fetching tickets directly: $e");
    } finally {
      setState(() => _loading = false);
    }
  }

  void _onScroll() {
    if (_scrollController.position.pixels >= _scrollController.position.maxScrollExtent - 200) {
      _fetchMorePosts();
    }
  }

  void _fetchMorePosts() {
    if (_loading || !_hasMore || _allFetchedData.isEmpty) return;

    setState(() => _loading = true);

    Future.delayed(const Duration(milliseconds: 500), () {
      final start = _currentPage * _pageSize;
      final end = start + _pageSize;
      final nextPosts = _allFetchedData.skip(start).take(_pageSize).toList();

      if (nextPosts.isEmpty) {
        setState(() {
          _hasMore = false;
          _loading = false;
        });
        return;
      }

      setState(() {
        _posts.addAll(nextPosts);
        _currentPage++;
        if (end >= _allFetchedData.length) {
          _hasMore = false;
        }
        _loading = false;
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('♻️ Spot Fix', style: TextStyle(fontFamily: 'OleoScript')),
        actions: [
          IconButton(
            icon: const Text('❤️', style: TextStyle(fontSize: 20)),
            onPressed: () {},
          ),
          PopupMenuButton<String>(
            icon: const Text('⚙️ Settings'),
            onSelected: (value) {
              if (value == 'admin') {
                // Navigator.pushNamed(context, '/admin-dashboard');
              } else if (value == 'profile') {
                // Navigator.pushNamed(context, '/user-profile');
              } else if (value == 'settings') {
                // Navigator.pushNamed(context, '/settings-page');
              }
            },
            itemBuilder: (context) => [
              const PopupMenuItem(value: 'admin', child: Text('🛠️ Admin Dashboard')),
              const PopupMenuItem(value: 'profile', child: Text('👤 User Profile')),
              const PopupMenuItem(value: 'settings', child: Text('⚙️ Account Settings')),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        controller: _scrollController,
        padding: const EdgeInsets.all(16),
        itemCount: _posts.length + 1,
        itemBuilder: (context, index) {
          if (index < _posts.length) {
            return FeedCard(post: _posts[index]);
          } else {
            return Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(
                child: _loading
                    ? const CircularProgressIndicator()
                    : (!_hasMore && _posts.isNotEmpty
                        ? const Text('No more complaints', style: TextStyle(color: Colors.grey))
                        : const SizedBox.shrink()),
              ),
            );
          }
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          // Navigator.pushNamed(context, '/raise-issue');
        },
        child: const Icon(Icons.add),
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: 0,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'HOME'),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: 'SEARCH'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'User Profile'),
        ],
        onTap: (index) {
          if (index == 1) {
            // Navigator.pushNamed(context, '/search');
          } else if (index == 2) {
            // Navigator.pushNamed(context, '/login-form');
          }
        },
      ),
    );
  }
}

class Number {
  final dynamic val;
  Number(this.val);

  int compareTo(Number other) {
    num thisVal = val is num ? val : num.tryParse(val.toString()) ?? 0;
    num otherVal = other.val is num ? other.val : num.tryParse(other.val.toString()) ?? 0;
    return thisVal.compareTo(otherVal);
  }

  static int parse(val) {
    if (val is int) return val;
    if (val is double) return val.toInt();
    return int.tryParse(val.toString()) ?? 0;
  }
}