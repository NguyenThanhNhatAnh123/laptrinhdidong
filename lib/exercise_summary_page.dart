import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
// Import tất cả các bài tập
import 'counter_app.dart';
import 'countdown_timer_app.dart';
import 'feedback_form_app.dart';
import 'hotel_booking_app.dart';
import 'login_form_app.dart';
import 'registration_form_app.dart';
import 'myhomepage.dart';
import 'myplace.dart';
import 'myguidetolayout.dart';
import 'myclassrom.dart';
import 'mycoursespage.dart';
import 'my_product.dart';
import 'login_screen.dart';
import 'news_list_screen.dart';
import 'change_color_app.dart';

class ExerciseSummaryPage extends StatefulWidget {
  const ExerciseSummaryPage({super.key});

  @override
  State<ExerciseSummaryPage> createState() => _ExerciseSummaryPageState();
}

class _ExerciseSummaryPageState extends State<ExerciseSummaryPage> {
  String _searchQuery = '';
  String _selectedCategory = 'Tất cả';

  final List<String> _categories = [
    'Tất cả',
    'Cơ bản',
    'Form',
    'UI/UX',
    'Danh sách',
    'API',
  ];

  final List<Exercise> _exercises = [
    Exercise(
      title: 'Counter App',
      description: 'Ứng dụng đếm số đơn giản với tăng/giảm',
      icon: Icons.add_circle_outline,
      color: const Color(0xFF4A90E2),
      category: 'Cơ bản',
      difficulty: 'Dễ',
      destination: const CounterApp(),
    ),
    Exercise(
      title: 'Change Color',
      description: 'Đổi màu nền ngẫu nhiên',
      icon: Icons.color_lens,
      color: const Color(0xFF9B59B6),
      category: 'Cơ bản',
      difficulty: 'Dễ',
      destination: const ChangeColorApp(),
    ),
    Exercise(
      title: 'Countdown Timer',
      description: 'Bộ đếm ngược thời gian với progress',
      icon: Icons.timer,
      color: const Color(0xFF5C6BC0),
      category: 'Cơ bản',
      difficulty: 'Trung bình',
      destination: const CountdownTimerApp(),
    ),
    Exercise(
      title: 'Login Form',
      description: 'Form đăng nhập với validation',
      icon: Icons.login,
      color: const Color(0xFF42A5F5),
      category: 'Form',
      difficulty: 'Trung bình',
      destination: const LoginFormApp(),
    ),
    Exercise(
      title: 'Registration Form',
      description: 'Form đăng ký tài khoản',
      icon: Icons.person_add,
      color: const Color(0xFF66BB6A),
      category: 'Form',
      difficulty: 'Trung bình',
      destination: const RegistrationFormApp(),
    ),
    Exercise(
      title: 'Feedback Form',
      description: 'Form góp ý với đánh giá sao',
      icon: Icons.feedback,
      color: const Color(0xFFFF7043),
      category: 'Form',
      difficulty: 'Trung bình',
      destination: const FeedbackFormApp(),
    ),
    Exercise(
      title: 'Hotel Booking',
      description: 'Giao diện đặt phòng khách sạn',
      icon: Icons.hotel,
      color: const Color(0xFFFFCA28),
      category: 'UI/UX',
      difficulty: 'Khó',
      destination: const HotelBookingApp(),
    ),

    Exercise(
      title: 'My Home Page',
      description: 'Trang chủ với layout đẹp',
      icon: Icons.home,
      color: const Color(0xFF26A69A),
      category: 'UI/UX',
      difficulty: 'Trung bình',
      destination: const MyHomePage(),
    ),
    Exercise(
      title: 'My Place',
      description: 'Hiển thị thông tin địa điểm',
      icon: Icons.place,
      color: const Color(0xFFFF9800),
      category: 'UI/UX',
      difficulty: 'Trung bình',
      destination: const MyPlace(),
    ),
    Exercise(
      title: 'Guide to Layout',
      description: 'Hướng dẫn layout trong Flutter',
      icon: Icons.dashboard,
      color: const Color(0xFFAB47BC),
      category: 'UI/UX',
      difficulty: 'Trung bình',
      destination: const Myguidetolayout(),
    ),
    Exercise(
      title: 'My Classroom',
      description: 'Danh sách lớp học',
      icon: Icons.school,
      color: const Color(0xFFFFA726),
      category: 'Danh sách',
      difficulty: 'Trung bình',
      destination: const MyClassrom(),
    ),
    Exercise(
      title: 'My Courses',
      description: 'Danh sách môn học với Card đẹp',
      icon: Icons.book,
      color: const Color(0xFF5C6BC0),
      category: 'Danh sách',
      difficulty: 'Trung bình',
      destination: const MyCoursesPage(),
    ),
    Exercise(
      title: 'Product Grid',
      description: 'Hiển thị sản phẩm dạng lưới',
      icon: Icons.shopping_cart,
      color: const Color(0xFFFF7043),
      category: 'Danh sách',
      difficulty: 'Trung bình',
      destination: const MyProduct(),
    ),
    Exercise(
      title: 'Login & Profile',
      description: 'Đăng nhập với DummyJSON API',
      icon: Icons.account_circle,
      color: const Color(0xFF7E57C2),
      category: 'API',
      difficulty: 'Khó',
      destination: const LoginScreen(),
    ),
    Exercise(
      title: 'News App',
      description: 'Ứng dụng tin tức với NewsAPI',
      icon: Icons.newspaper,
      color: const Color(0xFFEF5350),
      category: 'API',
      difficulty: 'Khó',
      destination: const NewsListScreen(),
    ),
  ];

  List<Exercise> get _filteredExercises {
    return _exercises.where((exercise) {
      final matchesSearch = exercise.title.toLowerCase().contains(_searchQuery.toLowerCase()) ||
          exercise.description.toLowerCase().contains(_searchQuery.toLowerCase());
      final matchesCategory = _selectedCategory == 'Tất cả' || exercise.category == _selectedCategory;
      return matchesSearch && matchesCategory;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FA),
      body: CustomScrollView(
        slivers: [
          _buildAppBar(),
          SliverToBoxAdapter(
            child: Column(
              children: [
                _buildSearchBar(),
                _buildCategoryChips(),
                _buildStatsCards(),
              ],
            ),
          ),
          _buildExerciseList(),
        ],
      ),
    );
  }

  Widget _buildAppBar() {
    return SliverAppBar(
      expandedHeight: 200,
      floating: false,
      pinned: true,
      systemOverlayStyle: SystemUiOverlayStyle.light,
      flexibleSpace: FlexibleSpaceBar(
        title: const Text(
          'Bài Tập Flutter',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: 20,
            letterSpacing: -0.5,
          ),
        ),
        background: Container(
          decoration: const BoxDecoration(
            gradient: LinearGradient(
              colors: [Color(0xFF667eea), Color(0xFF764ba2)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Stack(
            children: [
              Positioned(
                right: -50,
                top: -50,
                child: Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Positioned(
                left: -30,
                bottom: -30,
                child: Container(
                  width: 150,
                  height: 150,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
          ],
        ),
        child: TextField(
          onChanged: (value) {
            setState(() {
              _searchQuery = value;
            });
          },
          decoration: InputDecoration(
            hintText: 'Tìm kiếm bài tập...',
            hintStyle: TextStyle(color: Colors.grey[400]),
            prefixIcon: Icon(Icons.search, color: Colors.grey[400]),
            suffixIcon: _searchQuery.isNotEmpty
                ? IconButton(
              icon: const Icon(Icons.clear, color: Colors.grey),
              onPressed: () {
                setState(() {
                  _searchQuery = '';
                });
              },
            )
                : null,
            border: InputBorder.none,
            contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          ),
        ),
      ),
    );
  }

  Widget _buildCategoryChips() {
    return SizedBox(
      height: 50,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _categories.length,
        itemBuilder: (context, index) {
          final category = _categories[index];
          final isSelected = _selectedCategory == category;
          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: FilterChip(
              label: Text(category),
              selected: isSelected,
              onSelected: (selected) {
                setState(() {
                  _selectedCategory = category;
                });
              },
              backgroundColor: Colors.white,
              selectedColor: const Color(0xFF667eea),
              labelStyle: TextStyle(
                color: isSelected ? Colors.white : Colors.grey[700],
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.w500,
              ),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
                side: BorderSide(
                  color: isSelected ? const Color(0xFF667eea) : Colors.grey[300]!,
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildStatsCards() {
    final totalExercises = _exercises.length;
    final easyCount = _exercises.where((e) => e.difficulty == 'Dễ').length;
    final mediumCount = _exercises.where((e) => e.difficulty == 'Trung bình').length;
    final hardCount = _exercises.where((e) => e.difficulty == 'Khó').length;

    return Padding(
      padding: const EdgeInsets.all(16),
      child: Row(
        children: [
          Expanded(
            child: _buildStatCard(
              'Tổng số',
              totalExercises.toString(),
              Icons.assignment_outlined,
              const Color(0xFF667eea),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Dễ',
              easyCount.toString(),
              Icons.sentiment_satisfied_alt,
              const Color(0xFF66BB6A),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Trung bình',
              mediumCount.toString(),
              Icons.emoji_events_outlined,
              const Color(0xFFFFA726),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: _buildStatCard(
              'Khó',
              hardCount.toString(),
              Icons.local_fire_department_outlined,
              const Color(0xFFEF5350),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(String label, String value, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: color, size: 20),
          ),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: Colors.grey[600],
              fontWeight: FontWeight.w500,
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }

  Widget _buildExerciseList() {
    final exercises = _filteredExercises;

    if (exercises.isEmpty) {
      return SliverFillRemaining(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.search_off, size: 64, color: Colors.grey[400]),
              const SizedBox(height: 16),
              Text(
                'Không tìm thấy bài tập',
                style: TextStyle(
                  fontSize: 18,
                  color: Colors.grey[600],
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      );
    }

    return SliverPadding(
      padding: const EdgeInsets.all(16),
      sliver: SliverList(
        delegate: SliverChildBuilderDelegate(
              (context, index) {
            return _buildExerciseCard(exercises[index]);
          },
          childCount: exercises.length,
        ),
      ),
    );
  }

  Widget _buildExerciseCard(Exercise exercise) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 15,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            HapticFeedback.lightImpact();
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => _WrapperPage(
                  child: exercise.destination,
                  title: exercise.title,
                ),
              ),
            );
          },
          borderRadius: BorderRadius.circular(20),
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                // Icon Container
                Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      colors: [
                        exercise.color,
                        exercise.color.withOpacity(0.7),
                      ],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(16),
                    boxShadow: [
                      BoxShadow(
                        color: exercise.color.withOpacity(0.3),
                        blurRadius: 8,
                        offset: const Offset(0, 4),
                      ),
                    ],
                  ),
                  child: Icon(
                    exercise.icon,
                    color: Colors.white,
                    size: 28,
                  ),
                ),
                const SizedBox(width: 16),
                // Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              exercise.title,
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF1C1C1E),
                                letterSpacing: -0.3,
                              ),
                            ),
                          ),
                          _buildDifficultyBadge(exercise.difficulty),
                        ],
                      ),
                      const SizedBox(height: 6),
                      Text(
                        exercise.description,
                        style: TextStyle(
                          fontSize: 13,
                          color: Colors.grey[600],
                          height: 1.3,
                        ),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 4,
                        ),
                        decoration: BoxDecoration(
                          color: exercise.color.withOpacity(0.1),
                          borderRadius: BorderRadius.circular(8),
                        ),
                        child: Text(
                          exercise.category,
                          style: TextStyle(
                            fontSize: 11,
                            fontWeight: FontWeight.w600,
                            color: exercise.color,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 8),
                // Arrow Icon
                Container(
                  width: 32,
                  height: 32,
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    Icons.arrow_forward_ios,
                    size: 14,
                    color: Colors.grey[600],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildDifficultyBadge(String difficulty) {
    Color color;
    IconData icon;

    switch (difficulty) {
      case 'Dễ':
        color = const Color(0xFF66BB6A);
        icon = Icons.trending_down;
        break;
      case 'Trung bình':
        color = const Color(0xFFFFA726);
        icon = Icons.trending_flat;
        break;
      case 'Khó':
        color = const Color(0xFFEF5350);
        icon = Icons.trending_up;
        break;
      default:
        color = Colors.grey;
        icon = Icons.help_outline;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 12, color: color),
          const SizedBox(width: 4),
          Text(
            difficulty,
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w600,
              color: color,
            ),
          ),
        ],
      ),
    );
  }
}

// Exercise Model
class Exercise {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final String category;
  final String difficulty;
  final Widget destination;

  Exercise({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.category,
    required this.difficulty,
    required this.destination,
  });
}

// Wrapper để thêm nút quay lại cho các bài không có AppBar
class _WrapperPage extends StatelessWidget {
  final Widget child;
  final String title;

  const _WrapperPage({required this.child, required this.title});

  @override
  Widget build(BuildContext context) {
    if (child is Scaffold) {
      return child;
    }

    return Scaffold(
      appBar: AppBar(
        title: Text(title),
        backgroundColor: const Color(0xFF667eea),
        foregroundColor: Colors.white,
      ),
      body: child,
    );
  }
}