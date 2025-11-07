import 'package:flutter/material.dart';
import 'package:movie_profile_sceen/app_assets/app_color.dart';
import 'package:movie_profile_sceen/app_assets/app_images.dart';

class EditProfile extends StatefulWidget {
  static const String routeName = "edit";

  const EditProfile({super.key});

  @override
  State<EditProfile> createState() => _EditProfileState();
}

class _EditProfileState extends State<EditProfile> {
  TextEditingController textController = TextEditingController();
  TextEditingController numberController = TextEditingController();
  GlobalKey<FormState> formKey = GlobalKey<FormState>();
  String selectedAvatar = AppImages.male4;

  final List<String> avatars = [
    AppImages.female1,
    AppImages.female2,
    AppImages.female3,
    AppImages.male1,
    AppImages.male2,
    AppImages.male3,
    AppImages.female4,
    AppImages.male4,
    AppImages.male5,
  ];
  void _showAvatarPicker() {
    showModalBottomSheet(
      context: context,
      backgroundColor: AppColors.black,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return Container(
          padding: EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 40,
                height: 4,
                margin: EdgeInsets.only(bottom: 20),
                decoration: BoxDecoration(
                  color: AppColors.white,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
              SizedBox(height: 20),
              GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 3,
                  crossAxisSpacing: 16,
                  mainAxisSpacing: 16,
                  childAspectRatio: 1,
                ),
                itemCount: avatars.length,
                itemBuilder: (context, index) {
                  bool isSelected = selectedAvatar == avatars[index];
                  return InkWell(
                    onTap: () {
                      setState(() {
                        selectedAvatar = avatars[index];
                      });
                      Navigator.pop(context);
                    },
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(16),
                        border: Border.all(
                          color: isSelected ? AppColors.gold : AppColors.white,
                          width: isSelected ? 3 : 2,
                        ),
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(14),
                        child: Image.asset(
                          avatars[index],
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                  );
                },
              ),
              SizedBox(height: 20),
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.black,
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: Icon(Icons.arrow_back, color: AppColors.gold),
        ),
        backgroundColor: AppColors.black,
        centerTitle: true,
        title: Text(
          "Pick Avatar",
          style: TextStyle(color: AppColors.gold, fontSize: 20),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              SizedBox(height: 20),
              InkWell(
                onTap: _showAvatarPicker,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(color: AppColors.gold, width: 3),
                  ),
                  child: ClipOval(
                    child: Image.asset(
                      selectedAvatar,
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 30),

              TextFormField(
                controller: textController,
                style: TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  fillColor: AppColors.gray,
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.person, color: AppColors.white),
                  hintText: "John Safwat",
                  hintStyle: TextStyle(color: AppColors.white.withAlpha(90)),
                ),
              ),
              SizedBox(height: 15),

              TextFormField(
                controller: numberController,
                style: TextStyle(color: AppColors.white),
                decoration: InputDecoration(
                  fillColor: AppColors.gray,
                  filled: true,
                  enabledBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  focusedBorder: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(20),
                    borderSide: BorderSide.none,
                  ),
                  prefixIcon: Icon(Icons.call, color: AppColors.white),
                  hintText: "01200000000",
                  hintStyle: TextStyle(color: AppColors.white.withAlpha(90)),
                ),
              ),
              SizedBox(height: 10),

              Align(
                alignment: Alignment.centerLeft,
                child: TextButton(
                  onPressed: () {},
                  child: Text(
                    "Reset Password",
                    style: TextStyle(color: AppColors.white),
                  ),
                ),
              ),

              Spacer(),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    backgroundColor: AppColors.red,
                  ),
                  onPressed: () {},
                  child: Text(
                    'Delete Account',
                    style: TextStyle(fontSize: 18, color: AppColors.white),
                  ),
                ),
              ),
              SizedBox(height: 15),

              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    padding: EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                    backgroundColor: AppColors.gold,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  onPressed: () {},
                  child: Text(
                    'Update Data',
                    style: TextStyle(fontSize: 18, color: AppColors.black),
                  ),
                ),
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }
}