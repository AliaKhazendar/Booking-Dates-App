import 'package:flutter/material.dart';
import '../data/mock_data.dart';
import '../models/doctor.dart';
import 'doctor_details_screen.dart';
import 'my_appointments_screen.dart';
import 'profile_screen.dart';

class homeScreen extends StatefulWidget {
  homeScreen({Key? key}) : super(key: key);

  @override
  State<homeScreen> createState() => _homeScreenState();
}

class _homeScreenState extends State<homeScreen> {
  String selectedSpecialty = 'الكل';
  String searchText = '';

  List<String> specialties = [
    'الكل',
    'طب الأسرة',
    'أمراض القلب',
    'طب الأطفال',
    'الجلدية',
  ];

  List<Doctor> get filteredDoctors {
    return doctors.where((doctor) {
      final matchesSpecialty = selectedSpecialty == 'الكل' ||
          doctor.specialty == selectedSpecialty;

      final matchesSearch = doctor.name.contains(searchText) ||
          doctor.specialty.contains(searchText);

      return matchesSpecialty && matchesSearch;
    }).toList();
  }

  /* void showComingSoonMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          textDirection: TextDirection.rtl,
        ),
        backgroundColor: Color(0xFF168AAD),
      ),
    );
  }*/

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.rtl,
      child: Scaffold(
        backgroundColor: Color(0xFFF6FBFC),
        bottomNavigationBar: BottomNavigationBar(
          currentIndex: 0,
          selectedItemColor: Color(0xFF168AAD),
          unselectedItemColor: Color(0xFF6B8793),
          type: BottomNavigationBarType.fixed,

          onTap: (index) {
            if (index == 1) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => myAppointmentsScreen(),
                ),
              );
            }

            if (index == 2) {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => profileScreen(),
                ),
              );
            }
          },

          items: [
            BottomNavigationBarItem(
              icon: Icon(Icons.home_outlined),
              activeIcon: Icon(Icons.home),
              label: 'الرئيسية',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.calendar_month_outlined),
              activeIcon: Icon(Icons.calendar_month),
              label: 'مواعيدي',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.person_outline),
              activeIcon: Icon(Icons.person),
              label: 'حسابي',
            ),
          ],
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: EdgeInsets.only(
              left: 20,
              right: 20,
              top: 18,
              bottom: 25,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // رأس الصفحة
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Color(0xFF168AAD),
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: Icon(
                        Icons.add,
                        color: Colors.white,
                        size: 24,
                      ),
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: [
                        Text(
                          'صباح الخير،',
                          style: TextStyle(
                            color: Color(0xFF6B8793),
                            fontSize: 13,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'زائر موعدي',
                          style: TextStyle(
                            color: Color(0xFF16324F),
                            fontSize: 21,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),

                SizedBox(height: 22),

                // بانر الحجز
                Container(
                  padding: EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Color(0xFF168AAD),
                    borderRadius: BorderRadius.circular(25),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        Icons.health_and_safety_outlined,
                        color: Colors.white24,
                        size: 75,
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              'اهتم بصحتك اليوم',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'احجز موعدك مع طبيبك المفضل بسهولة.',
                              textAlign: TextAlign.right,
                              style: TextStyle(
                                color: Color(0xFFD9F0F0),
                                fontSize: 13,
                              ),
                            ),
                            SizedBox(height: 14),
                            Align(
                              alignment: Alignment.centerRight,
                              child: TextButton.icon(
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => doctorDetailsScreen(
                                        doctor: doctors.first,
                                      ),
                                    ),
                                  );
                                },
                                icon: Icon(
                                  Icons.arrow_back,
                                  color: Color(0xFF168AAD),
                                  size: 16,
                                ),
                                label: Text(
                                  'احجز الآن',
                                  style: TextStyle(
                                    color: Color(0xFF168AAD),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                style: TextButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 12,
                                    vertical: 8,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(12),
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

                SizedBox(height: 18),

                // البحث
                TextField(
                  textAlign: TextAlign.right,
                  onChanged: (value) {
                    setState(() {
                      searchText = value;
                    });
                  },
                  decoration: InputDecoration(
                    hintText: 'ابحث عن طبيب أو تخصص',
                    hintStyle: TextStyle(
                      color: Color(0xFF6B8793),
                      fontSize: 14,
                    ),
                    prefixIcon: Icon(
                      Icons.search,
                      color: Color(0xFF6B8793),
                    ),
                    filled: true,
                    fillColor: Colors.white,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color(0xFFD7E9EC),
                      ),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color(0xFFD7E9EC),
                      ),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(16),
                      borderSide: BorderSide(
                        color: Color(0xFF168AAD),
                      ),
                    ),
                  ),
                ),

                SizedBox(height: 24),

                // عنوان التخصصات
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filteredDoctors.length} أطباء',
                      style: TextStyle(
                        color: Color(0xFF168AAD),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'التخصصات',
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12),

                // التخصصات
                SizedBox(
                  height: 45,
                  child: ListView.separated(
                    scrollDirection: Axis.horizontal,
                    itemCount: specialties.length,
                    separatorBuilder: (context, index) =>
                        SizedBox(width: 8),
                    itemBuilder: (context, index) {
                      final specialty = specialties[index];
                      final isSelected = specialty == selectedSpecialty;

                      return ChoiceChip(
                        label: Text(specialty),
                        selected: isSelected,
                        onSelected: (value) {
                          setState(() {
                            selectedSpecialty = specialty;
                          });
                        },
                        selectedColor: Color(0xFF168AAD),
                        backgroundColor: Colors.white,
                        labelStyle: TextStyle(
                          color: isSelected
                              ? Colors.white
                              : Color(0xFF16324F),
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                        side: BorderSide(
                          color: Color(0xFFD7E9EC),
                        ),
                      );
                    },
                  ),
                ),

                SizedBox(height: 24),

                // عنوان الأطباء
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      '${filteredDoctors.length} أطباء',
                      style: TextStyle(
                        color: Color(0xFF168AAD),
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    Text(
                      'أطباء مقترحون',
                      style: TextStyle(
                        color: Color(0xFF16324F),
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),

                SizedBox(height: 12),

                // قائمة الأطباء
                if (filteredDoctors.isEmpty)
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 40),
                    child: Text(
                      'لا يوجد أطباء مطابقون للبحث',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF6B8793),
                        fontSize: 14,
                      ),
                    ),
                  )
                else
                  ...filteredDoctors.map(
                        (doctor) => doctorCard(doctor),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget doctorCard(Doctor doctor) {
    return GestureDetector(
      // onTap: showComingSoonMessage,
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (context) => doctorDetailsScreen(
              doctor: doctor,
            ),
          ),
        );
      },
      child: Container(
        margin: EdgeInsets.only(bottom: 11),
        padding: EdgeInsets.all(13),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: Color(0xFFD7E9EC),
          ),
        ),
        child: Row(
          children: [
            Icon(
              Icons.chevron_left,
              color: Color(0xFF6B8793),
            ),
            SizedBox(width: 8),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    doctor.name,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xFF16324F),
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4),
                  Text(
                    doctor.specialty,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xFF168AAD),
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 3),
                  Text(
                    doctor.clinic,
                    textAlign: TextAlign.right,
                    style: TextStyle(
                      color: Color(0xFF6B8793),
                      fontSize: 11,
                    ),
                  ),
                  SizedBox(height: 8),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        doctor.experience,
                        style: TextStyle(
                          color: Color(0xFF6B8793),
                          fontSize: 11,
                        ),
                      ),
                      SizedBox(width: 10),
                      Icon(
                        Icons.star,
                        color: Colors.amber,
                        size: 16,
                      ),
                      SizedBox(width: 3),
                      Text(
                        doctor.rating,
                        style: TextStyle(
                          color: Color(0xFF16324F),
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(width: 12),
            Container(
              width: 72,
              height: 84,
              decoration: BoxDecoration(
                color: Color(0xFFE6F4F5),
                borderRadius: BorderRadius.circular(17),
              ),
              child: Icon(
                Icons.person,
                color: Color(0xFF168AAD),
                size: 34,
              ),
            ),
          ],
        ),
      ),
    );
  }
}