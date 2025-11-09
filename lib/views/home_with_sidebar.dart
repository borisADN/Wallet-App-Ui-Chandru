import 'package:application/views/welcome_page.dart';
import 'package:flutter/material.dart';

class HomeWithSidebar extends StatelessWidget {
  const HomeWithSidebar({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeWithSidebarPage(),
    );
  }
}

class HomeWithSidebarPage extends StatefulWidget {
  const HomeWithSidebarPage({super.key});

  @override
  State<HomeWithSidebarPage> createState() => _HomeWithSidebarPageState();
}

class _HomeWithSidebarPageState extends State<HomeWithSidebarPage>
    with TickerProviderStateMixin {
  bool sideBarActive = false;
  late AnimationController rotationController;
  late Animation<double> rotationAnimation;

  @override
  void initState() {
    super.initState();
    rotationController = AnimationController(
      duration: const Duration(milliseconds: 200),
      vsync: this,
    );

    rotationAnimation = Tween<double>(begin: 0.0, end: -0.05).animate(
      CurvedAnimation(parent: rotationController, curve: Curves.easeInOut),
    );
  }

  @override
  void dispose() {
    rotationController.dispose();
    super.dispose();
  }

  void openSideBar() {
    setState(() {
      sideBarActive = true;
      rotationController.forward();
    });
  }

  void closeSideBar() {
    setState(() {
      sideBarActive = false;
      rotationController.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final screen = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: const Color(0xfff1f3f6),
      body: Stack(
        children: [
          // --- SIDEBAR ---
          Column(
            children: [
              // --- Header ---
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    height: 150,
                    width: screen.width * 0.6,
                    decoration: const BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomRight: Radius.circular(60),
                      ),
                      color: Colors.white,
                    ),
                    child: Center(
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: 50,
                            height: 50,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xfff1f3f6),
                              image: DecorationImage(
                                image: AssetImage(
                                  'assets/images/my_profile.jpg',
                                ),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          const Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                "Boris Johnson",
                                style: TextStyle(
                                  fontSize: 19,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                              Text(
                                "Lome Togo",
                                style: TextStyle(
                                  fontSize: 13,
                                  fontWeight: FontWeight.w400,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),

              // --- Menu ---
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    navigatorTitle("Home", true),
                    navigatorTitle("Profile", false),
                    navigatorTitle("Accounts", false),
                    navigatorTitle("Transactions", false),
                    navigatorTitle("Stats", false),
                    navigatorTitle("Settings", false),
                    navigatorTitle("Help", false),
                  ],
                ),
              ),

              // --- Footer ---
              Container(
                padding: const EdgeInsets.all(20),
                child: Row(
                  children: const [
                    Icon(Icons.power_settings_new, size: 30),
                    SizedBox(width: 10),
                    Text(
                      "Logout",
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                alignment: Alignment.bottomLeft,
                padding: const EdgeInsets.all(20),
                child: const Text(
                  "Ver 2.0.1",
                  style: TextStyle(color: Colors.grey),
                ),
              ),
            ],
          ),

          // --- MAIN CONTENT ANIMÉ ---
          AnimatedPositioned(
            duration: const Duration(milliseconds: 300),
            left: sideBarActive ? screen.width * 0.6 : 0,
            top: sideBarActive ? screen.height * 0.2 : 0,
            child: RotationTransition(
              turns: rotationAnimation,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                height: sideBarActive
                    ? screen.height * 0.8
                    : screen.height * 1.0,
                width: sideBarActive ? screen.width * 0.85 : screen.width * 1.0,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(sideBarActive ? 40 : 0),
                  color: Colors.white,
                  boxShadow: [
                    if (sideBarActive)
                      BoxShadow(
                        blurRadius: 20,
                        spreadRadius: 5,
                        color: Colors.black.withOpacity(0.2),
                      ),
                  ],
                ),
                child: GestureDetector(
                  onTap: closeSideBar,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(sideBarActive ? 40 : 0),
                    child: WelcomePage(),
                  ),
                ),
              ),
            ),
          ),

          // --- ICONES OUVERTURE / FERMETURE ---
          Positioned(
            right: 0,
            top: 40,
            child: sideBarActive
                ? IconButton(
                    padding: const EdgeInsets.all(30),
                    onPressed: closeSideBar,
                    icon: const Icon(
                      Icons.close,
                      color: Colors.black,
                      size: 30,
                    ),
                  )
                : InkWell(
                    onTap: openSideBar,
                    child: Container(
                      margin: const EdgeInsets.all(17),
                      height: 30,
                      width: 30,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage('assets/images/menu.png'),
                        ),
                      ),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Row navigatorTitle(String name, bool isSelected) {
    return Row(
      children: [
        Container(
          width: 5,
          height: 60,
          color: isSelected ? const Color(0xffffac30) : Colors.transparent,
        ),
        const SizedBox(width: 10, height: 60),
        Text(
          name,
          style: TextStyle(
            fontSize: 16,
            fontWeight: isSelected ? FontWeight.w700 : FontWeight.w400,
          ),
        ),
      ],
    );
  }
}
