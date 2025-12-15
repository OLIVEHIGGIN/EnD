import 'dart:math';
import 'package:flutter/material.dart';

// ----------------------------------------------------
// ✅ 1. ข้อมูลประเทศ (เพิ่ม 5 ประเทศใหม่)
// ----------------------------------------------------
final Map<String, Map<String, dynamic>> countryData = {
  "Thailand": {
    "description":
        "Experience the beauty of the Land of Smiles. Visit the Andaman Sea, pay respect to beautiful temples in Bangkok, and enjoy world-class street food.",
    "price": "5,900",
    "rating": 4.8,
    "highlights": ["Emerald Buddha Temple", "Phuket", "Chiang Mai"],
  },
  "Japan": {
    "description":
        "The Land of the Rising Sun. Enjoy cherry blossoms, soak in onsens, eat authentic sushi, and shop in Shinjuku.",
    "price": "8,500",
    "rating": 4.9,
    "highlights": ["Mount Fuji", "Tokyo", "Kyoto"],
  },
  "China": {
    "description":
        "Trace back thousands of years of history. Walk the Great Wall, see the Terracotta Warriors, and experience magnificent nature.",
    "price": "7,000",
    "rating": 4.5,
    "highlights": ["Great Wall", "Beijing", "Shanghai"],
  },
  "Russia": {
    "description":
        "The Land of the White Bear. Unique onion dome architecture, Red Square, and the Kremlin Palace.",
    "price": "9,900",
    "rating": 4.6,
    "highlights": ["Moscow", "Red Square", "St. Petersburg"],
  },
  "Canada": {
    "description":
        "Experience spectacular nature, the Rocky Mountains, emerald lakes, and changing maple leaves.",
    "price": "14,000",
    "rating": 4.7,
    "highlights": ["Toronto", "Niagara Falls", "Vancouver"],
  },

  // ===================================
  // ✅ 5 ประเทศที่เพิ่มเข้ามาใหม่
  // ===================================
  "Italy": {
    "description":
        "Discover ancient Roman history, enjoy world-class pizza and pasta, and wander through the stunning landscapes of Tuscany and the Amalfi Coast.",
    "price": "22,500",
    "rating": 4.9,
    "highlights": ["Colosseum", "Venice", "Florence"],
  },
  "Australia": {
    "description":
        "Explore the iconic Sydney Opera House, dive into the Great Barrier Reef, and encounter unique wildlife like kangaroos and koalas.",
    "price": "28,900",
    "rating": 4.7,
    "highlights": ["Sydney", "Great Barrier Reef", "Melbourne"],
  },
  "New Zealand": {
    "description":
        "The adventure capital! Experience majestic fjords, volcanic landscapes, and hike through the stunning scenes from The Lord of the Rings.",
    "price": "31,000",
    "rating": 4.9,
    "highlights": ["Queenstown", "Fiordland", "Auckland"],
  },
  "Iceland": {
    "description":
        "Land of fire and ice. Chase the Northern Lights, soak in the Blue Lagoon, and explore powerful geysers and black sand beaches.",
    "price": "35,000",
    "rating": 4.8,
    "highlights": ["Blue Lagoon", "Reykjavik", "Northern Lights"],
  },
  "Peru": {
    "description":
        "Journey back in time to the Inca Empire. Explore the lost city of Machu Picchu and discover the culture and cuisine of the Andes mountains.",
    "price": "18,500",
    "rating": 4.6,
    "highlights": ["Machu Picchu", "Cusco", "Lima"],
  },
};

const String _airportImageUrl =
    'https://img.freepik.com/premium-photo/airport-terminal-scene-suitcases-hat-ready-flight-vertical-mobile-wallpaper_795881-44433.jpg';

// ====================================================
// ✅ GIF URL ที่ต้องการเพิ่ม
// ====================================================
const String _uziGifUrl =
    'https://media.tenor.com/O2F6ytKqAcIAAAAj/murder-drones-uzi.gif';

// ------------------------
void main() {
  runApp(JetsHolyDayApp());
}

class JetsHolyDayApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: "JETS HOLY DAY'S",
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.pink,
        scaffoldBackgroundColor: Colors.grey[100],
        fontFamily: 'Roboto',
      ),
      home: LoginScreen(),
    );
  }
}

// ----------------------------------------------------
// ✅ ฟังก์ชันช่วยสุ่มรูปภาพจาก API (ปรับปรุงคำค้นหา)
// ----------------------------------------------------
String _getRandomImageUrl(String keyword) {
  int randomNum = Random().nextInt(10000);
  // เพิ่มคำว่า "scenery,tourism" เข้าไปในคำค้นหา เพื่อให้ได้ภาพทิวทัศน์ที่สวยงาม
  String searchKeyword = keyword.replaceAll(' ', '+') + ",scenery,tourism";
  return 'https://loremflickr.com/800/600/$searchKeyword?random=$randomNum';
}

// ====================================================
// ✅ Widget สำหรับแสดง GIF ซ้อนทับทุกหน้าจอ
// ====================================================
Widget _buildGifOverlay() {
  return Align(
    alignment: Alignment.bottomRight,
    child: Padding(
      padding: const EdgeInsets.only(right: 15.0, bottom: 15.0),
      child: Container(
        width: 100, // กำหนดขนาดของ GIF
        height: 100,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.5),
              blurRadius: 10,
              offset: Offset(0, 5),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: Image.network(
            _uziGifUrl,
            fit: BoxFit.cover,
            gaplessPlayback: true, // ช่วยให้ GIF เล่นต่อเนื่อง
          ),
        ),
      ),
    ),
  );
}

// ----------------------------------------------------
// Login Screen
// ----------------------------------------------------
class LoginScreen extends StatelessWidget {
  const LoginScreen({Key? key}) : super(key: key);

  void _navigateToHome(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => HomeScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(_airportImageUrl, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.5)),
          ),
          Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(30.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: <Widget>[
                  Text(
                    "JETS HOLY DAY'S",
                    style: TextStyle(
                      fontSize: 40,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 3,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: Colors.black,
                          offset: Offset(3.0, 3.0),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    "Sign In to Start Your Journey",
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white70,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                  SizedBox(height: 50),
                  _buildTextField("Email", Icons.email, false),
                  SizedBox(height: 20),
                  _buildTextField("Password", Icons.lock, true),
                  SizedBox(height: 30),
                  _buildLoginButton(context, "Log In", () {
                    _navigateToHome(context);
                  }),
                  SizedBox(height: 20),
                  Text(
                    "OR",
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 20),
                  _buildGoogleButton(context, () {
                    _navigateToHome(context);
                  }),
                ],
              ),
            ),
          ),
          // ===================================
          // ✅ เพิ่ม GIF ลงใน Login Screen
          // ===================================
          _buildGifOverlay(),
        ],
      ),
    );
  }

  // ... (ส่วน _buildTextField, _buildLoginButton, _buildGoogleButton เหมือนเดิม)
  Widget _buildTextField(String hint, IconData icon, bool obscure) {
    return TextField(
      obscureText: obscure,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Colors.white70),
        prefixIcon: Icon(icon, color: Colors.pink[200]),
        filled: true,
        fillColor: Colors.white.withOpacity(0.15),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(30),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(vertical: 15.0),
      ),
    );
  }

  Widget _buildLoginButton(
    BuildContext context,
    String text,
    VoidCallback onPressed,
  ) {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: Colors.pink[400],
        foregroundColor: Colors.white,
        padding: EdgeInsets.symmetric(horizontal: 50, vertical: 15),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        minimumSize: Size(double.infinity, 50),
        textStyle: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        elevation: 5,
      ),
      child: Text(text),
    );
  }

  Widget _buildGoogleButton(BuildContext context, VoidCallback onPressed) {
    return OutlinedButton.icon(
      icon: Image.network(
        'https://upload.wikimedia.org/wikipedia/commons/thumb/c/c1/Google_%22G%22_logo.svg/768px-Google_%22G%22_logo.svg.png',
        height: 24,
      ),
      label: Text("Sign in with Google"),
      onPressed: onPressed,
      style: OutlinedButton.styleFrom(
        backgroundColor: Colors.white,
        foregroundColor: Colors.black87,
        padding: EdgeInsets.symmetric(horizontal: 20, vertical: 12),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        side: BorderSide(color: Colors.grey[300]!, width: 1.5),
        minimumSize: Size(double.infinity, 50),
        textStyle: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
        elevation: 2,
      ),
    );
  }
}

// ----------------------------------------------------
// App Drawer
// ----------------------------------------------------
class AppDrawer extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: Container(
        decoration: BoxDecoration(
          image: DecorationImage(
            image: NetworkImage(_airportImageUrl),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(
              Colors.black.withOpacity(0.3),
              BlendMode.darken,
            ),
          ),
        ),
        child: ListView(
          padding: EdgeInsets.zero,
          children: <Widget>[
            DrawerHeader(
              decoration: BoxDecoration(color: Colors.blue[900]),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Text(
                    "JETS HOLY DAY'S",
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 2.5,
                      shadows: [
                        Shadow(
                          blurRadius: 10.0,
                          color: Colors.black45,
                          offset: Offset(3.0, 3.0),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    "Travel with us",
                    style: TextStyle(color: Colors.white70, fontSize: 16),
                  ),
                ],
              ),
            ),
            ListTile(
              title: _buildMenuButton("Booking", Icons.flight_takeoff),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => BookingScreen()),
                );
              },
            ),
            ListTile(
              title: _buildMenuButton("Cancel Order", Icons.cancel_outlined),
              onTap: () {
                Navigator.pop(context);
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (c) => CancelBookingScreen()),
                );
              },
            ),
            ListTile(
              title: _buildMenuButton("Logout", Icons.logout),
              onTap: () {
                Navigator.pop(context);
                Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(builder: (context) => LoginScreen()),
                  (Route<dynamic> route) => false,
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildMenuButton(String text, IconData icon) {
    return Container(
      padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.pink[100],
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: Colors.white.withOpacity(0.5), width: 1),
        boxShadow: [
          BoxShadow(color: Colors.black26, blurRadius: 5, offset: Offset(0, 2)),
        ],
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.pink[800]),
          SizedBox(width: 15),
          Text(
            text,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 16,
              color: Colors.pink[800],
            ),
          ),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// HomeScreen (สุ่มรูปภาพที่นี่)
// ----------------------------------------------------
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final List<String> countries = countryData.keys.toList();

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        title: Text(
          "JETS HOLY DAY'S",
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue[900]!.withOpacity(0.8),
        elevation: 0,
        centerTitle: true,
      ),
      drawer: AppDrawer(),
      body: Stack(
        children: [
          Positioned.fill(
            child: Image.network(_airportImageUrl, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),
          SafeArea(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "Welcome,",
                          style: TextStyle(
                            fontSize: 24,
                            color: Colors.white,
                            fontWeight: FontWeight.w300,
                          ),
                        ),
                        Text(
                          "Ready for your next trip?",
                          style: TextStyle(
                            fontSize: 32,
                            color: Colors.white,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 10),
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      "Popular Destinations",
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  SizedBox(height: 15),
                  Column(
                    children: countries.map((country) {
                      String randomImgUrl = _getRandomImageUrl(country);

                      return _destinationCard(context, country, randomImgUrl);
                    }).toList(),
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),
          ),
          // ===================================
          // ✅ เพิ่ม GIF ลงใน Home Screen
          // ===================================
          _buildGifOverlay(),
        ],
      ),
    );
  }

  // ... (ส่วน _destinationCard เหมือนเดิม)
  Widget _destinationCard(
    BuildContext context,
    String country,
    String imageUrl,
  ) {
    return InkWell(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (c) =>
                CountryDetailScreen(countryName: country, imageUrl: imageUrl),
          ),
        );
      },
      child: Container(
        height: 180,
        margin: EdgeInsets.only(bottom: 20, left: 20, right: 20),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          color: Colors.white,
          image: DecorationImage(
            image: NetworkImage(imageUrl),
            fit: BoxFit.cover,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black45,
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(20),
            gradient: LinearGradient(
              begin: Alignment.bottomCenter,
              end: Alignment.topCenter,
              colors: [Colors.black.withOpacity(0.8), Colors.transparent],
            ),
          ),
          alignment: Alignment.bottomLeft,
          padding: EdgeInsets.all(20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                country,
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                  fontSize: 24,
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white70, size: 20),
            ],
          ),
        ),
      ),
    );
  }
}

// ----------------------------------------------------
// Country Detail Screen
// ----------------------------------------------------
class CountryDetailScreen extends StatelessWidget {
  final String countryName;
  final String imageUrl;

  const CountryDetailScreen({
    Key? key,
    required this.countryName,
    required this.imageUrl,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final data = countryData[countryName]!;
    final String description = data['description'];
    final String price = data['price'];
    final double rating = data['rating'];
    final List<String> highlights = data['highlights'];

    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: Container(
          margin: EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.3),
            shape: BoxShape.circle,
          ),
          child: IconButton(
            icon: Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Navigator.pop(context),
          ),
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Column(
              children: [
                // ส่วนรูปภาพ Header
                Stack(
                  children: [
                    Container(
                      height: 350,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.only(
                          bottomLeft: Radius.circular(40),
                          bottomRight: Radius.circular(40),
                        ),
                        image: DecorationImage(
                          image: NetworkImage(imageUrl),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black26,
                            blurRadius: 10,
                            offset: Offset(0, 5),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        height: 100,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.only(
                            bottomLeft: Radius.circular(40),
                            bottomRight: Radius.circular(40),
                          ),
                          gradient: LinearGradient(
                            begin: Alignment.bottomCenter,
                            end: Alignment.topCenter,
                            colors: [Colors.black54, Colors.transparent],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                // ส่วนเนื้อหา
                Padding(
                  padding: const EdgeInsets.all(25.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Text(
                            countryName,
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              color: Colors.blue[900],
                            ),
                          ),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.amber[100],
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Row(
                              children: [
                                Icon(
                                  Icons.star,
                                  color: Colors.amber[800],
                                  size: 20,
                                ),
                                SizedBox(width: 5),
                                Text(
                                  "$rating",
                                  style: TextStyle(
                                    fontWeight: FontWeight.bold,
                                    color: Colors.amber[900],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        "Start from ฿$price",
                        style: TextStyle(
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                          color: Colors.pink[500],
                        ),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "Popular Destinations",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        children: highlights.map((place) {
                          return Chip(
                            label: Text(place),
                            backgroundColor: Colors.blue[50],
                            labelStyle: TextStyle(color: Colors.blue[800]),
                            avatar: Icon(
                              Icons.location_on,
                              size: 16,
                              color: Colors.blue,
                            ),
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 25),
                      Text(
                        "Tour Details",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                          color: Colors.grey[800],
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        description,
                        style: TextStyle(
                          fontSize: 16,
                          color: Colors.grey[600],
                          height: 1.5,
                        ),
                      ),
                      SizedBox(height: 40),
                      SizedBox(
                        width: double.infinity,
                        height: 55,
                        child: ElevatedButton(
                          onPressed: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (c) =>
                                    BookingScreen(initialCountry: countryName),
                              ),
                            );
                          },
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.pink[500],
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            elevation: 8,
                            shadowColor: Colors.pink.withOpacity(0.5),
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Icon(Icons.airplane_ticket, color: Colors.white),
                              SizedBox(width: 10),
                              Text(
                                "Book Now to $countryName",
                                style: TextStyle(
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold,
                                  color: Colors.white,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // ===================================
          // ✅ เพิ่ม GIF ลงใน Country Detail Screen
          // ===================================
          _buildGifOverlay(),
        ],
      ),
    );
  }
}

// ----------------------------------------------------
// Booking Screen
// ----------------------------------------------------
class BookingScreen extends StatefulWidget {
  final String? initialCountry;

  BookingScreen({this.initialCountry});

  @override
  _BookingScreenState createState() => _BookingScreenState();
}

class _BookingScreenState extends State<BookingScreen> {
  late TextEditingController _countryController;

  @override
  void initState() {
    super.initState();
    _countryController = TextEditingController(
      text: widget.initialCountry ?? "",
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Booking"), backgroundColor: Colors.pink[400]),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              padding: const EdgeInsets.all(20.0),
              color: Colors.pink[50],
              child: Column(
                children: [
                  _buildInput("Name"),
                  SizedBox(height: 15),
                  _buildInput("ID Card Number"),
                  SizedBox(height: 15),
                  _buildInput("Email"),
                  SizedBox(height: 15),
                  TextField(
                    controller: _countryController,
                    decoration: InputDecoration(
                      labelText: "Destination",
                      filled: true,
                      fillColor: Colors.white,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(15),
                        borderSide: BorderSide.none,
                      ),
                      prefixIcon: Icon(Icons.map, color: Colors.pink[300]),
                      contentPadding: EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                    ),
                  ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.pink[400],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 50,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      textStyle: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    child: Text("Confirm Booking"),
                    onPressed: () {
                      DateTime now = DateTime.now();
                      String formattedTime =
                          "${now.hour}:${now.minute.toString().padLeft(2, '0')}";
                      var rng = Random();
                      int randomPrice = (rng.nextInt(45) + 5) * 100;
                      showDialog(
                        context: context,
                        builder: (BuildContext context) {
                          return AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            title: Text(
                              "Booking Confirmation",
                              style: TextStyle(color: Colors.pink[700]),
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  "Time: $formattedTime",
                                  style: TextStyle(fontSize: 16),
                                ),
                                SizedBox(height: 10),
                                Text(
                                  "Price: $randomPrice THB",
                                  style: TextStyle(
                                    fontSize: 24,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.green[700],
                                  ),
                                ),
                              ],
                            ),
                            actions: [
                              TextButton(
                                child: Text(
                                  "Cancel",
                                  style: TextStyle(color: Colors.grey),
                                ),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.pink[400],
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(20),
                                  ),
                                ),
                                child: Text("Confirm"),
                                onPressed: () => Navigator.of(context).pop(),
                              ),
                            ],
                          );
                        },
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
          // ===================================
          // ✅ เพิ่ม GIF ลงใน Booking Screen
          // ===================================
          _buildGifOverlay(),
        ],
      ),
    );
  }

  Widget _buildInput(String label) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(Icons.edit, color: Colors.pink[300]),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),
    );
  }
}

// ----------------------------------------------------
// Cancel Booking Screen
// ----------------------------------------------------
class CancelBookingScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cancel Booking"),
        backgroundColor: Colors.red[400],
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            child: Container(
              color: Colors.red[50],
              padding: const EdgeInsets.all(20.0),
              child: Column(
                children: [
                  _buildInput(
                    "Booking ID / Reference Number",
                    Icons.confirmation_number,
                  ),
                  SizedBox(height: 15),
                  _buildInput("Full Name", Icons.person),
                  SizedBox(height: 15),
                  _buildInput(
                    "Reason for Cancellation (Optional)",
                    Icons.note_alt,
                  ),
                  SizedBox(height: 30),
                  ElevatedButton.icon(
                    icon: Icon(Icons.delete_forever, color: Colors.white),
                    label: Text("Cancel Booking Permanently"),
                    onPressed: () {
                      // Logic to process cancellation
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text("Cancellation request sent."),
                          backgroundColor: Colors.red[700],
                        ),
                      );
                      Navigator.pop(context); // Go back to the previous screen
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.red[600],
                      foregroundColor: Colors.white,
                      padding: EdgeInsets.symmetric(
                        horizontal: 30,
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                      textStyle: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          // ===================================
          // ✅ เพิ่ม GIF ลงใน Cancel Booking Screen
          // ===================================
          _buildGifOverlay(),
        ],
      ),
    );
  }

  // Helper function for input fields (reusing BookingScreen style)
  Widget _buildInput(String label, IconData icon) {
    return TextField(
      decoration: InputDecoration(
        labelText: label,
        filled: true,
        fillColor: Colors.white,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        prefixIcon: Icon(icon, color: Colors.red[300]),
        contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 15),
      ),
    );
  }
}
