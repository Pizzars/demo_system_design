import 'dart:async';

import 'package:flutter/material.dart';

class FCountDownAction extends StatefulWidget {
  final bool activeCountDown;
  final int seconds;
  final String textAction;
  final Function onTap;
  final String textCountDown;
  final Function(bool) onFinished;

  const FCountDownAction(
      {super.key,
      required this.seconds,
      required this.textAction,
      required this.onTap,
      required this.textCountDown,
      this.activeCountDown = true,
      required this.onFinished});

  @override
  
  _FCountDownActionState createState() => _FCountDownActionState();
}

class _FCountDownActionState extends State<FCountDownAction> {
  late Timer _timer;
  late int _remainingSeconds = 60;

  @override
  void initState() {
    super.initState();
    _remainingSeconds = widget.seconds;
    _timer = Timer.periodic(const Duration(seconds: 1), _tick);
  }

  @override
  void didUpdateWidget(covariant FCountDownAction oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.activeCountDown) {
      _remainingSeconds = widget.seconds;
      _timer = Timer.periodic(const Duration(seconds: 1), _tick);
    } else {
      _timer.cancel();
    }
  }

  void _tick(Timer timer) {
    setState(() {
      if (_remainingSeconds > 0) {
        _remainingSeconds--;
      } else {
        _timer.cancel();
        widget.onFinished(true);
      }
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int seconds = _remainingSeconds % 60;
    return InkWell(
      
      onTap: () {
        if (_remainingSeconds == 0) {
          widget.onTap();
        }
      },
      child: Text(
        _remainingSeconds > 0
            ? '${widget.textCountDown} 00:${seconds.toString().padLeft(2, '0')}'
            : widget.textAction,
        style: TextStyle(
          color: _remainingSeconds > 0 ? Colors.grey : Colors.blue,
          fontSize: 14,
          fontFamily: "Inter",
          fontWeight: FontWeight.w700,
          height: 1.3,
        ),
      ),
    );
  }
}
