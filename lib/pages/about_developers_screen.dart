import 'package:flutter/material.dart';

class AboutDevelopersScreen extends StatelessWidget {
  const AboutDevelopersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F6FA),
      appBar: AppBar(
        title: const Text('About the Developers'),
        backgroundColor: const Color(0xFFF6F6FA),
        foregroundColor: const Color(0xFF17182E),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            // Header
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [const Color(0xFF17182E), const Color(0xFF7628D7)],
                ),
                borderRadius: BorderRadius.circular(26),
              ),
              child: const Column(
                children: [
                  Icon(Icons.code, size: 48, color: Colors.white),
                  SizedBox(height: 16),
                  Text(
                    'Meet the Developers',
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'The creative minds behind SmartCommerce',
                    style: TextStyle(fontSize: 14, color: Colors.white70),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Developer 1
            _buildDeveloperCard(
              context,
              name: 'Eric Jae Maano',
              role: 'Lead Developer & UI/UX Designer',
              studentId: 'MAD3C',
              email: 'maano.ericjae@marsu.edu.ph',
              bio:
                  'A passionate Information Technology student specializing in mobile application development. '
                  'Proficient in Flutter, Dart, and modern UI/UX design principles. Led the architecture '
                  'and implementation of the SmartCommerce application with focus on responsive design and '
                  'user experience.',
              skills: ['Flutter', 'Dart', 'UI/UX Design', 'Firebase'],
              avatarColor: const Color(0xFF7628D7),
              initials: 'EM',
              githubUrl: 'https://github.com/yangyang-cpu',
              linkedUrl: 'https://linkedin.com/in/dyankrisnakenpaz',
              facebookUrl: 'https://www.facebook.com/dyankrishna.paz',
            ),
            const SizedBox(height: 24),
            // Developer 2
            _buildDeveloperCard(
              context,
              name: 'Dyan krisna Ken Paz',
              role: 'Backend Developer  ',
              studentId: 'MAD3C',
              email: 'paz.dyankrisnaken@marsu.edu.ph',
              bio:
                  'A dedicated backend developer focused on creating efficient and scalable systems. Brings expertise in data structures, algorithms, and system architecture to ensure optimal application performance.',
              skills: [
                'Data Structures',
                'Algorithms',
                'System Design',
                'Testing',
              ],
              avatarColor: Colors.teal.shade700,
              initials: 'DK',
              githubUrl: 'https://github.com/yangyang-cpu',
              linkedUrl: 'https://linkedin.com/in/partnerdev',
              facebookUrl: 'https://facebook.com/partnerdev',
            ),
            const SizedBox(height: 24),
            // Developer 3
            _buildDeveloperCard(
              context,
              name: 'Mel Joy Mendeja',
              role: 'System Architect',
              studentId: 'MAD3C',
              email: 'mendeja.meljoy@marsu.edu.ph',
              bio:
                  'A dedicated backend developer focused on creating efficient and scalable systems. Brings expertise in data structures, algorithms, and system architecture to ensure optimal application performance.',
              skills: [
                'Data Structures',
                'Algorithms',
                'System Design',
                'Testing',
              ],
              avatarColor: Colors.teal.shade700,
              initials: 'LR',
              githubUrl: 'https://github.com/yangyang-cpu',
              linkedUrl: 'https://linkedin.com/in/partnerdev',
              facebookUrl: 'https://facebook.com/partnerdev',
            ),
            const SizedBox(height: 24),
            // Developer 4
            _buildDeveloperCard(
              context,
              name: 'Charlie Matining',
              role: 'Quality Assurance & Testing',
              studentId: 'MAD3C',
              email: 'matining.charlie@marsu.edu.ph',
              bio:
                  'A meticulous Quality Assurance specialist dedicated to ensuring the highest standards of software quality. Skilled in testing methodologies, bug tracking, and performance evaluation to deliver a seamless user experience.',
              skills: [
                'Testing Methodologies',
                'Bug Tracking',
                'Performance Evaluation',
                'User Experience',
              ],
              avatarColor: Colors.orange.shade700,
              initials: 'CM',
              githubUrl: 'https://github.com/charlie-matining',
              linkedUrl: 'https://linkedin.com/in/charlie-matining',
              facebookUrl: 'https://facebook.com/charlie.matining',
            ),
            const SizedBox(height: 24),
            // Developer 5
            _buildDeveloperCard(
              context,
              name: 'Maria Amanda Son ',
              role: 'Database Administrator',
              studentId: 'MAD3C',
              email: 'son.mariaamanda@marsu.edu.ph',
              bio:
                  'A skilled Database Administrator with a strong background in database management, optimization, and security. Ensures data integrity and efficient access to support the application\'s backend operations.',
              skills: [
                'Database Management',
                'SQL Optimization',
                'Data Security',
                'Backup & Recovery',  
            ],
              avatarColor: Colors.purple.shade700,
              initials: 'MS',
              githubUrl: 'https://github.com/mariaamanda-son',
              linkedUrl: 'https://linkedin.com/in/mariaamanda-son',
              facebookUrl: 'https://facebook.com/mariaamanda.son',  

            ),
            const SizedBox(height: 32),
            // Project Info
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey.shade100,
                borderRadius: BorderRadius.circular(12),
              ),
              child: Column(
                children: [
                  const Text(
                    'Project Information',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  _buildInfoRow('Course', 'Mobile Application Development'),
                  _buildInfoRow('Subject Code', 'MAD3C'),
                  _buildInfoRow('Project Type', 'Final Project'),
                  _buildInfoRow('Academic Year', '2026-2027'),
                  _buildInfoRow('Institution', 'Academic Institution'),
                ],
              ),
            ),
            const SizedBox(height: 32),
            // Acknowledgments
            const Text(
              'Acknowledgments',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            Text(
              'We would like to express our gratitude to our professors and mentors who guided us throughout this project. Their expertise and support were invaluable in bringing SmartCommerce to life.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade600,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 32),
            // Social Links Header
            const Text(
              'Connect With Us',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            // Social Links
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildSocialButton(
                  icon: Icons.email,
                  color: Colors.red.shade600,
                  onTap: () {
                    _showComingSoon(context);
                  },
                ),
                const SizedBox(width: 16),
                _buildSocialButton(
                  icon: Icons.code,
                  color: Colors.black87,
                  onTap: () {
                    _showComingSoon(context);
                  },
                ),
                const SizedBox(width: 16),
                _buildSocialButton(
                  icon: Icons.business,
                  color: const Color(0xFF7628D7),
                  onTap: () {
                    _showComingSoon(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 32),
            // Quote
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border(
                  left: BorderSide(color: const Color(0xFF7628D7), width: 4),
                ),
              ),
              child: const Column(
                children: [
                  Text(
                    '"The only way to do great work is to love what you do."',
                    style: TextStyle(
                      fontSize: 16,
                      fontStyle: FontStyle.italic,
                      color: Colors.grey,
                    ),
                    textAlign: TextAlign.center,
                  ),
                  SizedBox(height: 8),
                  Text(
                    '- Steve Jobs',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            // Copyright
            Text(
              'Developed with ❤️ using Flutter',
              style: TextStyle(fontSize: 12, color: Colors.grey.shade500),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDeveloperCard(
    BuildContext context, {
    required String name,
    required String role,
    required String studentId,
    required String email,
    required String bio,
    required List<String> skills,
    required Color avatarColor,
    required String initials,
    String? githubUrl,
    String? linkedUrl,
    String? facebookUrl,
  }) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            // Avatar
            Container(
              width: 100,
              height: 100,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [avatarColor, avatarColor.withAlpha(178)],
                ),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: avatarColor.withAlpha(76),
                    blurRadius: 10,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  initials,
                  style: const TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            // Name
            Text(
              name,
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 4),
            // Role
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: avatarColor.withAlpha(25),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                role,
                style: TextStyle(
                  color: avatarColor,
                  fontWeight: FontWeight.w600,
                  fontSize: 12,
                ),
              ),
            ),
            const SizedBox(height: 12),
            // Student ID & Email
            Text(
              'Student ID: $studentId',
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const SizedBox(height: 4),
            Text(
              email,
              style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
            ),
            const Divider(height: 24),
            // Bio
            Text(
              bio,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 14,
                color: Colors.grey.shade700,
                height: 1.5,
              ),
            ),
            const SizedBox(height: 16),
            // Skills
            Wrap(
              spacing: 8,
              runSpacing: 8,
              alignment: WrapAlignment.center,
              children: skills.map((skill) {
                return Chip(
                  label: Text(skill, style: const TextStyle(fontSize: 11)),
                  backgroundColor: Colors.grey.shade200,
                  padding: EdgeInsets.zero,
                );
              }).toList(),
            ),
            const SizedBox(height: 16),
            // Social Links Row
            if (githubUrl != null || linkedUrl != null || facebookUrl != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  if (githubUrl != null)
                    _buildSocialButton(
                      icon: Icons.code,
                      color: Colors.black87,
                      onTap: () => _launchUrl(context, githubUrl, 'GitHub'),
                    ),
                  if (githubUrl != null &&
                      (linkedUrl != null || facebookUrl != null))
                    const SizedBox(width: 12),
                  if (linkedUrl != null)
                    _buildSocialButton(
                      icon: Icons.business,
                      color: const Color(0xFF7628D7),
                      onTap: () => _launchUrl(context, linkedUrl, 'LinkedIn'),
                    ),
                  if (linkedUrl != null && facebookUrl != null)
                    const SizedBox(width: 12),
                  if (facebookUrl != null)
                    _buildSocialButton(
                      icon: Icons.facebook,
                      color: const Color(0xFF7628D7),
                      onTap: () => _launchUrl(context, facebookUrl, 'Facebook'),
                    ),
                ],
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            '$label: ',
            style: TextStyle(fontSize: 14, color: Colors.grey.shade600),
          ),
          Text(
            value,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
          ),
        ],
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(30),
      child: Container(
        width: 50,
        height: 50,
        decoration: BoxDecoration(
          color: color.withAlpha(25),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: color, size: 24),
      ),
    );
  }

  void _showComingSoon(BuildContext context) {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Social link coming soon!'),
        duration: Duration(seconds: 2),
      ),
    );
  }

  void _launchUrl(BuildContext context, String url, String platform) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('Opening $platform profile...'),
        duration: const Duration(seconds: 2),
      ),
    );
  }
}
