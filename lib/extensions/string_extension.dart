extension StringExtension on String? {
  String capitalize() {
    if (this == null || this == '') {
      return '--';
    }

    
    List<String> capitalizedText = this!.toLowerCase().split('');

    
    RegExp regex = RegExp('^[!¿¡?.;]');

    for (var i = 0; i < capitalizedText.length; i++) {
      
      capitalizedText[0] = capitalizedText.first.toUpperCase();

      
      
      if (i > 1) {
        
        if (regex.hasMatch(this![(i - 1)])) {
          capitalizedText[i] = capitalizedText[i].toUpperCase();

          
        } else if (this![(i - 1)] == ' ') {
          if (regex.hasMatch(this![(i - 2)])) {
            capitalizedText[i] = capitalizedText[i].toUpperCase();
          }
        }
      } else {}
    }

    
    return capitalizedText.join();
  }

  String initials({int lenght = 2}) {
    if (this == null || this == '') {
      return '--';
    }
    List<String> names = [];

    for (var char in ['_', ' - ', ' ']) {
      if (this!.contains(char)) {
        names = this!.toUpperCase().split(char);
      }
    }
    if (names.length > 1) {
      return names
          .map((e) => e.isNotEmpty ? e[0] : '')
          .take(lenght)
          .join()
          .toUpperCase();
    }

    return this!.substring(0, lenght).toUpperCase();
  }

  String? trySubstring(int start, [int? end]) {
    if (this == null || this == '') {
      return this;
    }

    var end0 = end ?? this!.length;

    return this!.length > end0
        ? this!.substring(start, end0)
        : this!.substring(start, this!.length);
  }
}
