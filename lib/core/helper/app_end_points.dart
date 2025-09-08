class AppEndPoints {
  // static const String baseUrl = 'http://185.137.246.85:9090/api/v1';
  static const String baseUrl = 'http://196.218.112.164/api/v1';
  static const String loginUrl = '$baseUrl/Mob/PortalLogin';
  static const String registerUrl = '$baseUrl/Mob/sendActivationCode';
  static const String categoryDoctors = '$baseUrl/Mob/GetAvailableDoctorsBySpeciality';
  static const String getSpeciality = '$baseUrl/Mob/getMobSpecialty';
  static const String portalUnique = '$baseUrl/MedicalsData/PortalUniqueDoctors';
  static const String fastSearch = '$baseUrl/FastSearch';
  static const String doctorDetails = '$baseUrl/Mob/GetDoctorDetails';
  static const String specialityService = '$baseUrl/ReservationVisit/SpecialityService';
  static const String addDocFav = '$baseUrl/Mob/AddMobDoctorFavorite';
  static const String getDocFav = '$baseUrl/Mob/GetDoctorFavorite';
}
