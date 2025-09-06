import 'package:flutter/material.dart';
import 'package:health/feature/auth/presentation/views/login_view.dart';
import 'package:health/feature/auth/presentation/views/sign_up_view.dart';
import 'package:health/feature/account/presentation/views/account_deatails_view.dart';
import 'package:health/feature/home/presentation/views/alerm_view.dart';
import 'package:health/feature/others/presentation/views/contact_us_view.dart';
import 'package:health/feature/doctors/presentation/views/doctor_book_veiw.dart';
import 'package:health/feature/account/presentation/views/favourite_doctors_view.dart';
import 'package:health/feature/home/presentation/views/home_view.dart';
import 'package:health/feature/others/presentation/views/insurance_data_view.dart';
import 'package:health/feature/account/presentation/views/medical_test_view.dart';
import 'package:health/feature/account/presentation/views/my_reservation_view.dart';
import 'package:health/feature/others/presentation/views/other_view.dart';
import 'package:health/feature/account/presentation/views/prescriptions_view.dart';
import 'package:health/feature/home/presentation/views/search_view.dart';
import 'package:health/feature/others/presentation/views/widgets/about_community.dart';
import 'package:health/feature/doctors/presentation/views/widgets/medical_services_doctor.dart';
import 'package:health/feature/home/presentation/views/widgets/medical_specialties.dart';
import 'package:health/feature/onboarding/presentation/views/onboarding_view.dart';

import '../../feature/splash/presentation/views/splash_view.dart';

Route<dynamic> onGenerateRoute(RouteSettings settings) {
  switch (settings.name) {
    case SplashView.routeName:
      return MaterialPageRoute(
        builder: (context) => const SplashView(),
      );
    case OnboardingView.routeName:
      return MaterialPageRoute(
        builder: (context) => const OnboardingView(),
      );
    case SignUpView.routeName:
      return MaterialPageRoute(
        builder: (context) => const SignUpView(),
      );
    case MedicalSpecialties.routeName:
      return MaterialPageRoute(
        builder: (context) => const MedicalSpecialties(),
      );
    case LoginView.routeName:
      return MaterialPageRoute(
        builder: (context) => const LoginView(),
      );
    case DoctorBookVeiw.routeName:
      return MaterialPageRoute(
        builder: (context) => const DoctorBookVeiw(),
      );
    case MedicalServicesDoctor.routeName:
      return MaterialPageRoute(
        builder: (context) => const MedicalServicesDoctor(),
      );
    case AlermView.routeName:
      return MaterialPageRoute(
        builder: (context) => const AlermView(),
      );
    case HomeView.routeName:
      return MaterialPageRoute(
        builder: (context) => const HomeView(),
      );
    case AccountDeatails.routeName:
      return MaterialPageRoute(
        builder: (context) => const AccountDeatails(),
      );
    case MyReservationView.routeName:
      return MaterialPageRoute(
        builder: (context) => const MyReservationView(),
      );
    case OtherView.routeName:
      return MaterialPageRoute(
        builder: (context) => const OtherView(),
      );
    case PrescriptionsView.routeName:
      return MaterialPageRoute(
        builder: (context) => const PrescriptionsView(),
      );
    case FavouriteDoctorsView.routeName:
      return MaterialPageRoute(
        builder: (context) => const FavouriteDoctorsView(),
      );
    case MedicalTestView.routeName:
      return MaterialPageRoute(
        builder: (context) => const MedicalTestView(),
      );
    case ContactUsView.routeName:
      return MaterialPageRoute(
        builder: (context) => const ContactUsView(),
      );
    case AboutCommunity.routeName:
      return MaterialPageRoute(
        builder: (context) => const AboutCommunity(),
      );
    case InsuranceDataView.routeName:
      return MaterialPageRoute(
        builder: (context) => const InsuranceDataView(),
      );
    case SearchView.routeName:
      return MaterialPageRoute(
        builder: (context) => const SearchView(),
      );
    default:
      return MaterialPageRoute(
        builder: (context) => const Scaffold(),
      );
  }
}
