import 'package:flutter/material.dart';

class Filter extends StatefulWidget {
  const Filter({super.key});

  @override
  State<Filter> createState() => _FilterState();
}

class _FilterState extends State<Filter> {
  int selectedCategoryIndex = -1;
  int selectedBrandIndex = -1;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.only(top: 20),
              child: Row(
                children: [
                  IconButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    icon: const Icon(Icons.close),
                  ),
                  const SizedBox(width: 100),
                  const Text(
                    "Filters",
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 15),

            Container(
              height: 768,
              width: 400,
              decoration: BoxDecoration(
                color: Colors.grey[200],
                borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(30),
                  topRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(left: 30, top: 20),
                    child: Text(
                      "Categotries",
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  /// 🥚 Eggs
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = 0;
                      });
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: selectedCategoryIndex == 0
                                  ? const Color(0xFF53B175)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                width: 2,
                                color: selectedCategoryIndex == 0
                                    ? const Color(0xFF53B175)
                                    : Colors.grey,
                              ),
                            ),
                            child: selectedCategoryIndex == 0
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                        ),

                        const SizedBox(width: 20),
                        Text(
                          "Eggs",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: selectedCategoryIndex == 0
                                ? const Color(0xFF53B175)
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// 🥛 Milk
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = 1;
                      });
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: selectedCategoryIndex == 1
                                  ? const Color(0xFF53B175)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                width: 2,
                                color: selectedCategoryIndex == 1
                                    ? const Color(0xFF53B175)
                                    : Colors.grey,
                              ),
                            ),
                            child: selectedCategoryIndex == 1
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "Milk",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: selectedCategoryIndex == 1
                                ? const Color(0xFF53B175)
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 15),

                  /// 🍔 Food
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = 2;
                      });
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: selectedCategoryIndex == 2
                                  ? const Color(0xFF53B175)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                width: 2,
                                color: selectedCategoryIndex == 2
                                    ? const Color(0xFF53B175)
                                    : Colors.grey,
                              ),
                            ),
                            child: selectedCategoryIndex == 2
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "Food",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: selectedCategoryIndex == 2
                                ? const Color(0xFF53B175)
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 15),

                  /// 🍔 Food
                  GestureDetector(
                    onTap: () {
                      setState(() {
                        selectedCategoryIndex = 3;
                      });
                    },
                    child: Row(
                      children: [
                        Padding(
                          padding: const EdgeInsets.only(left: 30),
                          child: Container(
                            height: 30,
                            width: 30,
                            decoration: BoxDecoration(
                              color: selectedCategoryIndex == 3
                                  ? const Color(0xFF53B175)
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                width: 2,
                                color: selectedCategoryIndex == 3
                                    ? const Color(0xFF53B175)
                                    : Colors.grey,
                              ),
                            ),
                            child: selectedCategoryIndex == 3
                                ? const Icon(
                                    Icons.check,
                                    color: Colors.white,
                                    size: 18,
                                  )
                                : null,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Text(
                          "Food",
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w500,
                            color: selectedCategoryIndex == 3
                                ? const Color(0xFF53B175)
                                : Colors.black,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 20),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(left: 30, top: 20),
                        child: Text(
                          "Brand",
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      /// 🥚 Eggs
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBrandIndex = 0;
                          });
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: selectedBrandIndex == 0
                                      ? const Color(0xFF53B175)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    width: 2,
                                    color: selectedBrandIndex == 0
                                        ? const Color(0xFF53B175)
                                        : Colors.grey,
                                  ),
                                ),
                                child: selectedBrandIndex == 0
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      )
                                    : null,
                              ),
                            ),

                            const SizedBox(width: 20),
                            Text(
                              "Eggs",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: selectedBrandIndex == 0
                                    ? const Color(0xFF53B175)
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// 🥛 Milk
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBrandIndex = 1;
                          });
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: selectedBrandIndex == 1
                                      ? const Color(0xFF53B175)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    width: 2,
                                    color: selectedBrandIndex == 1
                                        ? const Color(0xFF53B175)
                                        : Colors.grey,
                                  ),
                                ),
                                child: selectedBrandIndex == 1
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Text(
                              "Milk",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: selectedBrandIndex == 1
                                    ? const Color(0xFF53B175)
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 15),

                      /// 🍔 Food
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBrandIndex = 2;
                          });
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: selectedBrandIndex == 2
                                      ? const Color(0xFF53B175)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    width: 2,
                                    color: selectedBrandIndex == 2
                                        ? const Color(0xFF53B175)
                                        : Colors.grey,
                                  ),
                                ),
                                child: selectedBrandIndex == 2
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Text(
                              "Food",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: selectedBrandIndex == 2
                                    ? const Color(0xFF53B175)
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 15),

                      /// 🍔 Food
                      GestureDetector(
                        onTap: () {
                          setState(() {
                            selectedBrandIndex = 3;
                          });
                        },
                        child: Row(
                          children: [
                            Padding(
                              padding: const EdgeInsets.only(left: 30),
                              child: Container(
                                height: 30,
                                width: 30,
                                decoration: BoxDecoration(
                                  color: selectedBrandIndex == 3
                                      ? const Color(0xFF53B175)
                                      : Colors.transparent,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(
                                    width: 2,
                                    color: selectedBrandIndex == 3
                                        ? const Color(0xFF53B175)
                                        : Colors.grey,
                                  ),
                                ),
                                child: selectedBrandIndex == 3
                                    ? const Icon(
                                        Icons.check,
                                        color: Colors.white,
                                        size: 18,
                                      )
                                    : null,
                              ),
                            ),
                            const SizedBox(width: 20),
                            Text(
                              "Food",
                              style: TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w500,
                                color: selectedBrandIndex == 3
                                    ? const Color(0xFF53B175)
                                    : Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 180),
                  Center(
                    child: InkWell(
                      onTap: () {},
                      child: Container(
                        height: 65,
                        width: 350,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20),
                          color: Color(0xFF53B175),
                        ),
                        child: Center(
                          child: Text(
                            "Apply Filter",
                            style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.w500,
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
