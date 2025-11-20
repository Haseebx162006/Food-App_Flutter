import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:revision/Models/ProductModel.dart';
import 'package:revision/Widgets/ProductCard.dart';
import 'package:revision/Widgets/ProductCardVertical.dart';
import 'package:revision/Widgets/category_icon.dart';
import 'package:revision/Widgets/Wideget_Support.dart';
import 'package:revision/pages/Details.dart';
import 'package:revision/providers/category_provider.dart';

class Homepage extends ConsumerStatefulWidget {
  const Homepage({super.key});

  @override
  ConsumerState<Homepage> createState() => _HomepageState();
}

class _HomepageState extends ConsumerState<Homepage> {
  final List<Product> horizontalProducts = [
    Product(
      image: "images/salad2.png",
      title: "Veggle Taco Salad",
      description: "Fresh and healthy.",
      price: "25",
    ),
    Product(
      image: "images/salad3.png",
      title: "Caesar Salad",
      description: "Fresh and healthy",
      price: "35",
    ),
  ];

  final List<Product> verticalProducts = [
    Product(
      image: "images/salad4.png",
      title: "Southwest Chicken Salad",
      description: "With black beans and corn",
      price: "15",
    ),
    Product(
      image: "images/salad3.png",
      title: "Spicy Chicken Salad",
      description: "With a kick of spice",
      price: "20",
    ),
    Product(
      title: "SouthWest Salad",
      description: "A tasty southwest style salad",
      price: "30",
      image: "images/salad3.png",
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        margin: const EdgeInsets.only(top: 50.0, left: 20.0, right: 20.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              /// Header Row
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("Hello Haseeb Ahmad,", style: AppWidget.header()),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.black,
                      borderRadius: BorderRadius.circular(10),
                    ),
                    padding: const EdgeInsets.all(3),
                    child: const Icon(
                      Icons.shopping_cart,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 20),
              Text("Delicious Food", style: AppWidget.header()),
              Text("Discover and Get Great Food", style: AppWidget.light()),

              const SizedBox(height: 20),

              /// ----------------------------------
              ///  CATEGORY ICONS (FULL FUNCTIONALITY)
              /// ----------------------------------
              Consumer(builder: (context, ref, child) {
                final value = ref.watch(ColourChanger);
                final value2 = ref.watch(ColourChanger2);
                final value3 = ref.watch(ColourChange3r);
                final value4 = ref.watch(ColourChanger4);

                return Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    GestureDetector(
                      onTap: () {
                        ref.read(ColourChanger.notifier).state = true;
                        ref.read(ColourChanger2.notifier).state = false;
                        ref.read(ColourChange3r.notifier).state = false;
                        ref.read(ColourChanger4.notifier).state = false;
                      },
                      child: CategoryIcon(
                        image: "images/pizza.png",
                        selected: value,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ref.read(ColourChanger.notifier).state = false;
                        ref.read(ColourChanger2.notifier).state = true;
                        ref.read(ColourChange3r.notifier).state = false;
                        ref.read(ColourChanger4.notifier).state = false;
                      },
                      child: CategoryIcon(
                        image: "images/ice-cream.png",
                        selected: value2,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ref.read(ColourChanger.notifier).state = false;
                        ref.read(ColourChanger2.notifier).state = false;
                        ref.read(ColourChange3r.notifier).state = true;
                        ref.read(ColourChanger4.notifier).state = false;
                      },
                      child: CategoryIcon(
                        image: "images/salad.png",
                        selected: value3,
                      ),
                    ),
                    GestureDetector(
                      onTap: () {
                        ref.read(ColourChanger.notifier).state = false;
                        ref.read(ColourChanger2.notifier).state = false;
                        ref.read(ColourChange3r.notifier).state = false;
                        ref.read(ColourChanger4.notifier).state = true;
                      },
                      child: CategoryIcon(
                        image: "images/burger.png",
                        selected: value4,
                      ),
                    ),
                  ],
                );
              }),

              const SizedBox(height: 45),

              /// -------------------------
              /// Horizontal Scroll Products
              /// -------------------------
              SizedBox(
                height: 270,
                child: SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: horizontalProducts.map((product) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => Details(product: product),
                            ),
                          );
                        },
                        child: Padding(
                          padding: const EdgeInsets.only(right: 12),
                          child: ProductCard(
                            image: product.image,
                            title: product.title,
                            description: product.description,
                            price: product.price,
                          ),
                        ),
                      );
                    }).toList(),
                  ),
                ),
              ),

              const SizedBox(height: 20),

              /// -------------------------
              /// Vertical Products
              /// -------------------------
              Column(
                children: verticalProducts.map((product) {
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => Details(product: product),
                        ),
                      );
                    },
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: ProductCardVertical(
                        image: product.image,
                        title: product.title,
                        description: product.description,
                        price: product.price,
                      ),
                    ),
                  );
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
