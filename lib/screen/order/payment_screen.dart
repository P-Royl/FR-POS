import 'package:flutter/material.dart';

class PaymentScreen extends StatelessWidget {
  final String tableName;
  final int total;

  const PaymentScreen({
    super.key,
    required this.tableName,
    required this.total,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xfff3f3f3),

      body: SafeArea(
        child: Row(
          children: [

            /// LEFT SIDE
            Expanded(
              flex: 6,

              child: Column(
                children: [

                  /// HEADER
                  Container(
                    height: 90,
                    color: Colors.white,

                    padding: const EdgeInsets.symmetric(horizontal: 20),

                    child: Row(
                      children: [

                        IconButton(
                          onPressed: () {
                            Navigator.pop(context);
                          },

                          icon: const Icon(
                            Icons.arrow_back_ios,
                            size: 28,
                          ),
                        ),

                        const SizedBox(width: 10),

                        Text(
                          tableName,

                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.w500,
                          ),
                        ),

                        const Spacer(),

                        const Text(
                          "THANH TOÁN",

                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: Color(0xfffd6c22),
                          ),
                        ),
                      ],
                    ),
                  ),

                  /// ORDER LIST
                  Expanded(
                    child: ListView.builder(
                      padding: const EdgeInsets.all(16),
                      itemCount: 8,

                      itemBuilder: (context, index) {
                        return Container(
                          margin: const EdgeInsets.only(bottom: 12),

                          padding: const EdgeInsets.all(16),

                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(10),

                            border: Border.all(
                              color: Colors.grey.shade300,
                            ),
                          ),

                          child: Row(
                            children: [

                              Container(
                                width: 60,
                                height: 60,

                                decoration: BoxDecoration(
                                  color: Colors.grey.shade200,
                                  borderRadius: BorderRadius.circular(8),
                                ),

                                child: const Icon(
                                  Icons.fastfood,
                                  size: 30,
                                  color: Colors.grey,
                                ),
                              ),

                              const SizedBox(width: 16),

                              const Expanded(
                                child: Column(
                                  crossAxisAlignment:
                                      CrossAxisAlignment.start,

                                  children: [

                                    Text(
                                      "CƠM GÀ XÀO LĂN",

                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.w500,
                                      ),
                                    ),

                                    SizedBox(height: 8),

                                    Text(
                                      "65,000 x 1",

                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.grey,
                                      ),
                                    ),
                                  ],
                                ),
                              ),

                              const Text(
                                "65,000",

                                style: TextStyle(
                                  fontSize: 24,
                                  fontWeight: FontWeight.bold,
                                  color: Color(0xfffd6c22),
                                ),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),
            ),

            /// RIGHT SIDE
            Expanded(
              flex: 4,

              child: Container(
                color: Colors.white,

                child: Padding(
                  padding: const EdgeInsets.all(20),

                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [

                      const Text(
                        "Thông tin thanh toán",

                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                        ),
                      ),

                      const SizedBox(height: 30),

                      _infoRow(
                        "Tạm tính",
                        "520,000",
                      ),

                      const SizedBox(height: 18),

                      _infoRow(
                        "Giảm giá",
                        "0",
                      ),

                      const SizedBox(height: 18),

                      _infoRow(
                        "VAT",
                        "0",
                      ),

                      const Divider(
                        height: 40,
                        thickness: 1.2,
                      ),

                      Row(
                        children: [

                          const Text(
                            "TỔNG TIỀN",

                            style: TextStyle(
                              fontSize: 26,
                              fontWeight: FontWeight.bold,
                            ),
                          ),

                          const Spacer(),

                          Text(
                            "$total",

                            style: const TextStyle(
                              fontSize: 34,
                              fontWeight: FontWeight.bold,
                              color: Color(0xfffd6c22),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 40),

                      const Text(
                        "Phương thức thanh toán",

                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 20),

                      Expanded(
                        child: GridView.count(
                          crossAxisCount: 2,
                          crossAxisSpacing: 14,
                          mainAxisSpacing: 14,
                          childAspectRatio: 1.4,

                          children: [

                            _paymentButton(
                              icon: Icons.money,
                              title: "Tiền mặt",
                            ),

                            _paymentButton(
                              icon: Icons.qr_code,
                              title: "QR Code",
                            ),

                            _paymentButton(
                              icon: Icons.credit_card,
                              title: "Thẻ",
                            ),

                            _paymentButton(
                              icon: Icons.account_balance_wallet,
                              title: "Ví điện tử",
                            ),
                          ],
                        ),
                      ),

                      SizedBox(
                        width: double.infinity,
                        height: 80,

                        child: ElevatedButton(
                          style: ElevatedButton.styleFrom(
                            backgroundColor: const Color(0xfffd6c22),

                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),

                          onPressed: () {

                            showDialog(
                              context: context,

                              builder: (_) {
                                return AlertDialog(
                                  shape: RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.circular(14),
                                  ),

                                  title: const Text(
                                    "Thanh toán thành công",
                                  ),

                                  content: Text(
                                    "Bàn $tableName đã thanh toán xong.",
                                  ),

                                  actions: [

                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                        Navigator.pop(context);
                                      },

                                      child: const Text("OK"),
                                    )
                                  ],
                                );
                              },
                            );
                          },

                          child: const Text(
                            "XÁC NHẬN THANH TOÁN",

                            style: TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      )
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

  Widget _infoRow(String title, String value) {
    return Row(
      children: [

        Text(
          title,

          style: const TextStyle(
            fontSize: 22,
          ),
        ),

        const Spacer(),

        Text(
          value,

          style: const TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _paymentButton({
    required IconData icon,
    required String title,
  }) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),

        border: Border.all(
          color: Colors.grey.shade300,
        ),
      ),

      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [

          Icon(
            icon,
            size: 42,
            color: const Color(0xfffd6c22),
          ),

          const SizedBox(height: 12),

          Text(
            title,

            style: const TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.w500,
            ),
          )
        ],
      ),
    );
  }
}