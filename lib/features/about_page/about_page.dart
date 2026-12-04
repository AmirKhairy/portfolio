import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:font_awesome_flutter/font_awesome_flutter.dart';

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.symmetric(
          vertical: 40, horizontal: 20), 
      child: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 900), 
          child: AnimationLimiter(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: AnimationConfiguration.toStaggeredList(
                duration: const Duration(milliseconds: 900),
                delay: const Duration(milliseconds: 200),
                childAnimationBuilder: (widget) => SlideAnimation(
                  verticalOffset: 50.0,
                  child: FadeInAnimation(child: widget),
                ),
                children: [
                  // About Section
                  Text(
                    'About',
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Flutter and Dart Developer with a B.Sc. in Computer Science and 1+ year of professional experience shipping production Android and iOS apps. Published 4 apps on the App Store and Google Play. Strong in Flutter, BLoC/Cubit, Clean Architecture, Firebase, RESTful APIs, UI/UX and responsive design, and real-time features with SignalR.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 50),
                  // Info Section
                  LayoutBuilder(
                    builder: (context, constraints) {
                      bool isMobile = constraints.maxWidth < 600;
                      return Flex(
                        direction: isMobile ? Axis.vertical : Axis.horizontal,
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            flex: isMobile ? 0 : 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text('Flutter Developer',
                                    style: TextStyle(
                                      fontSize: 20,
                                      color: Colors.white,
                                    )),
                                SizedBox(height: 10),
                                InfoRow(title: 'Location: Cairo, Egypt'),
                                InfoRow(title: 'Phone: +20 103 207 8026'),
                                InfoRow(title: 'Email: amirkhairy903@gmail.com'),
                              ],
                            ),
                          ),
                          SizedBox(
                              width: isMobile ? 0 : 50,
                              height: isMobile ? 30 : 0),
                          Expanded(
                            flex: isMobile ? 0 : 1,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                SizedBox(height: 80),
                                InfoRow(title: 'Degree: B.Sc. Computer Science'),
                                InfoRow(title: 'University: Tanta University'),
                                InfoRow(title: 'GPA: 3.44 / 4.0'),
                                InfoRow(title: 'Languages: Arabic (Native), English (Professional)'),
                              ],
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                  const SizedBox(height: 50),
                  // Skills Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Row(
                      children: [
                        Text(
                          'SKILLS',
                          style: TextStyle(
                            fontSize: 20,
                            color: const Color.fromARGB(255, 102, 102, 102),
                          ),
                        ),
                        Text(
                          '   _________________',
                          style: TextStyle(
                            color: const Color.fromARGB(255, 50, 119, 179),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                        horizontal: 10, vertical: 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: const [
                        Text(
                          'My SKILLS',
                          style: TextStyle(
                            fontSize: 30,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 10),
                    child: Wrap(
                      spacing: 20,
                      runSpacing: 10,
                      children: [
                        _buildSkillChip('Flutter'),
                        _buildSkillChip('Dart'),
                        _buildSkillChip('BLoC, Cubit, GetX, Riverpod'),
                        _buildSkillChip('Clean Architecture, MVVM'),
                        _buildSkillChip('REST APIs, Dio, JWT'),
                        _buildSkillChip('Firebase, Supabase, SignalR'),
                        _buildSkillChip('SQLite, Hive, Repository Pattern'),
                        _buildSkillChip('Responsive UI, Localization, Theming'),
                        _buildSkillChip('Notifications, Deep Links, Google Sign-In'),
                        _buildSkillChip('Git, GitHub, CI/CD, Jira, Postman'),
                        _buildSkillChip('Figma, Unit Testing, AI-assisted Development'),
                      ],
                    ),
                  ),
                  const SizedBox(height: 30),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSkillChip(String skill) {
    return Chip(
      label: Text(
        skill,
        style: const TextStyle(color: Colors.white),
      ),
      backgroundColor: const Color.fromARGB(255, 61, 144, 215),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
    );
  }
}

class InfoRow extends StatelessWidget {
  const InfoRow({super.key, required this.title});
  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 5),
      child: Row(
        children: [
          FaIcon(
            size: 15,
            FontAwesomeIcons.arrowRight,
            color: const Color.fromARGB(255, 61, 144, 215),
          ),
          const SizedBox(width: 5),
          Text(
            title,
            style: const TextStyle(fontSize: 15, color: Colors.white),
          ),
        ],
      ),
    );
  }
}
