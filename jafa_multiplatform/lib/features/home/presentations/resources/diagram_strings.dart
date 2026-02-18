// d:\2 - Private\Dev\Repositories\jafa\jafa_multiplatform\lib\features\diagram\presentation\resources\diagram_strings.dart

abstract class DiagramStrings {
  // Singleton instance để truy cập nhanh (có thể thay bằng Provider/Bloc sau này)
  static DiagramStrings current = _ViStrings();

  // Hàm đổi ngôn ngữ
  static void switchLanguage(String langCode) {
    if (langCode == 'en') {
      current = _EnStrings();
    } else {
      current = _ViStrings();
    }
  }

  // Định nghĩa các keys
  String get addNode;
  String get askAi;
  String get switchToLight;
  String get switchToDark;
  String get addMemberTitle;
  String get firstNameLabel;
  String get lastNameLabel;
  String get cancel;
  String get add;
  String get alive;
  String get deceased;
  String get errorLoading;
  String get expandedInfo;
}

// Bộ ngôn ngữ Tiếng Việt
class _ViStrings implements DiagramStrings {
  @override String get addNode => "Thêm node";
  @override String get askAi => "Hỏi AI";
  @override String get switchToLight => "Chuyển sang Light Theme";
  @override String get switchToDark => "Chuyển sang Dark Theme";
  @override String get addMemberTitle => "Thêm thành viên mới";
  @override String get firstNameLabel => "Họ (First Name)";
  @override String get lastNameLabel => "Tên (Last Name)";
  @override String get cancel => "Hủy";
  @override String get add => "Thêm";
  @override String get alive => "Còn sống";
  @override String get deceased => "Đã mất";
  @override String get errorLoading => "Lỗi tải dữ liệu: ";
  @override String get expandedInfo => "Thông tin mở rộng tại đây";
}

// Bộ ngôn ngữ Tiếng Anh
class _EnStrings implements DiagramStrings {
  @override String get addNode => "Add Node";
  @override String get askAi => "Ask AI";
  @override String get switchToLight => "Switch to Light Theme";
  @override String get switchToDark => "Switch to Dark Theme";
  @override String get addMemberTitle => "Add New Member";
  @override String get firstNameLabel => "First Name";
  @override String get lastNameLabel => "Last Name";
  @override String get cancel => "Cancel";
  @override String get add => "Add";
  @override String get alive => "Alive";
  @override String get deceased => "Deceased";
  @override String get errorLoading => "Error loading data: ";
  @override String get expandedInfo => "Expanded info here";
}
