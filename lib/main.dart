import 'package:flutter/material.dart';


void main() {
  runApp(const MyApp());
}


class MyApp extends StatelessWidget {
  const MyApp({super.key});


  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Create Account',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color.fromARGB(255, 255, 255, 255),
        ),
      ),
      home: const SignUpPage(),
    );
  }
}


// MAIN SIGN UP SCREEN ---------------------------------------------------------
class SignUpPage extends StatefulWidget {
  const SignUpPage({super.key});


  @override
  State<SignUpPage> createState() => _SignUpPageState();
}


class _SignUpPageState extends State<SignUpPage> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();


  String _gender = 'Male';
  bool _termsAgreed = false;
  double _volume = 50;
  DateTime? _birthdate;


  String _buttonText = "Sign Up";
  Color _buttonColor = const Color.fromARGB(255, 33, 150, 243);


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Container(
                height: 1100,
                width: 600,
                margin: EdgeInsets.only(top: 40),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: const Color.fromARGB(255, 11, 55, 90),
                ),
                child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    alignment: Alignment.topCenter,
                    margin: const EdgeInsets.only(top: 10),
                    child: const Text(
                      "Create Account",
                      style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: Colors.white),
                    ),
                  ),
                  Container(
                    alignment: Alignment.topCenter,
                    margin: const EdgeInsets.only(top: 10),
                    child: const Text(
                      "Fill your information below",
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.grey,
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  Center(
                    child: SizedBox(
                      width: 550,
                      child: Form(
                        key: _formKey,
                        child: Column(
                          children: [
                            CustomTextfield(
                              label: "Name",
                              placeholder: "Ex. Mikaela Doe",
                              controller: _nameController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Full name cannot be left empty';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 15),
                            CustomTextfield(
                              label: "Email Address",
                              placeholder: "example@gmail.com",
                              controller: _emailController,
                              validator: (value) {
                                if (value == null || value.isEmpty) {
                                  return 'Email address cannot be left empty';
                                }
                                if (!value.contains('@') ||
                                    !value.contains('.')) {
                                  return 'Enter a valid email address';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 15),
                            const AccountType(),
                            const SizedBox(height: 15),
                            CustomTextfield(
                              label: "Password",
                              placeholder: "",
                              isPassword: true,
                              controller: _passwordController,
                              validator: (value) {
                                if (value == null || value.length < 6) {
                                  return 'Password must be at least 6 characters long';
                                }
                                return null;
                              },
                            ),
                            const SizedBox(height: 15),
                            GenderSelection(
                              selectedGender: _gender,
                              onChanged: (value) {
                                setState(() {
                                  _gender = value!;
                                });
                              },
                            ),
                            const SizedBox(height: 15),
                            DatePickerField(
                              selectedDate: _birthdate,
                              onDateSelected: (date) {
                                setState(() {
                                  _birthdate = date;
                                });
                              },
                            ),
                            const SizedBox(height: 15),
                            NotificationVolumeSlider(
                              value: _volume,
                              onChanged: (val) {
                                setState(() {
                                  _volume = val;
                                });
                              },
                            ),
                            const SizedBox(height: 15),
                            FormField<bool>(
                              initialValue: _termsAgreed,
                              validator: (value) {
                                if (!_termsAgreed) {
                                  return 'You must agree to the Terms and Conditions';
                                }
                                return null;
                              },
                              builder: (state) {
                                return Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      margin: const EdgeInsets.symmetric(
                                        horizontal: 50,
                                      ),
                                      child: Row(
                                        children: [
                                          Checkbox(
                                            value: _termsAgreed,
                                            onChanged: (value) {
                                              setState(() {
                                                _termsAgreed = value ?? false;
                                                state.didChange(value);
                                              });
                                            },

                                            side: const BorderSide(
                                              color: Colors.white, 
                                              width: 2.0,         
                                            ),
                                          ),
                                          const Text(
                                            "I agree to the Terms and Conditions",
                                            style: TextStyle(
                                              fontSize: 12,
                                              fontWeight: FontWeight.bold,
                                              color: Colors.white
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    if (state.hasError)
                                      Container(
                                        margin: const EdgeInsets.only(left: 65,top: 5,
                                        ),
                                        child: Text(
                                          state.errorText!,
                                          style: const TextStyle(
                                            color: const Color.fromARGB(255, 255, 159, 152,
                                            ),
                                            fontSize: 12,
                                          ),
                                        ),
                                      ),
                                  ],
                                );
                              },
                            ),
                            const SizedBox(height: 25),
                            GestureDetector(
                              onTap: () {
                                if (_formKey.currentState!.validate()) {
                                  setState(() {
                                    _buttonColor = Colors.green;
                                    _buttonText = "Single Tap Detected!";
                                  });
                                }
                              },
                              onDoubleTap: () {
                                if (_formKey.currentState!.validate()) {
                                  setState(() {
                                    _buttonColor = Colors.orange;
                                    _buttonText = "Double Tap Detected!";
                                  });
                                }
                              },
                              onLongPress: () {
                                if (_formKey.currentState!.validate()) {
                                  setState(() {
                                    _buttonColor = Colors.red;
                                    _buttonText = "Long Press Detected!";
                                  });
                                }
                              },
                              child: Container(
                                height: 50,
                                width: 450,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 50,
                                ),
                                decoration: BoxDecoration(
                                  color: _buttonColor,
                                  borderRadius: BorderRadius.circular(10),
                                ),
                                alignment: Alignment.center,
                                child: Text(
                                  _buttonText,
                                  style: const TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 16,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 50),
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}


// REUSABLE TEXTFIELD ----------------------------------------------------------
class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    required this.label,
    required this.placeholder,
    this.isPassword = false,
    this.controller,
    this.validator,
  });


  final String label;
  final String placeholder;
  final bool isPassword;
  final TextEditingController? controller;
  final String? Function(String?)? validator;


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: const EdgeInsets.only(left: 50),
          child: Text(
            label,
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 24, left: 50, right: 50),
          child: TextFormField(
            controller: controller,
            obscureText: isPassword,
            validator: validator,
            decoration: InputDecoration(
              errorStyle: TextStyle(color: const Color.fromARGB(255, 255, 159, 152)),
              hintText: placeholder,
              hintStyle: const TextStyle(
                fontSize: 12,
                color: Color.fromARGB(255, 119, 119, 119),
              ),
              fillColor: const Color.fromARGB(228, 255, 254, 254),
              filled: true,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}


// DROPDOWN | ACCOUNT TYOE -----------------------------------------------------
class AccountType extends StatefulWidget {
  const AccountType({super.key});


  @override
  State<StatefulWidget> createState() => AccountTypeState();
}


class AccountTypeState extends State<AccountType> {
  String? selectedAccount;


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: const EdgeInsets.only(left: 50),
          child: const Text(
            "Account Type",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 24, left: 50, right: 50),
          child: DropdownButtonFormField<String>(
            value: selectedAccount,
            hint: const Text("Select Account"),
            decoration: InputDecoration(
              filled: true,
              fillColor: const Color.fromARGB(228, 255, 254, 254),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide.none,
              ),
            ),
            items: const [
              DropdownMenuItem(
                value: "Regular Account",
                child: Text("Regular"),
              ),
              DropdownMenuItem(value: "VIP Account", child: Text("VIP")),
            ],
            onChanged: (value) {
              setState(() {
                selectedAccount = value;
              });
            },
          ),
        ),
      ],
    );
  }
}


// RADIO BUTTON | GENDER -------------------------------------------------------
class GenderSelection extends StatelessWidget {
  const GenderSelection({
    super.key,
    required this.selectedGender,
    required this.onChanged,
  });


  final String selectedGender;
  final ValueChanged<String?> onChanged;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: const EdgeInsets.only(left: 50),
          child: const Text(
            "Gender",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 5, left: 35, right: 50),
          child: Row(
            children: [
              Expanded(
                child: RadioListTile<String>(
                  title: const Text("Male", style: TextStyle(fontSize: 12, color: Colors.white)),
                  value: "Male",
                  groupValue: selectedGender,
                  onChanged: onChanged,
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: const Text("Female", style: TextStyle(fontSize: 12, color: Colors.white)),
                  value: "Female",
                  groupValue: selectedGender,
                  onChanged: onChanged,
                ),
              ),
              Expanded(
                child: RadioListTile<String>(
                  title: const Text(
                    "Prefer not to say",
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                  value: "Prefer not to say",
                  groupValue: selectedGender,
                  onChanged: onChanged,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}


// DATE PICKER | BIRTHDAY ------------------------------------------------------
class DatePickerField extends StatelessWidget {
  const DatePickerField({
    super.key,
    required this.selectedDate,
    required this.onDateSelected,
  });


  final DateTime? selectedDate;
  final ValueChanged<DateTime> onDateSelected;


  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: const EdgeInsets.only(left: 50),
          child: const Text(
            "Birthdate",
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Container(
          height: 50,
          width: 450,
          margin: const EdgeInsets.only(top: 24, left: 50, right: 50),
          child: InkWell(
            onTap: () async {
              DateTime? picked = await showDatePicker(
                context: context,
                initialDate: DateTime(2000),
                firstDate: DateTime(1900),
                lastDate: DateTime.now(),
              );
              if (picked != null) {
                onDateSelected(picked);
              }
            },
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              decoration: BoxDecoration(
                color: const Color.fromARGB(228, 255, 254, 254),
                borderRadius: BorderRadius.circular(10),
              ),
              alignment: Alignment.centerLeft,
              child: Text(
                selectedDate == null
                    ? "Select Date of Birth"
                    : "${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}",
                style: TextStyle(
                  fontSize: 12,
                  color: selectedDate == null
                      ? const Color.fromARGB(255, 131, 131, 131)
                      : Colors.black,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}


// SLIDER | VOULME -------------------------------------------------------------
class NotificationVolumeSlider extends StatelessWidget {
  const NotificationVolumeSlider({
    super.key,
    required this.value,
    required this.onChanged,
  });


  final double value;
  final ValueChanged<double> onChanged;


  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          alignment: Alignment.topLeft,
          margin: const EdgeInsets.only(left: 50),
          child: Text(
            "Notification Volume (${value.round()})",
            style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        Container(
          margin: const EdgeInsets.only(top: 5, left: 35, right: 35),
          child: Slider(
            value: value,
            min: 0,
            max: 100,
            divisions: 100,
            label: value.round().toString(),
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}



