import 'package:flutter/material.dart';

class BookScreen extends StatefulWidget {
  const BookScreen({super.key});

  @override
  State<BookScreen> createState() => _BookScreen();
}

class _BookScreen extends State<BookScreen> {
  String? selectedMonth;
  String? selectedYear;
  final List<String> months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];

  final List<String> years = [
    '2020',
    '2021',
    '2022',
    '2023',
    '2024',
    '2025',
    '2026',
    '2027',
    '2028',
    '2029',
    '2030',
    '2031',
    '2032',
    '2033',
    '2034',
    '2035',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFEFF7FA),
      bottomNavigationBar: Container(
        height: 82,
        decoration: const BoxDecoration(
          color: Colors.white,
          border: Border(top: BorderSide(color: Color(0xFFEAEAEA))),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            Icon(Icons.home_filled, color: Color(0xFF8C9AE6)),
            Icon(Icons.search, color: Color(0xFF8C9AE6)),
            Icon(Icons.send_outlined, color: Color(0xFF8C9AE6)),
            Icon(Icons.person_outline, color: Color(0xFF8C9AE6)),
          ],
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _headerSection(context),
              const SizedBox(height: 20),
              Text(
                'Pick up a date!',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Row(
                children: [
                  DropdownButton<String>(
                    value: selectedMonth,
                    hint: const Text('Month'),
                    items: months.map((String month) {
                      return DropdownMenuItem<String>(
                        value: month,
                        child: Text(month),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() {
                      selectedMonth = value;
                    }),
                  ),
                  const SizedBox(width: 20),
                  DropdownButton<String>(
                    value: selectedYear,
                    hint: const Text('Year'),
                    items: years.map((String year) {
                      return DropdownMenuItem<String>(
                        value: year,
                        child: Text(year),
                      );
                    }).toList(),
                    onChanged: (value) => setState(() {
                      selectedMonth = value;
                    }),
                  ),
                  const SizedBox(width: 20),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.black,
                      foregroundColor: Colors.white,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                    ),
                    onPressed: () {},
                    child: GestureDetector(
                      onTap: () => Navigator.pushNamed(context, '/book'),
                      child: const Text(
                        'Booked Now!',
                        style: TextStyle(fontWeight: FontWeight.w400),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              Center(
                child: SizedBox(
                  width: 100,
                  child: Text(
                    'Add to Itinerary',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Text(
                'Add Activities',
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 15,
                ),
              ),
              const SizedBox(height: 20),
              _categoryGrid(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerSection(BuildContext context) {
    return Container(
      width: 100,
      padding: EdgeInsets.all(8),
      decoration: BoxDecoration(
        color: Color(0XFF1865F5),
        borderRadius: BorderRadius.all(Radius.circular(10)),
      ),
      child: Row(
        children: [
          Icon(Icons.arrow_back, color: Colors.white),
          const SizedBox(width: 5),
          Text('back', style: const TextStyle(color: Colors.white)),
        ],
      ),
    );
  }

  Widget _categoryGrid() {
    final List<CategoryItem> items = [
      CategoryItem(icon: Icons.add_a_photo_outlined, title: 'Sightseeing'),
      CategoryItem(icon: Icons.local_cafe_outlined, title: 'Restaurant'),
      CategoryItem(icon: Icons.celebration_outlined, title: 'Nightlife'),
      CategoryItem(icon: Icons.apartment_outlined, title: 'Hotel'),
      CategoryItem(icon: Icons.shopping_bag_outlined, title: 'Shoping'),
      CategoryItem(icon: Icons.desktop_windows_outlined, title: 'Cinema'),
      CategoryItem(icon: Icons.park_outlined, title: 'Park'),
      CategoryItem(icon: Icons.museum_outlined, title: 'Museum'),
    ];

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: items.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 1,
      ),
      itemBuilder: (context, index) {
        final item = items[index];

        return Container(
          decoration: BoxDecoration(
            color: const Color(0xFFF4F4F4),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 72, color: Colors.black87),
              const SizedBox(height: 20),
              Text(
                item.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w600,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class CategoryItem {
  final IconData icon;
  final String title;

  CategoryItem({required this.icon, required this.title});
}
