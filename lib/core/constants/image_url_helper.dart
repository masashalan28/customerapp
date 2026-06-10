// class ImageUrlHelper {
//   static const String emulatorBaseUrl = "http://10.0.2.2:8000";
//   static const String windowsBaseUrl = "http://127.0.0.1:8000";

//   static String fixImageUrl(String? rawUrl) {
//     if (rawUrl == null || rawUrl.trim().isEmpty) return "";

//     var url = rawUrl.trim();

//     // مهم جداً
//     url = url.replaceAll("\\", "/");

//     // إذا الرابط كامل من الباك
//     if (url.startsWith("http://") || url.startsWith("https://")) {
//       return url
//           .replaceAll("127.0.0.1", "10.0.2.2")
//           .replaceAll("\\", "/");
//     }

//     // إذا الباك رجع path فقط مثل assets/media/food/4.jpg
//     if (url.startsWith("/")) {
//       url = url.substring(1);
//     }

//     return "$emulatorBaseUrl/$url";
//   }
// }

