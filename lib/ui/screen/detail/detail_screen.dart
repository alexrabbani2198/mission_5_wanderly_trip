import 'package:flutter/material.dart';

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      backgroundColor: const Color(0xFFEFF7FA),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              _headerSection(context),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SizedBox(height: 18),
                    _infoRow(theme),
                    const SizedBox(height: 24),
                    Text(
                      'Detail',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontWeight: FontWeight.w700,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 18),
                    Text(
                      "Embark on a tranquil journey to Japan's iconic Kinkaku-ji Temple, also known as the Golden Pavilion. Set against the serene backdrop of Kyoto's lush gardens and calm ponds, this Zen Buddhist temple radiates golden beauty and deep historical and spiritual significance. Wander along peaceful pathways while admiring the harmonious blend of nature and architecture, intricate details, and the temple's timeless cultural charm.",
                      style: theme.textTheme.bodyMedium?.copyWith(
                        color: const Color(0xFF4F4F4F),
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 28),
                    _priceSection(theme, context),
                    const SizedBox(height: 20),
                    _hotelHeader(theme),
                    const SizedBox(height: 12),
                    _hotelList(),
                    const SizedBox(height: 28),
                  ],
                ),
              ),
              _footerSection(theme),
            ],
          ),
        ),
      ),
    );
  }

  Widget _headerSection(BuildContext context) {
    return SizedBox(
      height: 315,
      width: double.infinity,
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(
            'assets/images/details/golden_pavilion.jpg',
            fit: BoxFit.cover,
          ),

          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withValues(alpha: 0.18),
                  Colors.black.withValues(alpha: 0.10),
                  Colors.black.withValues(alpha: 0.35),
                ],
              ),
            ),
          ),

          Positioned(
            top: 14,
            left: 14,
            child: InkWell(
              onTap: () => Navigator.pop(context),
              child: const Icon(
                Icons.arrow_back,
                color: Colors.white,
                size: 28,
              ),
            ),
          ),

          const Positioned(
            left: 28,
            bottom: 120,
            child: Text(
              'Golden Pavillion',
              style: TextStyle(
                color: Colors.white,
                fontSize: 28,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _infoRow(ThemeData theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Expanded(
          child: _infoItem(icon: Icons.location_on, title: 'Kyoto, Japon'),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _infoItem(
            icon: Icons.person,
            label: 'Visitor',
            title: '65.034',
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _infoItem(
            icon: Icons.star,
            label: 'Rating',
            title: '8.5/10',
            iconColor: Colors.deepOrange,
          ),
        ),
      ],
    );
  }

  Widget _infoItem({
    required IconData icon,
    required String title,
    String? label,
    Color iconColor = Colors.black54,
  }) {
    return Row(
      children: [
        Container(
          width: 32,
          height: 32,
          decoration: BoxDecoration(
            color: const Color(0xFFE7E2E2),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Icon(icon, size: 18, color: iconColor),
        ),
        const SizedBox(width: 8),
        Expanded(
          child: label == null
              ? Text(
                  title,
                  style: const TextStyle(fontSize: 12, color: Colors.black87),
                  overflow: TextOverflow.ellipsis,
                )
              : Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label,
                      style: const TextStyle(fontSize: 10, color: Colors.grey),
                    ),
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 12,
                        color: Colors.black87,
                      ),
                    ),
                  ],
                ),
        ),
      ],
    );
  }

  Widget _priceSection(ThemeData theme, BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Trip Price',
                style: theme.textTheme.bodySmall?.copyWith(
                  color: const Color(0xFF9A8E8E),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '¥500',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ),
        SizedBox(
          width: 115,
          height: 48,
          child: ElevatedButton(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF246BFD),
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
                'Lets go',
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.w400),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _hotelHeader(ThemeData theme) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 10, horizontal: 14),
      decoration: BoxDecoration(
        color: const Color(0xFFF5ECEC),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        'Hotel nearest Golden Pavillion',
        textAlign: TextAlign.center,
        style: theme.textTheme.titleMedium?.copyWith(
          fontWeight: FontWeight.w500,
          color: Colors.black,
        ),
      ),
    );
  }

  Widget _hotelList() {
    return Row(
      children: const [
        Expanded(
          child: _HotelCard(
            image: 'assets/images/details/hotel_1.png',
            title: 'Urbon Hotel Kyoto Nijo Premium',
            rating: '4.1/5',
            price: '¥7.500',
          ),
        ),
        SizedBox(width: 12),
        Expanded(
          child: _HotelCard(
            image: 'assets/images/details/hotel_2.jpg',
            title: 'Roku Kyoto resort by Hilton',
            rating: '4.5/5',
            price: '¥131.000',
          ),
        ),
      ],
    );
  }

  Widget _footerSection(ThemeData theme) {
    return Container(
      width: double.infinity,
      color: const Color(0xFFF5F5F5),
      padding: const EdgeInsets.fromLTRB(18, 22, 18, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Image.asset('assets/images/logo.png', width: 110),
          const SizedBox(height: 18),
          Text(
            'Enjoy your trip with glorious serve\nfrom harijumat.co!',
            style: theme.textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w700,
              color: Colors.black,
              height: 1.1,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Jl. Raya Pajajaran No.88, Kel. Tanah Sareal, Kec.\nBogor Tengah, Kota Bogor, Jawa Barat, 16127,\nIndonesia',
            style: TextStyle(fontSize: 12, color: Colors.black87, height: 1.35),
          ),
          const SizedBox(height: 12),
          const Text(
            '+62-891827-23293',
            style: TextStyle(fontSize: 12, color: Colors.black87),
          ),
          const SizedBox(height: 10),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Perusahaan',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Icon(Icons.arrow_forward, size: 22),
            ],
          ),
          const SizedBox(height: 6),
          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Komunitas',
                style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700),
              ),
              Icon(Icons.arrow_forward, size: 22),
            ],
          ),
          const SizedBox(height: 16),
          const Divider(color: Colors.black38),
          const SizedBox(height: 14),
          const Row(
            children: [
              _SocialCircle(icon: Icons.business),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.camera_alt_outlined),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.alternate_email),
              SizedBox(width: 10),
              _SocialCircle(icon: Icons.facebook),
            ],
          ),
          const SizedBox(height: 12),
          const Text(
            '@2026 Kwetiau Siram All Rights\nReserved',
            style: TextStyle(color: Colors.grey, fontSize: 12, height: 1.2),
          ),
        ],
      ),
    );
  }
}

class _HotelCard extends StatelessWidget {
  final String image;
  final String title;
  final String rating;
  final String price;

  const _HotelCard({
    required this.image,
    required this.title,
    required this.rating,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(7),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(6),
            child: Image.asset(
              image,
              height: 84,
              width: double.infinity,
              fit: BoxFit.cover,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(fontSize: 11, color: Colors.black87),
          ),
          const SizedBox(height: 6),
          Row(
            children: [
              const Icon(Icons.star, size: 12, color: Colors.deepOrange),
              const SizedBox(width: 4),
              Text(
                rating,
                style: const TextStyle(fontSize: 10, color: Colors.black87),
              ),
              const Spacer(),
              Text(
                price,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SocialCircle extends StatelessWidget {
  final IconData icon;

  const _SocialCircle({required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 38,
      height: 38,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        border: Border.all(color: Colors.black54),
      ),
      child: Icon(icon, size: 20, color: Colors.black87),
    );
  }
}
