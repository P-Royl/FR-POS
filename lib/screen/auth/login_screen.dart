import 'package:flutter/material.dart';
import '../tables/table_screen.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff6f6f6),

      body: SafeArea(
        child: Row(
          children: [

            /// LEFT SIDE
            Expanded(
              flex: 6,

              child: Padding(
                padding: const EdgeInsets.only(
                  left: 70,
                  right: 40,
                ),

                child: Column(
                  children: [

                    /// TOP PHONE
                    Align(
                      alignment: Alignment.topLeft,

                      child: Container(
                        margin: const EdgeInsets.only(top: 18),

                        padding: const EdgeInsets.symmetric(
                          horizontal: 18,
                          vertical: 8,
                        ),

                        decoration: BoxDecoration(
                          color: const Color(0xffcfe8ff),
                          borderRadius: BorderRadius.circular(30),
                        ),

                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [

                            Icon(
                              Icons.phone,
                              size: 18,
                              color: Color(0xff1357a6),
                            ),

                            SizedBox(width: 8),

                            Text(
                              "1900 4515",
                              style: TextStyle(
                                color: Color(0xff1357a6),
                                fontSize: 22,
                                fontWeight: FontWeight.bold,
                              ),
                            )
                          ],
                        ),
                      ),
                    ),

                    const Spacer(),

                    /// LOGO
                    Image.asset(
                      "assets/images/logo.png",
                      width: 300,
                      fit: BoxFit.contain,
                    ),

                    const SizedBox(height: 40),

                    /// VIDEO
                    Container(
                      width: 760,
                      height: 430,

                      decoration: BoxDecoration(
                        color: Colors.black,
                        borderRadius: BorderRadius.circular(2),
                      ),

                      child: Stack(
                        alignment: Alignment.center,
                        children: [

                          Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                colors: [
                                  Colors.black,
                                  Colors.grey.shade900,
                                ],
                              ),
                            ),
                          ),

                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [

                              Container(
                                width: 86,
                                height: 86,

                                decoration: const BoxDecoration(
                                  color: Colors.white24,
                                  shape: BoxShape.circle,
                                ),

                                child: const Icon(
                                  Icons.play_arrow,
                                  color: Colors.white,
                                  size: 56,
                                ),
                              ),

                              const SizedBox(height: 28),

                              const Text(
                                "FRPOS DEMO VIDEO",
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.w600,
                                ),
                              )
                            ],
                          )
                        ],
                      ),
                    ),

                    const Spacer(),
                  ],
                ),
              ),
            ),

            /// RIGHT SIDE
            Expanded(
              flex: 4,

              child: Center(
                child: SizedBox(
                  width: 520,

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,

                    children: [

                      /// STORE CODE
                      const Text(
                        "Mã cửa hàng",
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff4b4b4b),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        height: 74,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),

                          border: Border.all(
                            color: const Color(0xffdddddd),
                          ),
                        ),

                        child: Row(
                          children: [

                            const SizedBox(width: 16),

                            const Expanded(
                              child: TextField(
                                decoration: InputDecoration(
                                  border: InputBorder.none,
                                  hintText: "congtytnhhdichvuluachin",

                                  hintStyle: TextStyle(
                                    fontSize: 22,
                                    color: Colors.black87,
                                  ),
                                ),

                                style: TextStyle(
                                  fontSize: 22,
                                ),
                              ),
                            ),

                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                              ),

                              child: const Text(
                                ".frpos.vn",
                                style: TextStyle(
                                  color: Color(0xff1357a6),
                                  fontSize: 22,
                                ),
                              ),
                            )
                          ],
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// USERNAME
                      const Text(
                        "Tên đăng nhập",
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff4b4b4b),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        height: 74,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),

                          border: Border.all(
                            color: const Color(0xffdddddd),
                          ),
                        ),

                        child: const TextField(
                          style: TextStyle(fontSize: 22),

                          decoration: InputDecoration(
                            border: InputBorder.none,

                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 20,
                            ),

                            hintText: "Tên đăng nhập",

                            hintStyle: TextStyle(
                              fontSize: 22,
                              color: Color(0xffb4b4b4),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      /// PASSWORD
                      const Text(
                        "Mật khẩu",
                        style: TextStyle(
                          fontSize: 22,
                          color: Color(0xff4b4b4b),
                        ),
                      ),

                      const SizedBox(height: 12),

                      Container(
                        height: 74,

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(6),

                          border: Border.all(
                            color: const Color(0xffdddddd),
                          ),
                        ),

                        child: const TextField(
                          obscureText: true,

                          style: TextStyle(fontSize: 22),

                          decoration: InputDecoration(
                            border: InputBorder.none,

                            contentPadding: EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 20,
                            ),

                            hintText: "Mật khẩu",

                            hintStyle: TextStyle(
                              fontSize: 22,
                              color: Color(0xffb4b4b4),
                            ),

                            suffixIcon: Icon(
                              Icons.visibility_off_outlined,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 40),

                      /// THU NGAN BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 82,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xffff6b21),

                            elevation: 0,

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),

                          onPressed: () {},

                          child: const Text(
                            "Thu Ngân",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 24),

                      /// ORDER BUTTON
                      SizedBox(
                        width: double.infinity,
                        height: 82,

                        child: OutlinedButton(
                          style: OutlinedButton.styleFrom(
                            side: const BorderSide(
                              color: Color(0xffff6b21),
                            ),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(6),
                            ),
                          ),

                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (_) => const TableScreen(),
                              ),
                            );
                          },

                          child: const Text(
                            "Nhân Viên Order",
                            style: TextStyle(
                              color: Color(0xffff6b21),
                              fontSize: 30,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}