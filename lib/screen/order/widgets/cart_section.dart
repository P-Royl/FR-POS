import 'package:flutter/material.dart';

class CartSection extends StatelessWidget {
  const CartSection({super.key});

  @override
  Widget build(BuildContext context) {

    return ListView.builder(
      itemCount: 2,

      itemBuilder: (_, index) {

        return Container(
          margin: const EdgeInsets.all(10),

          padding: const EdgeInsets.all(15),

          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(12),

            border: Border.all(
              color: Colors.grey.shade300,
            ),
          ),

          child: Row(
            children: [

              Container(
                width: 55,
                height: 55,

                decoration: BoxDecoration(
                  color: Colors.grey.shade200,

                  borderRadius: BorderRadius.circular(10),
                ),

                child: const Icon(Icons.delete),
              ),

              const SizedBox(width: 20),

              const Expanded(
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,

                  children: [

                    Text(
                      "Budweiser Alu",

                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    SizedBox(height: 6),

                    Text(
                      "55,000 x 1 Chai",

                      style: TextStyle(
                        color: Colors.blue,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),

              const Text(
                "55,000",

                style: TextStyle(
                  color: Colors.orange,
                  fontSize: 24,
                ),
              ),

              const SizedBox(width: 30),

              _circle(Icons.remove),

              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 20),

                child: Text(
                  "1",

                  style: TextStyle(fontSize: 24),
                ),
              ),

              _circle(Icons.add),
            ],
          ),
        );
      },
    );
  }

  Widget _circle(IconData icon) {

    return Container(
      width: 55,
      height: 55,

      decoration: BoxDecoration(
        shape: BoxShape.circle,

        border: Border.all(
          color: Colors.orange,
        ),
      ),

      child: Icon(icon,
          color: Colors.orange),
    );
  }
}