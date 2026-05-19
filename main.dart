import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: '手机编程应用',
      theme: ThemeData(
        primarySwatch: Colors.pink,
        visualDensity: VisualDensity.adaptivePlatformDensity,
      ),
      home: const MainPage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

/* ================= 主页面 ================= */
class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;

  final List<Widget> _pages = const [
    CourseListPage(),
    ProfilePage(), // ✅ 使用你原来的个人主页
  ];

  void _showTip(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() => _currentIndex = index);
          _showTip(context, index == 0 ? '点击了「课程」' : '点击了「我的」');
        },
        type: BottomNavigationBarType.fixed,
        selectedItemColor: Colors.pink,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: '课程',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: '我的',
          ),
        ],
      ),
    );
  }
}

/* ================= 课程模型 ================= */
class Course {
  final String name;
  final String desc;
  final String status;

  const Course({
    required this.name,
    required this.desc,
    required this.status,
  });
}

/* ================= 课程详情页 ================= */
class CourseDetailPage extends StatelessWidget {
  final Course course;

  const CourseDetailPage({super.key, required this.course});

  void _showTip(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(msg), duration: const Duration(seconds: 1)),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case '已完成':
        return Colors.green;
      case '进行中':
        return Colors.orange;
      case '未开始':
        return Colors.grey;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(course.name),
        centerTitle: true,
        backgroundColor: const Color(0xFF4A90E2),
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 课程信息卡片
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    spreadRadius: 2,
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          course.name,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                      Container(
                        padding: const EdgeInsets.symmetric(
                            horizontal: 12, vertical: 6),
                        decoration: BoxDecoration(
                          color: _getStatusColor(course.status)
                              .withOpacity(0.1),
                          borderRadius: BorderRadius.circular(20),
                          border: Border.all(
                              color: _getStatusColor(course.status)),
                        ),
                        child: Text(
                          course.status,
                          style: TextStyle(
                            color: _getStatusColor(course.status),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    course.desc,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // 课程详情
            const Text(
              '课程详情',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            _buildDetailCard(
              title: '课程简介',
              content: '这是一门关于${course.name}的详细课程，'
                  '将深入讲解相关知识点和应用场景。',
            ),
            const SizedBox(height: 20),
            _buildDetailCard(
              title: '学习目标',
              content: '1. 掌握${course.name}的核心概念\n'
                  '2. 能够独立完成相关练习\n'
                  '3. 理解实际应用场景',
            ),
            const SizedBox(height: 20),
            _buildDetailCard(
              title: '课程时长',
              content: '本课程共包含8个课时，预计学习时间为2周',
            ),
            const SizedBox(height: 20),
            _buildDetailCard(
              title: '学习建议',
              content: '建议每天学习1小时，完成课后练习，'
                  '参与课程讨论区互动。',
            ),

            const SizedBox(height: 40),

            // 操作按钮
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                ElevatedButton(
                  onPressed: () => _showTip(context, '开始学习${course.name}'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF4A90E2),
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: const Text(
                    '开始学习',
                    style: TextStyle(fontSize: 16),
                  ),
                ),
                OutlinedButton(
                  onPressed: () => _showTip(context, '已收藏${course.name}'),
                  style: OutlinedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 30, vertical: 12),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                    side: const BorderSide(color: Color(0xFF4A90E2)),
                  ),
                  child: const Text(
                    '收藏课程',
                    style: TextStyle(color: Color(0xFF4A90E2), fontSize: 16),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDetailCard({required String title, required String content}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: Colors.grey.shade200),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFFE52799),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            content,
            style: const TextStyle(
              fontSize: 15,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

/* ================= 个人主页（完全恢复原效果）✅ ================= */
class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  void _showTip(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('个人主页'),
        backgroundColor: Colors.pink,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      // ✅ 背景图铺满整个页面
      body: Container(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(
              'https://images.unsplash.com/photo-1506744038136-46273834b3fb?'
                  'ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fDE2OTQwNjU5NTN8fHx8&auto=format&fit=crop&w=1740&q=80',
            ),
            fit: BoxFit.cover,
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // 1. 圆头像
              ClipOval(
                child: Image.network(
                  'https://www.helloimg.com/i/2026/04/28/69f06198e1435.jpg',
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) => Image.network(
                    'https://dummyimage.com/500x500',
                    width: 100,
                    height: 100,
                    fit: BoxFit.cover,
                  ),
                ),
              ),

              const SizedBox(height: 8),

              // 2. 姓名
              const Text(
                '陈',
                style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 8),

              // 3. 角色
              const Text(
                'YUNSHEN',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.white70,
                ),
              ),
              const SizedBox(height: 16),

              // 4. 联系方式（电话+邮箱）
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.phone, color: Colors.blue, size: 18),
                  const SizedBox(width: 4),
                  const Text(
                    '181XXXX2679',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                  const SizedBox(width: 12),

                  const Icon(Icons.email, color: Colors.blue, size: 18),
                  const SizedBox(width: 4),
                  const Text(
                    'ybpeng1286@stpt.edu.cn',
                    style: TextStyle(fontSize: 16, color: Colors.white),
                  ),
                ],
              ),
              const SizedBox(height: 24),

              // 5. 关注+私信按钮
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  TextButton(
                    onPressed: () {
                      _showTip(context, '已关注');
                    },
                    style: TextButton.styleFrom(
                      backgroundColor: Colors.green.withOpacity(0.1),
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                    ),
                    child: const Text(
                      '关注',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),

                  OutlinedButton(
                    onPressed: () {
                      _showTip(context, '私信发送成功');
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(
                          horizontal: 32, vertical: 10),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20),
                      ),
                      side: const BorderSide(color: Colors.green, width: 1.5),
                    ),
                    child: const Text(
                      '私信',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.green,
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/* ================= 课程列表页 ================= */
class CourseListPage extends StatelessWidget {
  const CourseListPage({super.key});

  static const List<Course> courses = [
    Course(name: 'Flutter入门', desc: '第1课·已完成', status: '已完成'),
    Course(name: 'Dart语言基础', desc: '第2课·已完成', status: '已完成'),
    Course(name: 'Widget组件体系', desc: '第3课·已完成', status: '已完成'),
    Course(name: '布局进阶', desc: '第4课·进行中', status: '进行中'),
    Course(name: '图片与占位图', desc: '第5课·进行中', status: '进行中'),
    Course(name: 'Stack层叠布局', desc: '第6课·未开始', status: '未开始'),
    Course(name: 'List与ListView', desc: '第7课·未开始', status: '未开始'),
    Course(name: '页面导航与路由', desc: '第8课·未开始', status: '未开始'),
  ];

  void _showTip(BuildContext context, String msg) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(msg),
        duration: const Duration(seconds: 1),
      ),
    );
  }

  Color _getStatusColor(String status) {
    switch (status) {
      case '已完成':
        return Colors.green;
      case '进行中':
        return Colors.orange;
      case '未开始':
        return Colors.grey;
      default:
        return Colors.blueGrey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('我的课程'),
        centerTitle: true,
        elevation: 0,
        backgroundColor: const Color(0xFFECEFF3),
        actions: [
          IconButton(
            icon: const Icon(Icons.search),
            onPressed: () => _showTip(context, '点击了搜索'),
          ),
          IconButton(
            icon: const Icon(Icons.more_vert),
            onPressed: () => _showTip(context, '点击了更多选项'),
          ),
        ],
      ),
      drawer: Drawer(
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            DrawerHeader(
              decoration: const BoxDecoration(
                color: Color(0xFFD532AC),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  const CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 30,
                    backgroundImage: NetworkImage(
                        'https://www.helloimg.com/i/2026/04/28/69f06198e1435.jpg'),
                  ),
                  const SizedBox(height: 12),
                  const Text(
                    '陈',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    'chen@example.com',
                    style: TextStyle(
                      color: Colors.white.withOpacity(0.8),
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
            ...List.generate(5, (index) {
              final titles = ['个人中心', '我的课程', '设置', '帮助', '关于'];
              return ListTile(
                leading: const Icon(Icons.arrow_forward_ios, size: 16),
                title: Text(titles[index]),
                onTap: () {
                  Navigator.pop(context);

                  if (index == 0) {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ProfilePage(),
                      ),
                    );
                  } else {
                    _showTip(context, '点击了 ${titles[index]}');
                  }
                },
              );
            }),
          ],
        ),
      ),
      body: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        itemCount: courses.length,
        separatorBuilder: (context, index) => const Divider(
          height: 1,
          indent: 70,
        ),
        itemBuilder: (context, index) {
          final course = courses[index];
          return ListTile(
            leading: Stack(
              alignment: Alignment.bottomRight,
              children: [
                CircleAvatar(
                  backgroundColor: Colors.grey[200],
                  backgroundImage: NetworkImage(
                      'https://picsum.photos/100?random=$index'),
                  radius: 28,
                ),
                Container(
                  padding: const EdgeInsets.all(1),
                  decoration: const BoxDecoration(
                    color: Colors.black54,
                    shape: BoxShape.circle,
                  ),
                  child: Text(
                    '${index + 1}',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 10,
                    ),
                  ),
                ),
              ],
            ),
            title: Text(
              course.name,
              style: const TextStyle(fontWeight: FontWeight.w500),
            ),
            subtitle: Text(
              course.desc,
              style: TextStyle(color: Colors.grey[600]),
            ),
            trailing: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: _getStatusColor(course.status).withOpacity(0.1),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: _getStatusColor(course.status)),
              ),
              child: Text(
                course.status,
                style: TextStyle(
                  color: _getStatusColor(course.status),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
            contentPadding: EdgeInsets.zero,
            horizontalTitleGap: 16,
            onTap: () {
              _showTip(context, '点击了课程：${course.name}');
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => CourseDetailPage(course: course),
                ),
              );
            },
          );
        },
      ),
      backgroundColor: const Color(0xFFDE739C),
    );
  }
}