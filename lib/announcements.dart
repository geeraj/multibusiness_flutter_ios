import 'package:flutter/material.dart';
import 'homepage.dart';
import 'ad_service.dart';
import 'model_ad.dart';
import 'dart:async';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';


void main() {
  runApp(AnnouncementApp());
}

class AnnouncementApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Owner View',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.white,
        appBarTheme: AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: Colors.black,
          elevation: 1,
        ),
      ),
      home: AnnouncementHomePage(),
    );
  }
}

class AnnouncementHomePage extends StatefulWidget {
  const AnnouncementHomePage({Key? key}) : super(key: key);

  @override
  _AnnouncementHomePageState createState() => _AnnouncementHomePageState();
}

class _AnnouncementHomePageState extends State<AnnouncementHomePage> {
  List<AdModel> _adItems = [];

  /*final List<String> sliderImages = [
    'assets/Announcement1.png',
    'assets/Announcement2.png',
    'assets/announcement.png',
  ];*/

  @override
  void initState() {
    super.initState();
    _loadBanners();
  }

  Future<void> _loadBanners() async {
    try {
      final ads = await AdService.fetchAds();
      setState(() {
        _adItems = ads;
      });

      if (ads.isNotEmpty) {
        print("Loaded ${ads.length} banners");
        print("First banner: ${ads.first}");
      }
    } catch (e) {
      print("Error loading ads: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black,
        elevation: 1,
        title: Text("Announcement View"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (_) => LoginScreen()),
          ),
        ),
      ),
      body: Column(
        children: [
          // White background logo section
          Container(
            width: double.infinity,
            color: Colors.white,
            padding: EdgeInsets.only(top: 16, left: 16, bottom: 8),
            alignment: Alignment.centerLeft,
            child: Image.asset(
              'assets/velluvom.png',
              height: 40,
              fit: BoxFit.contain,
            ),
          ),

          // Gradient section starts after logo
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    //Color(0xFF0861B5),
                    //Color(0xFF0B74D4),
                    Colors.white,
                    Colors.white,
                  ],
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                ),
              ),
              /*child: Column(
                children: [
                  SizedBox(height: 16),
                  Expanded(
                    child: PageView.builder(
                      itemCount: sliderImages.length,
                      controller: PageController(viewportFraction: 0.9),
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(16),
                            child: Image.asset(
                              sliderImages[index],
                              fit: BoxFit.cover,
                            ),
                          ),
                        );
                      },
                    ),
                  ),

                ],
              ),*/

              child: Column(
                children: [
                  const SizedBox(height: 16),
                  Expanded(
                    child: _adItems.isEmpty
                        ? const Center(child: CircularProgressIndicator())
                        : PageView.builder(
                      itemCount: _adItems.length,
                      controller: PageController(viewportFraction: 0.9),
                      itemBuilder: (context, index) {
                        final ad = _adItems[index];
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0, vertical: 8.0),
                          child: GestureDetector(
                            onTap: () async {
                              final uri = Uri.parse(ad.url);
                              if (await canLaunchUrl(uri)) {
                                await launchUrl(uri, mode: LaunchMode.externalApplication);
                              } else {
                                ScaffoldMessenger.of(context).showSnackBar(
                                  const SnackBar(content: Text("Could not launch URL")),
                                );
                              }
                            },
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(16),
                              child: Image.network(
                                ad.image, // from API
                                fit: BoxFit.cover,
                                loadingBuilder: (context, child, loadingProgress) {
                                  if (loadingProgress == null) return child;
                                  return const Center(child: CircularProgressIndicator());
                                },
                                errorBuilder: (context, error, stackTrace) =>
                                const Center(child: Icon(Icons.broken_image, size: 50)),
                              ),
                            ),
                          ),
                        );
                      },
                    ),
                  ),
                ],
              ),


            ),
          ),
        ],
      ),



    );
  }
}
