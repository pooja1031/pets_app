// post_model.dart
import 'dart:io';
import 'dart:math';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:timeago/timeago.dart' as timeago;
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:uuid/uuid.dart';

/// Represents a social media post with all its properties and methods
class Post {
  final String postId;
  final String userId;
  final String username;
  final String userEmail;
  final String? imageUrl;
  final String content;
  final DateTime timestamp;
  final List<String> likes;
  final List<Comment> comments;
  final String? userProfileImageUrl; // Add this field

  Post({
    required this.postId,
    required this.userId,
    required this.username,
    required this.userEmail,
    this.imageUrl,
    required this.content,
    required this.timestamp,
    required this.likes,
    required this.comments,
        this.userProfileImageUrl,

  }) {
    // Validation
    assert(postId.isNotEmpty);
    assert(userId.isNotEmpty);
    assert(username.isNotEmpty);
    assert(userEmail.isNotEmpty);
    assert(content.isNotEmpty);
  }

  Map<String, dynamic> toJson() => {
        'postId': postId,
        'userId': userId,
        'username': username,
        'userEmail': userEmail,
        'imageUrl': imageUrl,
        'content': content,
        'timestamp': timestamp.toIso8601String(),
        'likes': likes,
        'comments': comments.map((c) => c.toJson()).toList(),
            'userProfileImageUrl': userProfileImageUrl,

      };

  factory Post.fromJson(Map<String, dynamic> json) => Post(
        postId: json['postId'] as String,
        userId: json['userId'] as String,
        username: json['username'] as String,
        userEmail: json['userEmail'] as String,
        imageUrl: json['imageUrl'] as String?,
        content: json['content'] as String,
        timestamp: DateTime.parse(json['timestamp'] as String),
        likes: List<String>.from(json['likes'] ?? []),
        comments: List<Comment>.from(
            (json['comments'] ?? []).map((x) => Comment.fromJson(x))),
                userProfileImageUrl: json['userProfileImageUrl'],

      );
}
/// Represents a comment on a post
class Comment {
  final String userId;
  final String username;
  final String text;
  final DateTime timestamp;

  Comment({
    required this.userId,
    required this.username,
    required this.text,
    required this.timestamp,
  });

  Map<String, dynamic> toJson() => {
        'userId': userId,
        'username': username,
        'text': text,
        'timestamp': timestamp.toIso8601String(),
      };

  factory Comment.fromJson(Map<String, dynamic> json) => Comment(
        userId: json['userId'],
        username: json['username'],
        text: json['text'],
        timestamp: DateTime.parse(json['timestamp']),
      );
}
class UserProfileImageCache {
  static final Map<String, String> _cache = {};

  static Future<String?> getProfileImage(String userId) async {
    // Check cache first
    if (_cache.containsKey(userId)) {
      return _cache[userId];
    }

    // Fetch from Firestore
    try {
      final userDoc = await FirebaseFirestore.instance
          .collection('users')
          .doc(userId)
          .get();

      final profileImageUrl = userDoc.data()?['profileImageUrl'];
      
      // Cache the result
      if (profileImageUrl != null) {
        _cache[userId] = profileImageUrl;
      }

      return profileImageUrl;
    } catch (e) {
      print('Error fetching user profile image: $e');
      return null;
    }
  }

  // Optional: Method to update cache when profile image changes
  static void updateCache(String userId, String profileImageUrl) {
    _cache[userId] = profileImageUrl;
  }
}

// post_service.dart
/// Service class handling all post-related operations with Firebase
class PostService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseStorage _storage = FirebaseStorage.instance;
  final _uuid = Uuid();
  
  static const maxRetries = 3;
  static const baseDelay = Duration(seconds: 1);

  Future<String?> uploadImage(File imageFile) async {
    int attempts = 0;
    
    while (attempts < maxRetries) {
      try {
        String fileName = '${_uuid.v4()}.jpg';
        Reference ref = _storage.ref().child('posts').child(fileName);
        
        final settings = SettableMetadata(
          contentType: 'image/jpeg',
          customMetadata: {'picked-file-path': imageFile.path},
          cacheControl: 'public, max-age=31536000',
        );

        final UploadTask uploadTask = ref.putFile(imageFile, settings);
        
        // Monitor upload progress
        uploadTask.snapshotEvents.listen(
          (TaskSnapshot snapshot) {
            final progress = (snapshot.bytesTransferred / snapshot.totalBytes) * 100;
            print('Upload progress: ${progress.toStringAsFixed(2)}%');
          },
          onError: (error) {
            print('Upload error: $error');
          },
        );

        await uploadTask;
        return await ref.getDownloadURL();
      } catch (e) {
        attempts++;
        if (attempts >= maxRetries) {
          print('Final upload attempt failed: $e');
          return null;
        }
        
        final delay = baseDelay * pow(2, attempts - 1);
        print('Upload attempt $attempts failed, retrying in ${delay.inSeconds}s');
        await Future.delayed(delay);
      }
    }
    return null;
  }

  Future<bool> createPost({
    required String userId,
    required String username,
    required String userEmail,
    required String content,
    File? imageFile,
  }) async {
    try {

        final userDoc = await _firestore.collection('users').doc(userId).get();
    final userProfileImageUrl = userDoc.data()?['profileImageUrl'];
      String? imageUrl;
      if (imageFile != null) {
        imageUrl = await uploadImage(imageFile);
        if (imageUrl == null) {
          throw Exception('Image upload failed after multiple attempts');
        }
      }

      final post = Post(
        postId: _uuid.v4(),
        userId: userId,
        username: username,
        userEmail: userEmail,
        imageUrl: imageUrl,
        content: content,
        timestamp: DateTime.now(),
        likes: [],
        comments: [],
              userProfileImageUrl: userProfileImageUrl,

      );

      final batch = _firestore.batch();
      final postRef = _firestore.collection('posts').doc(post.postId);
      batch.set(postRef, post.toJson());
      
      await batch.commit();
      return true;
    } catch (e) {
      print('Error creating post: $e');
      return false;
    }
  }

  Stream<List<Post>> getPosts() {
    return _firestore
        .collection('posts')
        .orderBy('timestamp', descending: true)
        .snapshots()
        .map((snapshot) =>
            snapshot.docs.map((doc) => Post.fromJson(doc.data())).toList());
  }

  Future<void> likePost(String postId, String userId) async {
    final postRef = _firestore.collection('posts').doc(postId);
    
    try {
      await _firestore.runTransaction((transaction) async {
        final postDoc = await transaction.get(postRef);
        if (!postDoc.exists) return;
        
        List<String> likes = List<String>.from(postDoc.get('likes') ?? []);
        if (likes.contains(userId)) {
          likes.remove(userId);
        } else {
          likes.add(userId);
        }
        
        transaction.update(postRef, {'likes': likes});
      });
    } catch (e) {
      print('Error liking post: $e');
      rethrow;
    }
  }

  Future<void> addComment({
    required String postId,
    required String userId,
    required String username,
    required String text,
  }) async {
    try {
      final comment = Comment(
        userId: userId,
        username: username,
        text: text,
        timestamp: DateTime.now(),
      );

      await _firestore.collection('posts').doc(postId).update({
        'comments': FieldValue.arrayUnion([comment.toJson()])
      });
    } catch (e) {
      print('Error adding comment: $e');
      rethrow;
    }
  }



  
}

// create_post_screen.dart
/// Screen for creating new posts with image upload capability
class CreatePostScreen extends StatefulWidget {
  @override
  _CreatePostScreenState createState() => _CreatePostScreenState();
}

class _CreatePostScreenState extends State<CreatePostScreen> {
  final PostService _postService = PostService();
  final TextEditingController _contentController = TextEditingController();
  File? _imageFile;
  bool _isLoading = false;
  bool _isPosting = false;
  double? _uploadProgress;

  @override
  void dispose() {
    _contentController.dispose();
    super.dispose();
  }

  /// Handles image picking from gallery
  Future<void> _pickImage() async {
    try {
      final ImagePicker picker = ImagePicker();
      final XFile? image = await picker.pickImage(
        source: ImageSource.gallery,
        maxWidth: 1800,
        maxHeight: 1800,
        imageQuality: 85,
      );
      
      if (image != null) {
        setState(() {
          _imageFile = File(image.path);
        });
      }
    } catch (e) {
      _showError('Failed to pick image: $e');
    }
  }

  void _showError(String message) {
        if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.red,
      ),
    );
  }

  void _showSuccess(String message) {
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: Colors.green,
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  /// Creates a new post
  Future<void> _createPost() async {
    if (_contentController.text.isEmpty) {
      _showError('Please write something...');
      return;
    }

    if (_isPosting) return; // Prevent double submission

    setState(() {
      _isPosting = true;
      _isLoading = true;
        _uploadProgress = null;
    });

     try {
    // Retrieve the currently authenticated user
    final currentUser = FirebaseAuth.instance.currentUser;

    if (currentUser == null) {
      _showError('No user logged in.');
      return;
    }

    // Retrieve user details
    final String userId = currentUser.uid;
    final String userEmail = currentUser.email ?? 'No Email';
    // Fetch the name from Firestore
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(userId)
        .get();

    final String username = userDoc.data()?['name'] ?? 'Anonymous User';
    

    if (_imageFile != null) {
      _showUploadProgress();
    }

    final success = await _postService.createPost(
      userId: userId,
      username: username,
      userEmail: userEmail,
      content: _contentController.text,
      imageFile: _imageFile,
    );

      if (success) {
        _showSuccess('Post created successfully!');
        
        // Use Future.delayed to ensure the success message is shown
        await Future.delayed(Duration(milliseconds: 500));
        
        if (mounted) {
          Navigator.of(context).pop(true); // Return true to indicate success
        }
      } else {
        _showError('Failed to create post');
      }
    } catch (e) {
      _showError('Error: $e');
    } finally {
      if (mounted) {
        setState(() {
          _isPosting = false;
          _isLoading = false;
                    _uploadProgress = null;

        });
      }
    }
  }
void _showUploadProgress() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (BuildContext context) {
        return WillPopScope(
          onWillPop: () async => false,
          child: AlertDialog(
            content: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                CircularProgressIndicator(
                  value: _uploadProgress,
                ),
                SizedBox(height: 16),
                Text(
                  _uploadProgress != null
                      ? 'Uploading: ${(_uploadProgress! * 100).toStringAsFixed(1)}%'
                      : 'Preparing upload...',
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        if (_isPosting) {
          return false; // Prevent back navigation while posting
        }
        return true;
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Create Post'),
          actions: [
            IconButton(
              icon: Icon(Icons.send),
              onPressed: _isLoading ? null : _createPost,
            ),
          ],
        ),
        body: _isLoading
            ? Center(child: CircularProgressIndicator())
            : SingleChildScrollView(
                child: Column(
                  children: [
                    Padding(
                      padding: EdgeInsets.all(16),
                      child: TextField(
                        controller: _contentController,
                        decoration: InputDecoration(
                          hintText: 'What\'s on your mind?',
                          border: OutlineInputBorder(),
                        ),
                        maxLines: 5,
                      ),
                    ),
                    if (_imageFile != null)
                      Stack(
                        alignment: Alignment.topRight,
                        children: [
                          Image.file(
                            _imageFile!,
                            height: 200,
                            width: double.infinity,
                            fit: BoxFit.cover,
                          ),
                          IconButton(
                            icon: Icon(Icons.close, color: Colors.white),
                            onPressed: () {
                              setState(() {
                                _imageFile = null;
                              });
                            },
                          ),
                        ],
                      ),
                    SizedBox(height: 16),
                    ElevatedButton.icon(
                      icon: Icon(Icons.image,color: Colors.white,),
                      label: Text('Add Image',style: TextStyle(color: Colors.white),),
                      style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 28, 163, 41), // Set background color to green
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10), // Set circular border radius
                    ),
                    padding: EdgeInsets.symmetric(vertical: 12, horizontal: 40), // Adjust the height and width
                  ),
                      onPressed: _isPosting ? null : _pickImage,
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}

// community_screen.dart
/// Screen displaying all posts in a scrollable list
class CommunityScreen extends StatefulWidget {
  @override
  _CommunityScreenState createState() => _CommunityScreenState();
}

class _CommunityScreenState extends State<CommunityScreen> {
  final PostService _postService = PostService();

  void _navigateToCreatePost() async {
    final result = await Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => CreatePostScreen()),
    );

    if (result == true) {
      // Post was created successfully, you could refresh the list here if needed
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:AppBar(
  title: Text('Community'),
  actions: [
    IconButton(
      icon: Icon(Icons.add),
      onPressed: _navigateToCreatePost,
    ),
    Padding(
      padding: EdgeInsets.only(right: 16.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25), // Circular shape
        child: Image.asset(
          'assets/Images/smile.png', // Make sure to add this path in your pubspec.yaml
          width: 40,
          height: 40,
          fit: BoxFit.cover,
        ),
      ),
    ),
  ],
),
      body: StreamBuilder<List<Post>>(
        stream: _postService.getPosts(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            return Center(child: Text('Error: ${snapshot.error}'));
          }

          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }

          final posts = snapshot.data ?? [];
          
          if (posts.isEmpty) {
            return Center(child: Text('No posts yet'));
          }

          return RefreshIndicator(
            onRefresh: () async {
              setState(() {});
            },
            child: ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return PostCard(post: post);
              },
            ),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _navigateToCreatePost,
        child: Icon(Icons.add),
      ),
    );
  }
}

// post_card.dart
/// Widget displaying a single post with all its content and interactions
class PostCard extends StatelessWidget {
  final Post post;
  final PostService _postService = PostService();

  PostCard({required this.post});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
             backgroundImage: post.userProfileImageUrl != null 
                ? NetworkImage(post.userProfileImageUrl!) 
                : null,
              child: post.userProfileImageUrl == null 
                ? Text(post.username[0].toUpperCase()) 
                : null,
              backgroundColor: Colors.blue,
            ),
            title: Text(
              post.username,
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            subtitle: Text(
              timeago.format(post.timestamp),
              style: TextStyle(fontSize: 12),
            ),
          ),
          if (post.imageUrl != null)
            Container(
              constraints: BoxConstraints(
                maxHeight: 400,
              ),
              width: double.infinity,
              child: Image.network(
                post.imageUrl!,
                fit: BoxFit.cover,
                loadingBuilder: (context, child, loadingProgress) {
                  if (loadingProgress == null) return child;
                  return Center(
                    child: CircularProgressIndicator(
                      value: loadingProgress.expectedTotalBytes != null
                          ? loadingProgress.cumulativeBytesLoaded /
                              loadingProgress.expectedTotalBytes!
                          : null,
                    ),
                  );
                },
                errorBuilder: (context, error, stackTrace) {
                  return Center(
                    child: Icon(Icons.error),
                  );
                },
              ),
            ),
          Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              post.content,
              style: TextStyle(fontSize: 16),
            ),
          ),
          Divider(height: 1),
          Row(
            children: [
              IconButton(
  icon: Icon(
    post.likes.contains(FirebaseAuth.instance.currentUser!.uid)
        ? Icons.favorite
        : Icons.favorite_border,
    color: post.likes.contains(FirebaseAuth.instance.currentUser!.uid)
        ? Colors.red
        : null,
  ),
  onPressed: () {
    _postService.likePost(
      post.postId, 
      FirebaseAuth.instance.currentUser!.uid
    );
  },
),
              Text(
                '${post.likes.length} ${post.likes.length == 1 ? 'like' : 'likes'}',
                style: TextStyle(fontSize: 14),
              ),
              SizedBox(width: 16),
              IconButton(
                icon: Icon(Icons.comment_outlined),
                onPressed: () {
                  showModalBottomSheet(
                    context: context,
                    isScrollControlled: true,
                    backgroundColor: Colors.transparent,
                    builder: (context) => CommentsSheet(post: post),
                  );
                },
              ),
              Text(
                '${post.comments.length} ${post.comments.length == 1 ? 'comment' : 'comments'}',
                style: TextStyle(fontSize: 14),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

// comments_sheet.dart
/// Bottom sheet widget for displaying and adding comments
class CommentsSheet extends StatefulWidget {
  final Post post;

  CommentsSheet({required this.post});

  @override
  _CommentsSheetState createState() => _CommentsSheetState();
}

class _CommentsSheetState extends State<CommentsSheet> {
  final TextEditingController _commentController = TextEditingController();
  final PostService _postService = PostService();
  bool _isSubmitting = false;

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  /// Submits a new comment
  Future<void> _submitComment() async {
    if (_commentController.text.isEmpty || _isSubmitting) return;

    setState(() {
      _isSubmitting = true;
    });

    try {
       final currentUser = FirebaseAuth.instance.currentUser;
    
    if (currentUser == null) {
      // Handle case where no user is logged in
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text('Please log in to comment')),
      );
      return;
    }

    // Fetch the user's name from Firestore
    final userDoc = await FirebaseFirestore.instance
        .collection('users')
        .doc(currentUser.uid)
        .get();

    final String username = userDoc.data()?['name'] ?? currentUser.displayName ?? 'Anonymous';

      
      await _postService.addComment(
        postId: widget.post.postId,
       userId: currentUser.uid,
      username: username,
        text: _commentController.text.trim(),
      );

      if (mounted) {
        _commentController.clear();
        // Close keyboard
        FocusScope.of(context).unfocus();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Failed to add comment: $e')),
        );
      }
    } finally {
      if (mounted) {
        setState(() {
          _isSubmitting = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final bottomPadding = MediaQuery.of(context).viewInsets.bottom;
    
    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).scaffoldBackgroundColor,
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      constraints: BoxConstraints(
        maxHeight: MediaQuery.of(context).size.height * 0.75,
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Handle bar
          Container(
            margin: EdgeInsets.symmetric(vertical: 8),
            height: 4,
            width: 40,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),
          // Comments header
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Text(
                  'Comments',
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 8),
                Text(
                  '(${widget.post.comments.length})',
                  style: TextStyle(
                    color: Colors.grey[600],
                    fontSize: 16,
                  ),
                ),
              ],
            ),
          ),
          Divider(height: 1),
          // Comments list
          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.symmetric(vertical: 8),
              itemCount: widget.post.comments.length,
              itemBuilder: (context, index) {
                final comment = widget.post.comments[index];
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                  FutureBuilder<String?>(
  future: UserProfileImageCache.getProfileImage(comment.userId),
  builder: (context, snapshot) {
    return CircleAvatar(
      radius: 16,
      backgroundImage: snapshot.data != null 
        ? NetworkImage(snapshot.data!) 
        : null,
      child: snapshot.data == null
        ? Text(comment.username[0].toUpperCase())
        : null,
      backgroundColor: Colors.blue[100],
    );
  },
),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(
                                  comment.username,
                                  style: TextStyle(fontWeight: FontWeight.bold),
                                ),
                                SizedBox(width: 8),
                                Text(
                                  timeago.format(comment.timestamp),
                                  style: TextStyle(
                                    color: Colors.grey[600],
                                    fontSize: 12,
                                  ),
                                ),
                              ],
                            ),
                            SizedBox(height: 4),
                            Text(comment.text),
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
          // Comment input
          Container(
            decoration: BoxDecoration(
              color: Theme.of(context).cardColor,
              border: Border(top: BorderSide(color: Colors.grey[300]!)),
            ),
            padding: EdgeInsets.fromLTRB(8, 8, 8, bottomPadding + 8),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 16,
                  child: Text('C'), // Current user initial
                  backgroundColor: Colors.blue[100],
                ),
                SizedBox(width: 8),
                Expanded(
                  child: TextField(
                    controller: _commentController,
                    decoration: InputDecoration(
                      hintText: 'Add a comment...',
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 8,
                      ),
                    ),
                    maxLines: null,
                    textCapitalization: TextCapitalization.sentences,
                  ),
                ),
                SizedBox(width: 8),
                IconButton(
                  icon: _isSubmitting
                      ? SizedBox(
                          width: 24,
                          height: 24,
                          child: CircularProgressIndicator(strokeWidth: 2),
                        )
                      : Icon(Icons.send),
                  onPressed: _isSubmitting ? null : _submitComment,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}