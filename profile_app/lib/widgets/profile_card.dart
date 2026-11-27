import 'package:flutter/material.dart';

class ProfileCard extends StatefulWidget {
  const ProfileCard({super.key});

  @override
  State<ProfileCard> createState() => _ProfileCardState();
}

class _ProfileCardState extends State<ProfileCard> {
  bool isExpanded = false;
  bool isFollowing = false;

  void toggleProfile() {
    setState(() {
      isExpanded = !isExpanded;
    });
  }

  void toggleFollow() {
    setState(() {
      isFollowing = !isFollowing;
    });
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: const Duration(milliseconds: 400),
      curve: Curves.easeInOut,
      width: double.infinity,
      padding: const EdgeInsets.all(28),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: Colors.deepPurple.withOpacity(0.12),
            blurRadius: 25,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // --------------------------------------------------
          // Profile Image
          // --------------------------------------------------
          GestureDetector(
            onTap: toggleProfile,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 500),
              curve: Curves.easeInOutBack,
              width: isExpanded ? 190 : 140,
              height: isExpanded ? 190 : 140,
              padding: const EdgeInsets.all(5),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isExpanded
                      ? Colors.deepPurple
                      : Colors.grey.shade300,
                  width: isExpanded ? 6 : 3,
                ),
              ),
              child: ClipOval(
                child: Image.asset(
                  'assets/images/profile.jpg',
                  fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) {
                    return Container(
                      color: Colors.deepPurple.shade100,
                      child: const Icon(
                        Icons.person,
                        size: 75,
                        color: Colors.deepPurple,
                      ),
                    );
                  },
                ),
              ),
            ),
          ),

          const SizedBox(height: 22),

          // --------------------------------------------------
          // Name
          // --------------------------------------------------
          const Text(
            'Lokkyy',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF29233D),
            ),
          ),

          const SizedBox(height: 6),

          // --------------------------------------------------
          // Designation
          // --------------------------------------------------
          Text(
            'Flutter Developer',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16,
              color: Colors.grey.shade600,
              fontWeight: FontWeight.w500,
            ),
          ),

          const SizedBox(height: 22),

          // --------------------------------------------------
          // Additional Details
          // --------------------------------------------------
          AnimatedSize(
            duration: const Duration(milliseconds: 400),
            curve: Curves.easeInOut,
            child: isExpanded
                ? Column(
                    children: [
                      _buildDetailRow(
                        Icons.email_outlined,
                        'Email',
                        'lokky@gmail.com',
                      ),

                      const SizedBox(height: 12),

                      _buildDetailRow(
                        Icons.phone_outlined,
                        'Phone',
                        '+91 8126789089',
                      ),

                      const SizedBox(height: 22),
                    ],
                  )
                : const SizedBox.shrink(),
          ),

          // --------------------------------------------------
          // Follow Button
          // --------------------------------------------------
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: isFollowing ? 150 : 130,
            height: 50,
            child: ElevatedButton(
              onPressed: toggleFollow,
              style: ElevatedButton.styleFrom(
                backgroundColor: isFollowing
                    ? Colors.deepPurple.shade100
                    : Colors.deepPurple,
                foregroundColor: isFollowing
                    ? Colors.deepPurple
                    : Colors.white,
                elevation: 0,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(25),
                ),
              ),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                transitionBuilder: (child, animation) {
                  return ScaleTransition(
                    scale: animation,
                    child: child,
                  );
                },
                child: Row(
                  key: ValueKey(isFollowing),
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      isFollowing
                          ? Icons.check
                          : Icons.person_add_alt_1,
                      size: 19,
                    ),
                    const SizedBox(width: 8),
                    Text(
                      isFollowing ? 'Following' : 'Follow',
                      style: const TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),

          const SizedBox(height: 14),

          // --------------------------------------------------
          // Instruction
          // --------------------------------------------------
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 300),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8),
              child: Text(
                isExpanded
                    ? 'Tap the profile image to collapse'
                    : 'Tap the profile image for more details',
                key: ValueKey(isExpanded),
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 13,
                  color: Colors.grey.shade500,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // --------------------------------------------------
  // Detail Row
  // --------------------------------------------------
  Widget _buildDetailRow(
    IconData icon,
    String title,
    String value,
  ) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        horizontal: 16,
        vertical: 13,
      ),
      decoration: BoxDecoration(
        color: Colors.deepPurple.shade50,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Icon
          Container(
            padding: const EdgeInsets.all(9),
            decoration: BoxDecoration(
              color: Colors.deepPurple.shade100,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              color: Colors.deepPurple,
              size: 20,
            ),
          ),

          const SizedBox(width: 14),

          // Text section
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),

                const SizedBox(height: 2),

                Text(
                  value,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFF29233D),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}