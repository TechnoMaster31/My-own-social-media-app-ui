import 'package:flutter/material.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'FlutterGram Dashboard Demo',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(primarySwatch: Colors.purple),
      home: MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    HomePage(),
    SearchPage(),
    AddPage(),
    LikesPage(),
    ProfilePage(),
  ];

  final List<String> _pageTitles = ['Home', 'Search', 'Add', 'Likes', 'Profile'];

  void _onBottomNavTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_pageTitles[_selectedIndex]),
        actions: _selectedIndex == 0
            ? [
          IconButton(
            icon: Icon(Icons.notifications_none),
            onPressed: () => _showMessage('Notifications tapped'),
          ),
          IconButton(
            icon: Icon(Icons.message_outlined),
            onPressed: () => _showMessage('Messages tapped'),
          ),
        ]
            : null,
      ),
      body: _pages[_selectedIndex],
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
        onPressed: () => _showMessage('Create post tapped'),
        child: Icon(Icons.add),
        backgroundColor: Colors.purple,
      )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onBottomNavTapped,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.purple[800],
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Home"),
          BottomNavigationBarItem(icon: Icon(Icons.search), label: "Search"),
          BottomNavigationBarItem(icon: Icon(Icons.add_box), label: "Add"),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: "Likes"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: Duration(seconds: 1)),
    );
  }
}

// -------------------- HomePage --------------------
class HomePage extends StatefulWidget {
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final List<Map<String, String>> stories = [
    {'name': 'Alice', 'image': 'https://i.pravatar.cc/150?img=1'},
    {'name': 'Bob', 'image': 'https://i.pravatar.cc/150?img=2'},
    {'name': 'Charlie', 'image': 'https://i.pravatar.cc/150?img=3'},
    {'name': 'Diana', 'image': 'https://i.pravatar.cc/150?img=4'},
    {'name': 'Eve', 'image': 'https://i.pravatar.cc/150?img=5'},
    {'name': 'Frank', 'image': 'https://i.pravatar.cc/150?img=6'},
  ];

  final List<Map<String, dynamic>> posts = [
    {
      'username': 'Alice',
      'image': 'https://picsum.photos/400/300',
      'caption': 'Beautiful day!',
      'liked': false,
      'likesCount': 12,
      'bookmarked': false,
      'commentsCount': 4
    },
    {
      'username': 'Bob',
      'image': 'https://picsum.photos/400/301',
      'caption': 'Check this out!',
      'liked': true,
      'likesCount': 34,
      'bookmarked': true,
      'commentsCount': 6
    },
    {
      'username': 'Charlie',
      'image': 'https://picsum.photos/400/302',
      'caption': 'Amazing view!',
      'liked': false,
      'likesCount': 20,
      'bookmarked': false,
      'commentsCount': 3
    },
    {
      'username': 'Diana',
      'image': 'https://picsum.photos/400/303',
      'caption': 'Vacation time.',
      'liked': true,
      'likesCount': 45,
      'bookmarked': false,
      'commentsCount': 8
    },
  ];

  void _toggleLike(int index) {
    setState(() {
      posts[index]['liked'] = !posts[index]['liked'];
      posts[index]['liked'] ? posts[index]['likesCount']++ : posts[index]['likesCount']--;
    });
  }

  void _toggleBookmark(int index) {
    setState(() {
      posts[index]['bookmarked'] = !posts[index]['bookmarked'];
    });
  }

  void _showMessage(String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: Duration(seconds: 1)),
    );
  }

  Widget _buildStoryItem(Map<String, String> story) {
    return GestureDetector(
      onTap: () => _showMessage('Story tapped: ${story['name']}'),
      child: Container(
        width: 75,
        margin: EdgeInsets.symmetric(horizontal: 8, vertical: 10),
        child: Column(
          children: [
            Container(
              padding: EdgeInsets.all(2),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(colors: [Colors.purple, Colors.orange, Colors.red]),
              ),
              child: CircleAvatar(radius: 30, backgroundImage: NetworkImage(story['image']!)),
            ),
            SizedBox(height: 6),
            Text(story['name']!, overflow: TextOverflow.ellipsis, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
          ],
        ),
      ),
    );
  }

  Widget _buildPostItem(int index) {
    final post = posts[index];
    final liked = post['liked'] as bool;
    final bookmarked = post['bookmarked'] as bool;

    return Card(
      margin: EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ListTile(
            leading: CircleAvatar(
              backgroundColor: Colors.purple[100],
              child: Text(post['username'][0], style: TextStyle(color: Colors.purple[800], fontWeight: FontWeight.bold)),
            ),
            title: Text(post['username'], style: TextStyle(fontWeight: FontWeight.bold)),
            trailing: IconButton(icon: Icon(Icons.more_vert), onPressed: () => _showMessage('Post options tapped')),
          ),
          GestureDetector(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => FullScreenImageView(imageUrl: post['image'])));
            },
            child: ClipRRect(
              borderRadius: BorderRadius.vertical(top: Radius.circular(12)),
              child: Image.network(post['image'], width: double.infinity, height: 250, fit: BoxFit.cover),
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                IconButton(
                    icon: Icon(liked ? Icons.favorite : Icons.favorite_border, color: liked ? Colors.red : Colors.grey[700]),
                    onPressed: () => _toggleLike(index)),
                Text('${post['likesCount']}'),
                SizedBox(width: 16),
                IconButton(icon: Icon(Icons.chat_bubble_outline), onPressed: () => _showMessage('Comment tapped')),
                Text('${post['commentsCount']}'),
                SizedBox(width: 16),
                IconButton(icon: Icon(Icons.send_outlined), onPressed: () => _showMessage('Share tapped')),
                Spacer(),
                IconButton(
                    icon: Icon(bookmarked ? Icons.bookmark : Icons.bookmark_border),
                    onPressed: () => _toggleBookmark(index)),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Text(post['caption'], style: TextStyle(fontSize: 15)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Dashboard header
        Container(
          padding: EdgeInsets.all(16),
          color: Colors.purple[50],
          width: double.infinity,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Dashboard', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.purple[800])),
              Row(
                children: [
                  IconButton(icon: Icon(Icons.notifications_none, color: Colors.purple[800]), onPressed: () => _showMessage('Notifications tapped')),
                  IconButton(icon: Icon(Icons.settings_outlined, color: Colors.purple[800]), onPressed: () => _showMessage('Settings tapped')),
                ],
              )
            ],
          ),
        ),
        // Stories
        Container(
          height: 110,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: stories.length,
            itemBuilder: (context, index) => _buildStoryItem(stories[index]),
          ),
        ),
        Divider(height: 1),
        // Posts feed
        Expanded(
          child: ListView.builder(
            itemCount: posts.length,
            itemBuilder: (context, index) => _buildPostItem(index),
          ),
        ),
      ],
    );
  }
}

// -------------------- FullScreen Image View --------------------
class FullScreenImageView extends StatelessWidget {
  final String imageUrl;
  const FullScreenImageView({required this.imageUrl});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(backgroundColor: Colors.black, title: Text('Image View')),
      body: Center(child: InteractiveViewer(child: Image.network(imageUrl))),
    );
  }
}

// -------------------- Other Pages --------------------
class SearchPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Search Page (UI only)'));
  }
}

class AddPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Add Page (UI only)'));
  }
}

class LikesPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Likes Page (UI only)'));
  }
}

class ProfilePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Center(child: Text('Profile Page (UI only)'));
  }
}