import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:health/core/custom_phone_text_field.dart';
import 'package:health/core/services/api.dart';
import 'package:health/core/shared/custom_circle.dart';
import 'package:health/core/shared/custom_drop_down.dart';
import 'package:health/core/utils/app_assets.dart';
import 'package:health/core/utils/font_stayles.dart';
import 'package:health/core/utils/validators.dart';
import 'package:health/feature/auth/data/models/contract_model.dart';
import 'package:health/feature/auth/data/models/job_model.dart';
import 'package:health/feature/auth/data/models/nationality_model.dart';
import 'package:health/feature/auth/data/models/register_patient_model.dart';
import 'package:health/feature/auth/presentation/cubit/cubit/sign_up_cubit.dart';
import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
import 'package:health/core/custom_text_field.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';

import '../../cubit/cubit/sign_up_state.dart';

class SignUpViewBody extends StatefulWidget {
  const SignUpViewBody({super.key});

  @override
  State<SignUpViewBody> createState() =>
      _SignUpViewBodyState();
}

class _SignUpViewBodyState extends State<SignUpViewBody> {
  String? selectedNationality;
  TextEditingController birthDateController =
      TextEditingController();
  final TextEditingController idController =
      TextEditingController();
  final TextEditingController nameController =
      TextEditingController();
  final TextEditingController phoneController =
      TextEditingController();
  final TextEditingController addressController =
      TextEditingController();
  final TextEditingController passwordController =
      TextEditingController();

  List<NationalityModel> nationalities = [];
  bool isLoading = true;
  List<JobModel> jobs = [];
  JobModel? selectedJob;
  List<Contract> contracts = [];
  Contract? selectedContract;
  String? selectedContractName;
  String selectedGender = "ذكر";

  @override
  void initState() {
    super.initState();
    _loadNationalities();
    _loadJobs();
    _loadContracts();
  }

  Future<void> _loadContracts() async {
    try {
      final fetchedContracts =
          await ApiServices.fetchContracts();
      setState(() {
        contracts = fetchedContracts;
      });
    } catch (e) {
      print("❌ Error fetching contracts: $e");
    }
  }

  Future<void> _loadNationalities() async {
    try {
      final data = await ApiServices().fetchNationalities();
      setState(() {
        nationalities = data
            .map((item) => NationalityModel.fromJson(item))
            .toList();
        isLoading = false;
      });
    } catch (e) {
      setState(() => isLoading = false);
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text("خطأ في تحميل الجنسيات: $e"),
        ),
      );
    }
  }

  Future<void> _loadJobs() async {
    final api = ApiServices();
    final data = await api.fetchJobs();
    setState(() {
      jobs = data;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: EdgeInsets.only(bottom: 120.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: [
                LoginViewBodyHeader(title: 'تسجيل ملف طبي'),
                SizedBox(height: 31.h),
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16.0,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.end,
                    children: [
                      Text(
                        'الهوية الوطنية/ الإقامة',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomTextField(
                        controller: idController,
                        validator:
                            Validators.nationalIdValidator,
                        hintText: 'الهوية الوطنية/ الإقامة',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الاسم بالكامل',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomTextField(
                        controller: nameController,
                        validator: Validators.nameValidator,
                        hintText: 'الاسم بالكامل',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الهاتف',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6.h),
                      CustomInputTextField(
                        method: LoginMethod.phone,
                        controller: phoneController,
                      ),
                      SizedBox(height: 10),
                      Text(
                        'تاريخ الميلاد',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      Row(
                        children: [
                          Text('انثي'),
                          SizedBox(width: 16.w),
                          CustomCircle(
                            isSelected:
                                selectedGender == 'انثي',
                            onTap: () => setState(
                              () => selectedGender = 'انثي',
                            ),
                          ),
                          SizedBox(width: 8),
                          Text('ذكر'),
                          SizedBox(width: 16.w),
                          CustomCircle(
                            isSelected:
                                selectedGender == 'ذكر',
                            onTap: () => setState(
                              () => selectedGender = 'ذكر',
                            ),
                          ),
                          SizedBox(width: 8),
                          Expanded(
                            child: CustomTextField(
                              readOnly: true,
                              onTap: () async {
                                DateTime? pickedDate =
                                    await showDatePicker(
                                      context: context,
                                      initialDate:
                                          DateTime.now(),
                                      firstDate: DateTime(
                                        1900,
                                      ),
                                      lastDate: DateTime(
                                        2100,
                                      ),
                                    );
                                if (pickedDate != null) {
                                  setState(() {
                                    birthDateController
                                            .text =
                                        "${pickedDate.year}-${pickedDate.month.toString().padLeft(2, '0')}-${pickedDate.day.toString().padLeft(2, '0')}";
                                  });
                                }
                              },
                              controller:
                                  birthDateController,
                              hintText: 'التاريخ',
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10),
                      Text(
                        'العنوان بالكامل',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomTextField(
                        controller: addressController,
                        validator:
                            Validators.addressValidator,
                        hintText: 'اكتب العنوان بالكامل',
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الجنسية',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "اختر الجنسية",
                        selectedValue: selectedNationality,
                        items: nationalities
                            .map((e) => e.nameAr)
                            .toList(),
                        onChanged: (val) => setState(
                          () => selectedNationality = val,
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الوظيفة',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "اختر الوظيفة",
                        selectedValue: selectedJob?.nameAr,
                        items: jobs
                            .map((j) => j.nameAr)
                            .toList(),
                        onChanged: (value) => setState(
                          () =>
                              selectedJob = jobs.firstWhere(
                                (j) => j.nameAr == value,
                              ),
                        ),
                      ),
                      SizedBox(height: 10),
                      Text(
                        'التعاقد',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomDropdownButton(
                        label: "اختر التعاقد",
                        selectedValue: selectedContractName,
                        items: contracts
                            .map((c) => c.nameAr)
                            .toList(),
                        onChanged: (value) {
                          setState(() {
                            selectedContractName = value;
                            selectedContract = contracts
                                .firstWhere(
                                  (c) => c.nameAr == value,
                                );
                          });
                        },
                      ),
                      SizedBox(height: 10),
                      Text(
                        'الرقم السري',
                        style: FontStyles.font14bold,
                      ),
                      SizedBox(height: 6),
                      CustomTextField(
                        controller: passwordController,
                        validator:
                            Validators.passwordValidator,
                        hintText: 'اكتب الرقم السري',
                      ),
                      SizedBox(height: 20),
                      BlocConsumer<
                        SignUpCubit,
                        SignUpState
                      >(
                        listener: (context, state) {
                          if (state is SignUpSuccess) {
                            if (state.response.success) {
                              Navigator.pushReplacement(
                                context,
                                MaterialPageRoute(
                                  builder: (_) =>
                                      HomeView(),
                                ),
                              );
                            } else {
                              ScaffoldMessenger.of(
                                context,
                              ).showSnackBar(
                                SnackBar(
                                  content: Text(
                                    state
                                            .response
                                            .message ??
                                        "حدث خطأ",
                                  ),
                                ),
                              );
                            }
                          } else if (state is SignUpError) {
                            ScaffoldMessenger.of(
                              context,
                            ).showSnackBar(
                              SnackBar(
                                content: Text(
                                  "❌ ${state.message}",
                                ),
                              ),
                            );
                          }
                        },
                        builder: (context, state) {
                          return CustomButton(
                            onTap: () {
                              // ✅ Validation
                              final nationalIdError =
                                  Validators.nationalIdValidator(
                                    idController.text,
                                  );
                              final nameError =
                                  Validators.nameValidator(
                                    nameController.text,
                                  );
                              final phoneError =
                                  Validators.phoneValidator(
                                    phoneController.text,
                                  );
                              final addressError =
                                  Validators.addressValidator(
                                    addressController.text,
                                  );
                              final passwordError =
                                  Validators.passwordValidator(
                                    passwordController.text,
                                  );

                              if (nationalIdError != null ||
                                  nameError != null ||
                                  phoneError != null ||
                                  addressError != null ||
                                  passwordError != null ||
                                  selectedNationality ==
                                      null ||
                                  selectedJob == null ||
                                  selectedContract ==
                                      null ||
                                  birthDateController
                                      .text
                                      .isEmpty) {
                                ScaffoldMessenger.of(
                                  context,
                                ).showSnackBar(
                                  SnackBar(
                                    content: Text(
                                      nationalIdError ??
                                          nameError ??
                                          phoneError ??
                                          addressError ??
                                          passwordError ??
                                          "يرجى تعبئة جميع الحقول بشكل صحيح",
                                    ),
                                  ),
                                );
                                return;
                              }

                              final request = SignUpRequest(
                                mobile:
                                    phoneController.text,
                                username:
                                    nameController.text,
                                password:
                                    passwordController.text,
                                fullNameAr:
                                    nameController.text,
                                fullAddressAr:
                                    addressController.text,
                                identityValue:
                                    idController.text,
                                contractId:
                                    selectedContract!.code
                                        .toString(),
                                birthDate:
                                    birthDateController
                                        .text,
                                gender:
                                    selectedGender == 'ذكر'
                                    ? 1
                                    : 2,
                                nationalityId: nationalities
                                    .firstWhere(
                                      (n) =>
                                          n.nameAr ==
                                          selectedNationality!,
                                    )
                                    .code,
                                job: selectedJob!.code
                                    .toString(),
                                fullNameEn: '',
                                identityType: '',
                              );

                              print(
                                '✅ Sign Up Request: ${request.toJson()}',
                              );
                              context
                                  .read<SignUpCubit>()
                                  .signUp(request);
                            },
                            text: state is SignUpLoading
                                ? "جارٍ التسجيل..."
                                : "تسجيل حساب",
                            color: Color(0xff1CAED7),
                            textColor: Colors.white,
                          );
                        },
                      ),
                      SizedBox(height: 20),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.bottomLeft,
            child: Image.asset(
              AppAssets.loginBottomShape,
              width: 113.w,
              height: 100.h,
              fit: BoxFit.cover,
            ),
          ),
        ],
      ),
    );
  }
}


















// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';


// import 'package:flutter_screenutil/flutter_screenutil.dart';
// import 'package:health/core/custom_phone_text_field.dart';
// import 'package:health/core/services/api.dart';
// import 'package:health/core/shared/custom_circle.dart';
// import 'package:health/core/shared/custom_drop_down.dart';
// import 'package:health/core/utils/app_assets.dart';
// import 'package:health/core/utils/font_stayles.dart';
// import 'package:health/core/utils/validators.dart';
// import 'package:health/feature/auth/data/models/contract_model.dart';
// import 'package:health/feature/auth/data/models/job_model.dart';
// import 'package:health/feature/auth/data/models/nationality_model.dart';
// import 'package:health/feature/auth/data/models/register_patient_model.dart';
// import 'package:health/feature/auth/presentation/cubit/cubit/sign_up_cubit.dart';
// import 'package:health/feature/auth/presentation/views/widgets/custom_button.dart';
// import 'package:health/feature/auth/presentation/views/widgets/login_view_body_header.dart';
// import 'package:health/core/custom_text_field.dart';
// import 'package:health/feature/home/presentation/views/home_view.dart';

// class SignUpViewBody extends StatefulWidget {
//   const SignUpViewBody({super.key});

//   @override
//   State<SignUpViewBody> createState() =>
//       _SignUpViewBodyState();
// }

// class _SignUpViewBodyState extends State<SignUpViewBody> {
//   String? selectedNationality;
//   TextEditingController birthDateController =
//       TextEditingController();
//   final TextEditingController idController =
//       TextEditingController();
//   final TextEditingController nameController =
//       TextEditingController();
//   final TextEditingController phoneController =
//       TextEditingController();
//   final TextEditingController addressController =
//       TextEditingController();
//   final TextEditingController passwordController =
//       TextEditingController();
//   List<NationalityModel> nationalities = [];
//   bool isLoading = true;
//   List<JobModel> jobs = [];
//   JobModel? selectedJob;
//   List<Contract> contracts = [];
//   Contract? selectedContract;
//   String? selectedContractName;
//   String? selectedGender = "ذكر";
//   @override
//   void initState() {
//     super.initState();
//     _loadNationalities();
//     _loadJobs();
//     _loadContracts();
//   }

//   Future<void> _loadContracts() async {
//     try {
//       final fetchedContracts =
//           await ApiServices.fetchContracts();

//       setState(() {
//         contracts = fetchedContracts;
//       });
//     } catch (e) {
//       print("❌ Error fetching contracts: $e");
//     }
//   }

//   Future<void> _loadNationalities() async {
//     try {
//       final data = await ApiServices().fetchNationalities();
//       setState(() {
//         nationalities = data
//             .map((item) => NationalityModel.fromJson(item))
//             .toList();
//         isLoading = false;
//       });
//     } catch (e) {
//       setState(() => isLoading = false);
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text("خطأ في تحميل الجنسيات: $e"),
//         ),
//       );
//     }
//   }

//   Future<void> _loadJobs() async {
//     final api = ApiServices();
//     final data = await api.fetchJobs();
//     setState(() {
//       jobs = data;
//     });
//   }

//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => SignUpCubit(ApiServices()),
//       child: Scaffold(
//         body: Stack(
//           children: [
//             // Scrollable content
//             SingleChildScrollView(
//               padding: EdgeInsets.only(bottom: 120.h),
//               child: Column(
//                 crossAxisAlignment: CrossAxisAlignment.end,
//                 children: [
//                   LoginViewBodyHeader(
//                     title: 'تسجيل ملف طبي',
//                   ),
//                   SizedBox(height: 31.h),
//                   Padding(
//                     padding: const EdgeInsets.symmetric(
//                       horizontal: 16.0,
//                     ),
//                     child: Column(
//                       crossAxisAlignment:
//                           CrossAxisAlignment.end,
//                       children: [
//                         Text(
//                           'الهوية الوطنية/ الإقامة',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6.h),
//                         CustomTextField(
//                           controller: idController,
//                           validator: Validators
//                               .nationalIdValidator,
//                           hintText:
//                               'الهوية الوطنية/ الإقامة',
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'الاسم بالكامل',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6.h),
//                         CustomTextField(
//                           controller: nameController,
//                           validator:
//                               Validators.nameValidator,
//                           hintText: 'الاسم بالكامل',
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'الهاتف',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6.h),
//                         CustomInputTextField(
//                           method: LoginMethod.phone,
//                           controller: phoneController,
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'تاريخ الميلاد',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         Row(
//                           children: [
//                             Text('انثي'),
//                             SizedBox(width: 16.w),
//                             CustomCircle(
//                               isSelected:
//                                   selectedGender == 'انثي',
//                               onTap: () {
//                                 setState(() {
//                                   selectedGender = 'انثي';
//                                 });
//                               },
//                             ),
//                             SizedBox(width: 8),
//                             Text('ذكر'),
//                             SizedBox(width: 16.w),
//                             CustomCircle(
//                               isSelected:
//                                   selectedGender == 'ذكر',
//                               onTap: () {
//                                 setState(() {
//                                   selectedGender = 'ذكر';
//                                 });
//                               },
//                             ),
//                             SizedBox(width: 8),

//                             Expanded(
//                               child: CustomTextField(
//                                 readOnly: true,
//                                 onTap: () async {
//                                   DateTime? pickedDate =
//                                       await showDatePicker(
//                                         context: context,
//                                         initialDate:
//                                             DateTime.now(),
//                                         firstDate: DateTime(
//                                           1900,
//                                         ),
//                                         lastDate: DateTime(
//                                           2100,
//                                         ),
//                                       );

//                                   if (pickedDate != null) {
//                                     setState(() {
//                                       birthDateController
//                                               .text =
//                                           "${pickedDate.year}-${pickedDate.month}-${pickedDate.day}";
//                                     });
//                                   }
//                                 },
//                                 controller:
//                                     birthDateController,
//                                 hintText: 'التاريخ',
//                               ),
//                             ),
//                           ],
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'العنوان بالكامل',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         CustomTextField(
//                           controller: addressController,
//                           validator:
//                               Validators.addressValidator,
//                           hintText: 'اكتب العنوان بالكامل',
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'الجنسية',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         CustomDropdownButton(
//                           label: "اختر الجنسية",
//                           selectedValue:
//                               selectedNationality,
//                           items: nationalities
//                               .map((e) => e.nameAr)
//                               .toList(),
//                           onChanged: (val) {
//                             setState(() {
//                               selectedNationality = val;
//                             });
//                           },
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'الوظيفة',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         CustomDropdownButton(
//                           label: "اختر الوظيفة",
//                           selectedValue:
//                               selectedJob?.nameAr,
//                           items: jobs
//                               .map((j) => j.nameAr)
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedJob = jobs.firstWhere(
//                                 (j) => j.nameAr == value,
//                               );
//                             });
//                           },
//                         ),

//                         SizedBox(height: 10),
//                         Text(
//                           'التعاقد',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         CustomDropdownButton(
//                           label: "اختر التعاقد",
//                           selectedValue:
//                               selectedContractName,
//                           items: contracts
//                               .map((c) => c.nameAr)
//                               .toList(),
//                           onChanged: (value) {
//                             setState(() {
//                               selectedContractName = value;
//                               selectedContract = contracts
//                                   .firstWhere(
//                                     (c) =>
//                                         c.nameAr == value,
//                                   );
//                             });
//                           },
//                         ),
//                         SizedBox(height: 10),
//                         Text(
//                           'الرقم السري',
//                           style: FontStyles.font14bold,
//                         ),
//                         SizedBox(height: 6),
//                         CustomTextField(
//                           controller: passwordController,
//                           validator:
//                               Validators.passwordValidator,
//                           hintText: 'اكتب الرقم السري',
//                         ),
//                         SizedBox(height: 20),
//                         CustomButton(
//                           onTap: () {
//                             // 1- validation
//                             final nationalIdError =
//                                 Validators.nationalIdValidator(
//                                   idController.text,
//                                 );
//                             final nameError =
//                                 Validators.nameValidator(
//                                   nameController.text,
//                                 );
//                             final phoneError =
//                                 Validators.phoneValidator(
//                                   phoneController.text,
//                                 );
//                             final addressError =
//                                 Validators.addressValidator(
//                                   addressController.text,
//                                 );
//                             final passwordError =
//                                 Validators.passwordValidator(
//                                   passwordController.text,
//                                 );

//                             if (nationalIdError != null ||
//                                 nameError != null ||
//                                 phoneError != null ||
//                                 addressError != null ||
//                                 passwordError != null ||
//                                 selectedNationality ==
//                                     null ||
//                                 selectedJob == null ||
//                                 selectedContract == null ||
//                                 selectedGender == null ||
//                                 birthDateController
//                                     .text
//                                     .isEmpty) {
//                               ScaffoldMessenger.of(
//                                 context,
//                               ).showSnackBar(
//                                 SnackBar(
//                                   content: Text(
//                                     "يرجى تعبئة جميع الحقول بشكل صحيح",
//                                   ),
//                                 ),
//                               );
//                               return;
//                             }

//                             // تحويل النص الموجود في birthDateController إلى DateTime
//                             DateTime birthDate =
//                                 DateTime.tryParse(
//                                   birthDateController.text,
//                                 ) ??
//                                 DateTime.now();

//                             // 2- ارسال البيانات لل Cubit
//                             final request = SignUpRequest(
//                               mobile: phoneController.text,
//                               username: nameController.text,
//                               password:
//                                   passwordController.text,
//                               fullNameAr:
//                                   nameController.text,
//                               fullAddressAr:
//                                   addressController.text,
//                               identityValue:
//                                   idController.text,
//                               contractId: selectedContract!
//                                   .code
//                                   .toString(),
//                               birthDate: birthDate
//                                   .toIso8601String(),
//                               gender:
//                                   selectedGender == 'ذكر'
//                                   ? 1
//                                   : 2,
//                               nationalityId:
//                                   selectedNationality!.id.,
//                               job: selectedJob!.code
//                                   .toString(),
//                               fullNameEn: '',
//                               identityType: '',
//                             );

//                             context
//                                 .read<SignUpCubit>()
//                                 .signUp(request);
//                           },
//                           text: 'تسجيل حساب',
//                           color: Color(0xff1CAED7),
//                           textColor: Colors.white,
//                         ),
//                         SizedBox(height: 20),
//                       ],
//                     ),
//                   ),
//                 ],
//               ),
//             ),

//             Align(
//               alignment: Alignment.bottomLeft,
//               child: Image.asset(
//                 AppAssets.loginBottomShape,
//                 width: 113.w,
//                 height: 100.h,
//                 fit: BoxFit.cover,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
