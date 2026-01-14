import 'package:flutter/material.dart';


enum ComponentSize {
  small,
  medium,
  large,
}

extension ComponentSizeProperties on ComponentSize {
  
  double get paddingVertical {
    switch (this) {
      case ComponentSize.small:
        return 8;
      case ComponentSize.medium:
        return 12;
      case ComponentSize.large:
        return 12;
    }
  }

  
  double get paddingHorizontal {
    switch (this) {
      case ComponentSize.small:
        return 8;
      case ComponentSize.medium:
        return 24;
      case ComponentSize.large:
        return 28;
    }
  }

  
  double get borderRadius {
    switch (this) {
      case ComponentSize.small:
        return 12;
      case ComponentSize.medium:
        return 16;
      case ComponentSize.large:
        return 16;
    }
  }

  
  double get fontSize {
    switch (this) {
      case ComponentSize.small:
        return 12;
      case ComponentSize.medium:
        return 14;
      case ComponentSize.large:
        return 16;
    }
  }

  
  double get iconSize {
    switch (this) {
      case ComponentSize.small:
        return 16;
      case ComponentSize.medium:
        return 20;
      case ComponentSize.large:
        return 24;
    }
  }

  
  double get cursorHeight {
    switch (this) {
      case ComponentSize.small:
        return 12;
      case ComponentSize.medium:
        return 14;
      case ComponentSize.large:
        return 16;
    }
  }

  
  double get contentPadding {
    switch (this) {
      case ComponentSize.small:
        return 12;
      case ComponentSize.medium:
        return 16;
      case ComponentSize.large:
        return 16;
    }
  }

  
  EdgeInsets get selectionItemPadding {
    switch (this) {
      case ComponentSize.small:
        return const EdgeInsets.symmetric(horizontal: 12, vertical: 8);
      case ComponentSize.medium:
        return const EdgeInsets.symmetric(horizontal: 16, vertical: 12);
      case ComponentSize.large:
        return const EdgeInsets.symmetric(horizontal: 20, vertical: 16);
    }
  }

  
  double get selectionItemSpacing {
    switch (this) {
      case ComponentSize.small:
        return 8;
      case ComponentSize.medium:
        return 12;
      case ComponentSize.large:
        return 16;
    }
  }

  
  double get checkboxSize {
    switch (this) {
      case ComponentSize.small:
        return 16;
      case ComponentSize.medium:
        return 20;
      case ComponentSize.large:
        return 24;
    }
  }
}
