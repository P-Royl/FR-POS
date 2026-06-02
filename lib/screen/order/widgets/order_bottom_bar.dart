import 'package:flutter/material.dart';

class OrderBottomBar extends StatelessWidget {
  const OrderBottomBar({super.key});

  @override
  Widget build(BuildContext context) {

    return Container(
      height: 120,

      decoration: const BoxDecoration(
        color: Colors.white,

        border: Border(
          top: BorderSide(
            color: Colors.orange,
          ),
        ),
      ),

      child: Column(
        children: [

          Expanded(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                  horizontal: 20),

              child: Row(
                children: [

                  const Text(
                    "Tổng thành tiền",

                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                    ),
                  ),

                  const SizedBox(width: 12),

                  CircleAvatar(
                    backgroundColor:
                        Colors.grey.shade200,

                    child: const Text("3"),
                  ),

                  const Spacer(),

                  const Text(
                    "315.000",

                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),

          Container(
            height: 70,
            color: Colors.orange,

            child: Row(
              children: [

                const SizedBox(width: 20),

                const Icon(Icons.menu,
                    color: Colors.white),

                const VerticalDivider(
                  color: Colors.white,
                ),

                Expanded(
                  child: Center(
                    child: TextButton(
                      onPressed: () {},

                      child: const Text(
                        "BÁO CHẾ BIẾN",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),

                const VerticalDivider(
                  color: Colors.white,
                ),

                Expanded(
                  child: Center(
                    child: TextButton(
                      onPressed: () {},

                      child: const Text(
                        "THANH TOÁN",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          )
        ],
      ),
    );
  }
}