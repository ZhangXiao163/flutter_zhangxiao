import 'dart:convert'; // 中文：用于 JSON 编码和解析 / 한국어: JSON 인코딩 및 파싱에 사용
import 'package:flutter/material.dart'; // 中文：Flutter 界面组件库 / 한국어: Flutter UI 위젯 라이브러리
import 'package:http/http.dart' as http; // 中文：用于发送网络请求 / 한국어: 네트워크 요청을 보내기 위해 사용

void main() {
  runApp(const MyApp()); // 中文：启动 Flutter 应用 / 한국어: Flutter 앱 실행
}

// 中文：这里填写你的 OpenAI API Key，不要上传到 GitHub
// 한국어: 여기에 OpenAI API Key를 입력하세요. GitHub에 올리지 마세요.
const String openAiApiKey = '여기에_API_KEY_입력';

// 中文：菜品数据模型，用来保存每个菜品的标题、图片、描述等信息
// 한국어: 음식 데이터 모델로, 각 음식의 제목, 이미지, 설명 등을 저장합니다.
class RecipeItem {
  final String title; // 中文：菜品名称 / 한국어: 음식 이름
  final String imagePath; // 中文：图片路径 / 한국어: 이미지 경로
  final String cardDescription; // 中文：首页卡片上的简短描述 / 한국어: 메인 카드에 보이는 짧은 설명
  final String detailDescription; // 中文：详情页里的详细描述 / 한국어: 상세 페이지에 보이는 설명
  final String serving; // 中文：几人份 / 한국어: 몇 인분
  final String time; // 中文：制作时间 / 한국어: 조리 시간
  final String difficulty; // 中文：难度 / 한국어: 난이도
  final String stepText; // 中文：制作步骤 / 한국어: 조리 순서

  const RecipeItem({
    required this.title,
    required this.imagePath,
    required this.cardDescription,
    required this.detailDescription,
    required this.serving,
    required this.time,
    required this.difficulty,
    required this.stepText,
  });
}

// 中文：这里统一管理四个菜品，后面想修改文字或图片，只需要改这里
// 한국어: 네 가지 음식 정보를 한 곳에서 관리합니다. 나중에 수정할 때 여기만 바꾸면 됩니다.
const List<RecipeItem> recipeItems = [
  RecipeItem(
    title: '초콜릿 케이크',
    imagePath: 'assets/cake.png',
    cardDescription: '진한 초콜릿 풍미와 부드러운 크림이 잘 어우러진 달콤한 디저트',
    detailDescription: '진한 초콜릿 맛과 부드러운 크림층이 어우러진 디저트입니다.',
    serving: '4인분',
    time: '40분',
    difficulty: '보통',
    stepText: '케이크 시트를 준비하고 초콜릿 크림을 바른 뒤 차갑게 굳혀 완성합니다.',
  ),
  RecipeItem(
    title: '아이스 커피',
    imagePath: 'assets/coffee.png',
    cardDescription: '시원하고 깔끔한 맛으로 식사 후 가볍게 즐기기 좋은 음료',
    detailDescription: '차갑게 즐기는 커피로, 깔끔한 향과 시원한 맛이 특징입니다.',
    serving: '1잔',
    time: '5분',
    difficulty: '쉬움',
    stepText: '컵에 얼음을 넣고 진하게 내린 커피를 부은 뒤 기호에 따라 우유나 시럽을 추가합니다.',
  ),
  RecipeItem(
    title: '라면',
    imagePath: 'assets/lamian.png',
    cardDescription: '쫄깃한 면과 얼큰한 국물이 어우러져 간단하게 즐기기 좋은 한 그릇',
    detailDescription: '얼큰한 국물과 쫄깃한 면발로 빠르게 만들 수 있는 따뜻한 한 끼입니다.',
    serving: '1인분',
    time: '10분',
    difficulty: '쉬움',
    stepText: '물을 끓인 뒤 면과 스프를 넣고 4~5분간 끓여 완성합니다.',
  ),
  RecipeItem(
    title: '짜장면',
    imagePath: 'assets/zhajiangmian.png',
    cardDescription: '달콤하고 짭짤한 춘장 소스가 면과 잘 어울리는 든든한 중식 면 요리',
    detailDescription: '볶은 춘장 소스와 양파, 고기가 어우러져 달콤짭짤한 맛을 내는 면 요리입니다.',
    serving: '1인분',
    time: '25분',
    difficulty: '보통',
    stepText: '면을 삶고 춘장 소스와 볶은 양파, 고기를 올려 잘 비벼 먹습니다.',
  ),
];

// 中文：应用的最外层组件，负责设置主题和首页
// 한국어: 앱의 최상위 위젯으로, 테마와 첫 화면을 설정합니다.
class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Recipe App',
      debugShowCheckedModeBanner: false, // 中文：去掉右上角 Debug 标志 / 한국어: 오른쪽 위 Debug 표시 제거
      theme: ThemeData(
        useMaterial3: true,

        // 中文：设置应用主色调为橙色系
        // 한국어: 앱의 주요 색상을 오렌지 계열로 설정합니다.
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          primary: Colors.deepOrange,
          secondary: Colors.amber,
        ),

        scaffoldBackgroundColor: Colors.grey[50], // 中文：页面背景色 / 한국어: 화면 배경색

        // 中文：统一设置顶部 AppBar 样式
        // 한국어: 상단 AppBar 스타일을 통일합니다.
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Colors.white,
          elevation: 0,
          scrolledUnderElevation: 0,
          titleTextStyle: TextStyle(
            color: Colors.black87,
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
          iconTheme: IconThemeData(color: Colors.black87),
        ),
      ),
      home: const HomePage(), // 中文：进入首页 / 한국어: 홈 화면으로 이동
    );
  }
}

// 中文：首页，包含菜品列表和 AI 推荐功能
// 한국어: 홈 화면으로, 음식 목록과 AI 추천 기능을 포함합니다.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

// 中文：首页状态类，用来管理输入框、加载状态和 AI 返回结果
// 한국어: 홈 화면의 상태 클래스로, 입력창, 로딩 상태, AI 결과를 관리합니다.
class _HomePageState extends State<HomePage> {
  final TextEditingController _controller = TextEditingController(); // 中文：获取输入框内容 / 한국어: 입력창 내용 관리
  String aiResult = ''; // 中文：保存 AI 推荐结果 / 한국어: AI 추천 결과 저장
  bool isLoading = false; // 中文：是否正在加载 / 한국어: 로딩 중인지 여부

  // 中文：调用 OpenAI API 获取韩文食谱推荐
  // 한국어: OpenAI API를 호출하여 한국어 레시피 추천을 가져옵니다.
  Future<void> getAiRecommendation() async {
    setState(() {
      isLoading = true; // 中文：开始加载 / 한국어: 로딩 시작
      aiResult = ''; // 中文：清空旧结果 / 한국어: 이전 결과 초기화
    });

    final url = Uri.parse('https://api.openai.com/v1/responses');

    final response = await http.post(
      url,
      headers: {
        'Content-Type': 'application/json',
        'Authorization': 'Bearer $openAiApiKey',
      },
      body: jsonEncode({
        'model': 'gpt-4.1-mini',

        // 中文：发送给 AI 的提示词，让 AI 按用户输入推荐食谱
        // 한국어: 사용자의 입력 조건에 맞춰 레시피를 추천하도록 AI에게 보내는 프롬프트입니다.
        'input': '사용자가 원하는 음식 조건은 "${_controller.text}"입니다. '
            '이 조건에 맞는 간단한 레시피 하나를 한국어로 추천해 주세요. '
            '음식 이름, 추천 이유, 재료, 간단한 조리 순서로 짧게 작성해 주세요.',
      }),
    );

    if (response.statusCode == 200) {
      final data = jsonDecode(response.body);

      setState(() {
        // 中文：取出 AI 返回的文字内容
        // 한국어: AI가 반환한 텍스트 내용을 가져옵니다.
        aiResult = data['output'][0]['content'][0]['text'];
      });
    } else {
      setState(() {
        // 中文：请求失败时显示错误信息
        // 한국어: 요청 실패 시 오류 메시지를 표시합니다.
        aiResult = 'AI 추천을 가져오지 못했습니다.\n${response.body}';
      });
    }

    setState(() {
      isLoading = false; // 中文：结束加载 / 한국어: 로딩 종료
    });
  }

  // 中文：点击菜品卡片后跳转到详情页
  // 한국어: 음식 카드를 누르면 상세 페이지로 이동합니다.
  void moveToRecipePage(BuildContext context, RecipeItem item) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => RecipePage(item: item),
      ),
    );
  }

  // 中文：构建首页的菜品卡片
  // 한국어: 홈 화면의 음식 카드를 만듭니다.
  Widget buildRecipeCard({
    required BuildContext context,
    required RecipeItem item,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),

        // 中文：给卡片添加轻微阴影，让界面更有层次感
        // 한국어: 카드에 은은한 그림자를 넣어 화면에 입체감을 줍니다.
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(16),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap, // 中文：点击事件 / 한국어: 클릭 이벤트
            child: Row(
              children: [
                // 中文：左侧显示菜品图片
                // 한국어: 왼쪽에 음식 이미지를 표시합니다.
                SizedBox(
                  width: 100,
                  height: 100,
                  child: Image.asset(
                    item.imagePath,
                    fit: BoxFit.cover,

                    // 中文：如果图片不存在，就显示默认图标，不会让程序崩溃
                    // 한국어: 이미지가 없으면 기본 아이콘을 표시하여 앱이 멈추지 않게 합니다.
                    errorBuilder: (context, error, stackTrace) {
                      return Container(
                        color: Colors.amber[50],
                        child: Center(
                          child: Icon(
                            Icons.restaurant_menu,
                            color: Colors.deepOrange[300],
                            size: 36,
                          ),
                        ),
                      );
                    },
                  ),
                ),

                // 中文：右侧显示菜品标题和简介
                // 한국어: 오른쪽에 음식 제목과 설명을 표시합니다.
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          item.title,
                          style: const TextStyle(
                            fontSize: 18,
                            fontWeight: FontWeight.bold,
                            color: Colors.black87,
                          ),
                        ),
                        const SizedBox(height: 6),
                        Text(
                          item.cardDescription,
                          style: TextStyle(
                            fontSize: 14,
                            color: Colors.grey[600],
                          ),
                          maxLines: 2, // 中文：最多显示两行 / 한국어: 최대 두 줄 표시
                          overflow: TextOverflow.ellipsis, // 中文：超出显示省略号 / 한국어: 넘치면 말줄임표 표시
                        ),
                      ],
                    ),
                  ),
                ),

                const Icon(Icons.chevron_right, color: Colors.grey),
                const SizedBox(width: 12),
              ],
            ),
          ),
        ),
      ),
    );
  }

  @override
  void dispose() {
    // 中文：释放输入框控制器，避免内存浪费
    // 한국어: 입력 컨트롤러를 해제하여 메모리 낭비를 방지합니다.
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('오늘의 레시피'),
      ),

      // 中文：使用 ListView，让页面内容可以上下滑动
      // 한국어: ListView를 사용하여 화면을 위아래로 스크롤할 수 있게 합니다.
      body: ListView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
        children: [
          const Text(
            '인기 레시피 골라보기',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 12),

          // 中文：循环生成四个菜品卡片
          // 한국어: 네 가지 음식 카드를 반복해서 생성합니다.
          for (final item in recipeItems)
            buildRecipeCard(
              context: context,
              item: item,
              onTap: () => moveToRecipePage(context, item),
            ),

          const SizedBox(height: 24),
          const Divider(thickness: 1, color: Color(0xFFE0E0E0)),
          const SizedBox(height: 24),

          // 中文：AI 推荐区域标题
          // 한국어: AI 추천 영역 제목
          Row(
            children: [
              Icon(Icons.auto_awesome, color: Colors.deepOrange[400]),
              const SizedBox(width: 8),
              const Text(
                '스마트 AI 레시피 추천',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),

          // 中文：输入框，用户可以输入想吃的食物条件
          // 한국어: 사용자가 원하는 음식 조건을 입력하는 입력창입니다.
          TextField(
            controller: _controller,
            decoration: InputDecoration(
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[300]!),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: Colors.grey[200]!),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Colors.deepOrange, width: 1.5),
              ),
              labelText: '원하는 음식 조건 입력',
              labelStyle: TextStyle(color: Colors.grey[600]),
              hintText: '예: 매운 음식, 다이어트 식단, 10분 완성',
              hintStyle: TextStyle(color: Colors.grey[400], fontSize: 14),
              prefixIcon: const Icon(Icons.search, color: Colors.grey),
            ),
          ),
          const SizedBox(height: 16),

          // 中文：点击按钮后请求 AI 推荐食谱
          // 한국어: 버튼을 누르면 AI 레시피 추천을 요청합니다.
          ElevatedButton.icon(
            onPressed: isLoading ? null : getAiRecommendation,
            icon: const Icon(Icons.auto_awesome, color: Colors.white),
            label: const Text(
              'AI 추천 레시피 생성',
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.deepOrange,
              padding: const EdgeInsets.symmetric(vertical: 16),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              elevation: 2,
            ),
          ),

          // 中文：加载中时显示圆形进度条
          // 한국어: 로딩 중일 때 원형 진행 표시기를 보여줍니다.
          if (isLoading) ...[
            const SizedBox(height: 32),
            const Center(child: CircularProgressIndicator()),
          ],

          // 中文：有 AI 结果时显示结果卡片
          // 한국어: AI 결과가 있을 때 결과 카드를 표시합니다.
          if (aiResult.isNotEmpty) ...[
            const SizedBox(height: 24),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: Colors.deepOrange[100]!, width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepOrange.withOpacity(0.03),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Icon(Icons.lightbulb, color: Colors.amber[600]),
                      const SizedBox(width: 6),
                      const Text(
                        'AI 추천 결과',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Colors.deepOrange,
                        ),
                      ),
                    ],
                  ),
                  const Divider(height: 24, thickness: 0.5),
                  Text(
                    aiResult,
                    style: const TextStyle(
                      fontSize: 15,
                      color: Colors.black87,
                      height: 1.6,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ],
      ),
    );
  }
}

// 中文：菜品详情页，显示大图、描述、份量、时间、难度和制作步骤
// 한국어: 음식 상세 페이지로, 큰 이미지, 설명, 인분, 시간, 난이도, 조리 순서를 보여줍니다.

// 한국어: 음식 상세 페이지로, 큰 이미지, 설명, 인분, 시간, 난이도, 조리 순서를 보여줍니다.
class RecipePage extends StatelessWidget {
  final RecipeItem item;

  const RecipePage({
    super.key,
    required this.item,
  });

  // 中文：构建详情页中“份量 / 时间 / 难度”的小图标文字
  // 한국어: 상세 페이지의 "인분 / 시간 / 난이도" 아이콘과 텍스트를 만듭니다.
  Widget buildIconLabelRow(IconData icon, String label, Color color) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 中文：给图标加浅色圆形背景，让图标更明显
        // 한국어: 아이콘에 연한 원형 배경을 넣어 더 잘 보이게 합니다.
        Container(
          width: 46,
          height: 46,
          decoration: BoxDecoration(
            color: color.withOpacity(0.12),
            shape: BoxShape.circle,
          ),
          child: Icon(icon, color: color, size: 26),
        ),
        const SizedBox(height: 8),
        Text(
          label,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
            color: Colors.black87,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // 中文：把详情页背景改成温暖的浅橙色，不再是纯白色
      // 한국어: 상세 페이지 배경을 흰색이 아닌 따뜻한 연한 오렌지색으로 변경합니다.
      backgroundColor: const Color(0xFFFFF7EF),

      appBar: AppBar(
        title: Text(item.title),
        // 中文：顶部栏也改成浅橙色，和页面背景统一
        // 한국어: 상단 바도 연한 오렌지색으로 바꿔 배경과 통일합니다.
        backgroundColor: const Color(0xFFFFF7EF),
      ),

      body: ListView(
        children: [
          // 中文：顶部菜品大图
          // 한국어: 상단 음식 큰 이미지
          Padding(
            padding: const EdgeInsets.all(20),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Image.asset(
                item.imagePath,
                height: 250,
                fit: BoxFit.cover,

                // 中文：图片路径错误时显示提示
                // 한국어: 이미지 경로가 잘못되었을 때 안내 문구 표시
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    height: 250,
                    color: const Color(0xFFFFE7D6),
                    child: Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.broken_image, size: 50, color: Colors.orange[300]),
                          const SizedBox(height: 8),
                          Text(
                            '未找到图片: ${item.imagePath}',
                            style: TextStyle(color: Colors.orange[400]),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // 中文：菜品标题和详细描述
          // 한국어: 음식 제목과 상세 설명
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.title,
                  style: const TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  item.detailDescription,
                  style: const TextStyle(
                    fontSize: 16,
                    color: Color(0xFF6F6258),
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

          // 中文：份量、时间、难度信息区域，背景改成浅橙渐变
          // 한국어: 인분, 시간, 난이도 정보 영역의 배경을 연한 오렌지 그라데이션으로 변경합니다.
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Container(
              padding: const EdgeInsets.symmetric(vertical: 18),
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFFFFDF8),
                    Color(0xFFFFE9D8),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(18),
                border: Border.all(color: Color(0xFFFFD7BD), width: 1),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepOrange.withOpacity(0.08),
                    blurRadius: 14,
                    offset: const Offset(0, 6),
                  ),
                ],
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  // 中文：把“人数”图标改成餐盘图标
                  // 한국어: "인분" 아이콘을 접시 아이콘으로 변경합니다.
                  buildIconLabelRow(
                    Icons.restaurant_menu_rounded,
                    item.serving,
                    const Color(0xFFE76F51),
                  ),
                  Container(width: 1, height: 42, color: const Color(0xFFFFD7BD)),

                  // 中文：把“时间”图标改成计时器图标
                  // 한국어: "시간" 아이콘을 타이머 아이콘으로 변경합니다.
                  buildIconLabelRow(
                    Icons.timer_rounded,
                    item.time,
                    const Color(0xFF2A9D8F),
                  ),
                  Container(width: 1, height: 42, color: const Color(0xFFFFD7BD)),

                  // 中文：把“难度”图标改成火焰图标
                  // 한국어: "난이도" 아이콘을 불꽃 아이콘으로 변경합니다.
                  buildIconLabelRow(
                    Icons.local_fire_department_rounded,
                    item.difficulty,
                    const Color(0xFFF4A261),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(height: 32),

          // 中文：制作步骤区域
          // 한국어: 조리 순서 영역
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 24),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  '조리 순서',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF2B2B2B),
                  ),
                ),
                const SizedBox(height: 16),

                // 中文：步骤内容卡片，背景改成更明显的奶油色
                // 한국어: 조리 순서 카드의 배경을 더 부드러운 크림색으로 변경합니다.
                Container(
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1E6),
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(color: const Color(0xFFFFD7BD), width: 1),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.deepOrange.withOpacity(0.06),
                        blurRadius: 12,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 中文：步骤编号圆圈
                      // 한국어: 단계 번호 원형 표시
                      Container(
                        width: 34,
                        height: 34,
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(
                          color: Color(0xFFFF6B35),
                          shape: BoxShape.circle,
                        ),
                        child: const Text(
                          '1',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      const SizedBox(width: 16),

                      // 中文：步骤文字
                      // 한국어: 조리 순서 텍스트
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsets.only(top: 4),
                          child: Text(
                            item.stepText,
                            style: const TextStyle(
                              fontSize: 16,
                              color: Color(0xFF3A332F),
                              height: 1.5,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 40),
        ],
      ),
    );
  }
}