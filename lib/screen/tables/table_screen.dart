import 'package:flutter/material.dart';
import '../order/order_screen.dart';

class TableScreen extends StatelessWidget {
  const TableScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final tables = List.generate(30, (index) => "B.${index + 1}");

    return Scaffold(
      backgroundColor: const Color(0xfff5f5f5),

      /// MENU LEFT
      drawer: Drawer(
        width: 310,
        backgroundColor: Colors.white,

        child: Column(
          children: [

            /// HEADER
            Container(
              padding: const EdgeInsets.only(
                top: 18,
                left: 16,
                right: 16,
                bottom: 14,
              ),

              decoration: BoxDecoration(
                color: Colors.white,

                border: Border(
                  bottom: BorderSide(
                    color: Colors.grey.shade300,
                  ),
                ),
              ),

              child: Column(
                children: [

                  /// TIME
                  Row(
                    mainAxisAlignment:
                        MainAxisAlignment.spaceBetween,

                    children: [

                      const Text(
                        "08:54  Thứ 4 13 thg 5",

                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      Row(
                        children: [

                          const Icon(
                            Icons.wifi,
                            size: 18,
                          ),

                          const SizedBox(width: 8),

                          const Icon(
                            Icons.battery_5_bar,
                            size: 22,
                          ),

                          const SizedBox(width: 6),

                          const Text(
                            "46%",
                            style: TextStyle(fontSize: 16),
                          ),
                        ],
                      )
                    ],
                  ),

                  const SizedBox(height: 26),

                  /// USER
                  Row(
                    children: [

                      Container(
                        width: 64,
                        height: 64,

                        decoration: const BoxDecoration(
                          color: Color(0xfff3f3f3),
                          shape: BoxShape.circle,
                        ),
                      ),

                      const SizedBox(width: 14),

                      const Expanded(
                        child: Text(
                          "congtytnhhdichvulua...",

                          overflow: TextOverflow.ellipsis,

                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 16),

                  /// STORE + LOGOUT
                  Row(
                    children: [

                      const Text(
                        "Thường",

                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 16,
                        ),
                      ),

                      const Spacer(),

                      Container(
                        padding:
                            const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 10,
                        ),

                        decoration: BoxDecoration(
                          borderRadius:
                              BorderRadius.circular(10),

                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),

                        child: const Text(
                          "Đăng xuất",

                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      )
                    ],
                  ),

                  const SizedBox(height: 10),

                  /// LOCATION
                  const Row(
                    children: [

                      Icon(
                        Icons.location_on,
                        color: Color(0xfffd6c22),
                        size: 20,
                      ),

                      SizedBox(width: 8),

                      Text(
                        "HNI",

                        style: TextStyle(
                          color: Color(0xfffd6c22),
                          fontSize: 16,
                        ),
                      )
                    ],
                  )
                ],
              ),
            ),

            /// MENU
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,

                children: [

                  _menuItem(
                    icon: Icons.sync,
                    title: "Đồng bộ dữ liệu",
                  ),

                  _menuItem(
                    icon: Icons.shopping_cart_outlined,
                    title: "Thu ngân",
                    selected: true,
                  ),

                  _menuItem(
                    icon: Icons.bar_chart,
                    title: "Tổng quan",
                  ),

                  _menuItem(
                    icon: Icons.fact_check_outlined,
                    title: "Quản lý đơn hàng",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.grid_view_outlined,
                    title: "Phòng bàn",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.widgets_outlined,
                    title: "Hàng hóa",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.groups_outlined,
                    title: "Đối tác",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.card_giftcard_outlined,
                    title: "Khuyến mãi",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.query_stats,
                    title: "Báo cáo",
                  ),

                  _menuItem(
                    icon: Icons.calculate_outlined,
                    title: "Thuế và kế toán",
                    hasArrow: true,
                  ),

                  _menuItem(
                    icon: Icons.headset_mic_outlined,
                    title: "Hỗ trợ",
                  ),

                  const SizedBox(height: 18),

                  /// BANNER
                  Padding(
                    padding:
                        const EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: ClipRRect(
                      borderRadius:
                          BorderRadius.circular(6),

                      child: Container(
                        height: 65,
                        color: const Color(0xfffd6c22),

                        child: const Center(
                          child: Text(
                            "FRPOS BANNER",

                            style: TextStyle(
                              color: Colors.white,
                              fontWeight:
                                  FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 18),

                  const Padding(
                    padding:
                        EdgeInsets.symmetric(
                      horizontal: 16,
                    ),

                    child: Column(
                      crossAxisAlignment:
                          CrossAxisAlignment.start,

                      children: [

                        Text(
                          "Phiên bản thử nghiệm",

                          style: TextStyle(
                            fontSize: 16,
                            fontWeight:
                                FontWeight.w500,
                          ),
                        ),

                        SizedBox(height: 4),

                        Text(
                          "Cập nhật 15/05/2026",

                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 15,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            )
          ],
        ),
      ),

      /// APPBAR
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 1,

        leading: Builder(
          builder: (context) {
            return IconButton(
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },

              icon: const Icon(
                Icons.menu,
                color: Colors.black,
              ),
            );
          },
        ),

        title: const Text(
          "Thu ngân",

          style: TextStyle(
            color: Colors.black,
            fontWeight: FontWeight.w600,
          ),
        ),
      ),

      /// BODY
      body: Column(
        children: [

          /// TOP INFO
          Container(
            margin: const EdgeInsets.all(16),

            padding: const EdgeInsets.symmetric(
              horizontal: 20,
              vertical: 16,
            ),

            decoration: BoxDecoration(
              color: Colors.white,

              borderRadius: BorderRadius.circular(8),

              border: Border.all(
                color: Colors.black12,
              ),
            ),

            child: Row(
              children: [

                /// TEMP
                Expanded(
                  child: Row(
                    children: [

                      Container(
                        width: 36,
                        height: 36,

                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.attach_money,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        "Tạm tính ",

                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const Text(
                        "0",

                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      )
                    ],
                  ),
                ),

                /// USING
                Expanded(
                  child: Row(
                    children: [

                      Container(
                        width: 36,
                        height: 36,

                        decoration: const BoxDecoration(
                          color: Colors.orange,
                          shape: BoxShape.circle,
                        ),

                        child: const Icon(
                          Icons.person,
                          color: Colors.white,
                        ),
                      ),

                      const SizedBox(width: 10),

                      const Text(
                        "Đang dùng ",

                        style: TextStyle(
                          fontSize: 16,
                        ),
                      ),

                      const Text(
                        "0/30",

                        style: TextStyle(
                          color: Colors.orange,
                          fontWeight:
                              FontWeight.bold,
                          fontSize: 18,
                        ),
                      )
                    ],
                  ),
                ),

                /// FILTER
                Container(
                  width: 180,
                  height: 48,

                  decoration: BoxDecoration(
                    color: const Color(0xff3da5ff),

                    borderRadius:
                        BorderRadius.circular(8),
                  ),

                  child: const Row(
                    mainAxisAlignment:
                        MainAxisAlignment.center,

                    children: [

                      Icon(
                        Icons.local_bar,
                        color: Colors.white,
                      ),

                      SizedBox(width: 10),

                      Text(
                        "Tất cả",

                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                        ),
                      ),

                      SizedBox(width: 10),

                      Icon(
                        Icons.keyboard_arrow_down,
                        color: Colors.white,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),

          /// CATEGORY
          Container(
            margin:
                const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            height: 55,

            decoration: BoxDecoration(
              color: const Color(0xffdcdceb),

              borderRadius:
                  BorderRadius.circular(30),
            ),

            child: Row(
              children: [

                Container(
                  margin: const EdgeInsets.all(6),

                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 20,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xff4ba3ff),

                    borderRadius:
                        BorderRadius.circular(30),
                  ),

                  child: const Center(
                    child: Text(
                      "Tất cả",

                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ),

                const Padding(
                  padding: EdgeInsets.only(left: 10),

                  child: Text(
                    "Khác",

                    style: TextStyle(
                      fontSize: 18,
                    ),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 15),

          /// TITLE
          Padding(
            padding:
                const EdgeInsets.symmetric(
              horizontal: 16,
            ),

            child: Row(
              children: [

                const Icon(
                  Icons.grid_view,
                  color: Color(0xff3da5ff),
                ),

                const SizedBox(width: 10),

                const Text(
                  "KHÁC",

                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                const Spacer(),

                Container(
                  padding:
                      const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 8,
                  ),

                  decoration: BoxDecoration(
                    color: const Color(0xffe8f4ff),

                    borderRadius:
                        BorderRadius.circular(20),
                  ),

                  child: const Text(
                    "30 còn trống",

                    style: TextStyle(
                      color: Color(0xff3da5ff),
                      fontSize: 18,
                    ),
                  ),
                )
              ],
            ),
          ),

          const SizedBox(height: 15),

          /// GRID TABLE
          Expanded(
            child: Padding(
              padding:
                  const EdgeInsets.symmetric(
                horizontal: 8,
              ),

              child: GridView.builder(
                itemCount: tables.length + 1,

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 10,
                  mainAxisSpacing: 12,
                  crossAxisSpacing: 12,
                  childAspectRatio: 1.3,
                ),

                itemBuilder: (
                  context,
                  index,
                ) {

                  if (index == 0) {
                    return _tableCard(
                      context,
                      "MANG VỀ",
                    );
                  }

                  return _tableCard(
                    context,
                    tables[index - 1],
                  );
                },
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _tableCard(
    BuildContext context,
    String name,
  ) {
    return InkWell(
      borderRadius: BorderRadius.circular(10),

      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => OrderScreen(
              tableName: name,
            ),
          ),
        );
      },

      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,

          borderRadius:
              BorderRadius.circular(10),

          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.08),
              blurRadius: 4,
            )
          ],
        ),

        child: Padding(
          padding: const EdgeInsets.all(14),

          child: Column(
            crossAxisAlignment:
                CrossAxisAlignment.start,

            children: [

              Center(
                child: Text(
                  name,

                  style: const TextStyle(
                    fontSize: 22,
                    color: Color(0xff555555),
                  ),
                ),
              ),

              const Spacer(),

              const Text(
                "\$ 0",

                style: TextStyle(
                  fontSize: 20,
                  color: Color(0xff555555),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    bool selected = false,
    bool hasArrow = false,
  }) {
    return Container(
      height: 58,

      color: selected
          ? const Color(0xfff5f1f8)
          : Colors.white,

      padding:
          const EdgeInsets.symmetric(
        horizontal: 16,
      ),

      child: Row(
        children: [

          Icon(
            icon,
            size: 28,

            color: selected
                ? const Color(0xfffd6c22)
                : const Color(0xff4f4f5c),
          ),

          const SizedBox(width: 18),

          Expanded(
            child: Text(
              title,

              style: TextStyle(
                fontSize: 17,

                color: selected
                    ? const Color(0xfffd6c22)
                    : const Color(0xff4f4f5c),

                fontWeight: selected
                    ? FontWeight.w500
                    : FontWeight.normal,
              ),
            ),
          ),

          if (hasArrow)
            const Icon(
              Icons.keyboard_arrow_down,
              color: Color(0xff4f4f5c),
            )
        ],
      ),
    );
  }
}