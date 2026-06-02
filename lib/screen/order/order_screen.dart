import 'package:flutter/material.dart';
import '../order/payment_screen.dart';

class OrderScreen extends StatelessWidget {
  final String tableName;

  const OrderScreen({
    super.key,
    required this.tableName,
  });

  @override
  Widget build(BuildContext context) {
    final categories = [
      "TẤT CẢ",
      "ĐỒ UỐNG",
      "Món Thêm",
      "Ăn Nhẹ",
      "Lẩu",
      "Cơm Trưa",
      "Rau Củ",
      "Gà",
      "Khăn lạnh",
      "Phụ Thu",
    ];

    final products = List.generate(
      32,
      (index) => {
        "name": "CƠM GÀ XÀO L...",
        "price": "65,000/PHẦN",
      },
    );

    return Scaffold(
      backgroundColor: const Color(0xfff3f3f3),

      body: SafeArea(
        child: Row(
          children: [

            /// LEFT CATEGORY
            Container(
              width: 210,
              color: Colors.white,

              child: ListView.builder(
                itemCount: categories.length,

                itemBuilder: (context, index) {
                  final isSelected = index == 0;

                  return Container(
                    height: 100,

                    decoration: BoxDecoration(
                      color: isSelected
                          ? const Color(0xfffd6c22)
                          : Colors.white,

                      border: Border(
                        bottom: BorderSide(
                          color: Colors.grey.shade300,
                        ),
                      ),
                    ),

                    child: Row(
                      children: [

                        const SizedBox(width: 8),

                        CircleAvatar(
                          radius: 16,
                          backgroundColor: const Color(0xffaeb2cf),

                          child: Text(
                            "${index + 1}",
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 13,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            categories[index],

                            style: TextStyle(
                              fontSize: 22,
                              color: isSelected
                                  ? Colors.white
                                  : Colors.black87,

                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),

            /// CENTER PRODUCT
            Expanded(
              flex: 3,

              child: Column(
                children: [

                  /// TOP SEARCH
                  Container(
                    height: 90,
                    color: Colors.white,

                    child: Row(
                      children: [

                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          icon: const Icon(
                            Icons.arrow_back_ios,
                            size: 30,
                          ),
                        ),

                        Expanded(
                          child: Container(
                            height: 52,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(8),

                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                            ),

                            child: const TextField(
                              decoration: InputDecoration(
                                hintText: "Tìm kiếm mặt hàng",
                                border: InputBorder.none,
                                prefixIcon: Icon(Icons.search),
                                contentPadding: EdgeInsets.only(top: 14),
                              ),
                            ),
                          ),
                        ),

                        const SizedBox(width: 18),

                        const Icon(
                          Icons.qr_code_scanner,
                          color: Colors.blue,
                          size: 34,
                        ),

                        const SizedBox(width: 22),

                        const Icon(
                          Icons.menu_book,
                          color: Colors.blue,
                          size: 34,
                        ),

                        const SizedBox(width: 22),
                      ],
                    ),
                  ),

                  /// PRODUCT GRID
                  Expanded(
                    child: GridView.builder(
                      padding: const EdgeInsets.all(10),

                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 4,
                        childAspectRatio: 0.82,
                        crossAxisSpacing: 10,
                        mainAxisSpacing: 10,
                      ),

                      itemCount: products.length,

                      itemBuilder: (context, index) {
                        return Container(
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),

                            border: Border.all(
                              color: Colors.grey.shade300,
                            ),
                          ),

                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [

                              /// PRICE
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 10,
                                  vertical: 6,
                                ),

                                decoration: const BoxDecoration(
                                  color: Color(0xffa8a8b0),

                                  borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(10),
                                    bottomRight: Radius.circular(10),
                                  ),
                                ),

                                child: Text(
                                  products[index]["price"]!,

                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                  ),
                                ),
                              ),

                              const SizedBox(height: 12),

                              const Center(
                                child: Icon(
                                  Icons.image_outlined,
                                  color: Colors.blue,
                                  size: 32,
                                ),
                              ),

                              const Spacer(),

                              Padding(
                                padding: const EdgeInsets.all(10),

                                child: Text(
                                  products[index]["name"]!,

                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,

                                  style: const TextStyle(
                                    fontSize: 18,
                                  ),
                                ),
                              )
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// RIGHT ORDER
            Expanded(
              flex: 3,

              child: Container(
                color: const Color(0xfff3f3f3),

                child: Column(
                  children: [

                    /// TOP INFO
                    Container(
                      height: 90,
                      color: Colors.white,

                      child: Row(
                        children: [

                          const SizedBox(width: 18),

                          const Icon(
                            Icons.table_restaurant_outlined,
                            color: Color(0xff9da0b3),
                            size: 34,
                          ),

                          const SizedBox(width: 10),

                          Text(
                            tableName,

                            style: const TextStyle(
                              fontSize: 28,
                            ),
                          ),

                          const SizedBox(width: 40),

                          const Text(
                            "Vị trí A",

                            style: TextStyle(
                              fontSize: 28,
                            ),
                          ),

                          const SizedBox(width: 10),

                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),

                    /// BUTTONS
                    Padding(
                      padding: const EdgeInsets.all(12),

                      child: Row(
                        children: [

                          Expanded(
                            child: _topButton(
                              icon: Icons.attach_money,
                              title: "Giá niêm yết",
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: _topButton(
                              icon: Icons.person,
                              title: "Khách lẻ",
                            ),
                          ),

                          const SizedBox(width: 12),

                          Expanded(
                            child: _topButton(
                              icon: Icons.shopping_cart,
                              title: "Bán trực tiếp",
                            ),
                          ),
                        ],
                      ),
                    ),

                    /// EMPTY ORDER
                    Expanded(
                      child: Container(
                        margin: const EdgeInsets.symmetric(horizontal: 12),

                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(10),

                          border: Border.all(
                            color: Colors.grey.shade300,
                          ),
                        ),

                        child: const Center(
                          child: Text(
                            "Chưa có món nào",
                            style: TextStyle(
                              fontSize: 24,
                              color: Colors.grey,
                            ),
                          ),
                        ),
                      ),
                    ),

                    /// TOTAL
                    Container(
                      height: 80,
                      color: const Color(0xffefe5d5),

                      padding: const EdgeInsets.symmetric(horizontal: 20),

                      child: Row(
                        children: [

                          const Text(
                            "Tổng thành tiền",

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const SizedBox(width: 12),

                          Container(
                            width: 42,
                            height: 42,

                            decoration: BoxDecoration(
                              color: Colors.white,
                              shape: BoxShape.circle,

                              border: Border.all(
                                color: Colors.grey.shade300,
                              ),
                            ),

                            child: const Center(
                              child: Text(
                                "0",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const Spacer(),

                          const Text(
                            "0",

                            style: TextStyle(
                              fontSize: 22,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Icon(Icons.arrow_drop_down),
                        ],
                      ),
                    ),

                    /// BOTTOM BUTTONS
                    Container(
                      height: 90,
                      color: const Color(0xfffd6c22),

                      child: Row(
                        children: [

                          const SizedBox(width: 25),

                          const Icon(
                            Icons.menu,
                            color: Colors.white,
                            size: 34,
                          ),

                          const VerticalDivider(
                            color: Colors.white,
                            thickness: 1,
                            indent: 18,
                            endIndent: 18,
                          ),

                          /// BÁO CHẾ BIẾN
                          const Expanded(
                            child: Center(
                              child: Text(
                                "BÁO CHẾ BIẾN",

                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 28,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          const VerticalDivider(
                            color: Colors.white,
                            thickness: 1,
                            indent: 18,
                            endIndent: 18,
                          ),

                          /// THANH TOÁN
                          Expanded(
                            child: InkWell(
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => PaymentScreen(
                                      tableName: tableName, total : 0,
                                    ),
                                  ),
                                );
                              },

                              child: const Center(
                                child: Text(
                                  "THANH TOÁN",

                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 28,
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
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _topButton({
    required IconData icon,
    required String title,
  }) {
    return Container(
      height: 110,

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            color: const Color(0xfffd6c22),
            size: 34,
          ),

          const SizedBox(height: 10),

          Text(
            title,

            style: const TextStyle(
              color: Color(0xfffd6c22),
              fontSize: 20,
            ),
          )
        ],
      ),
    );
  }
}