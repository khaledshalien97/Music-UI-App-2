 import 'package:flutter/material.dart';

Column sliderTheme(BuildContext context) {
    return Column(
      children: [
        SliderTheme(
                  data: SliderTheme.of(context).copyWith(
                    trackHeight: 3,
                    thumbShape: const RoundSliderThumbShape(
                      enabledThumbRadius: 7,
                    ),
                    overlayShape: const RoundSliderOverlayShape(
                      overlayRadius: 14,
                    ),
                    activeTrackColor: const Color(0xFF6156E2),
                    inactiveTrackColor: Color(0xffF2F2F2),
                    thumbColor: const Color(0xFF6156E2),
                    overlayColor: const Color(0xFF6156E2),
                  ),
                  child: Slider(value: 0.65, onChanged: (v) {}),
                ),
      Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "01:25",
                      style: TextStyle(color: Color(0xffF2F2F2), fontSize: 14),
                    ),
                    Text(
                      "03:52",
                      style: TextStyle(color: Color(0xffF2F2F2), fontSize: 14),
                    ),
                  ],
                ),
              ),
                 SizedBox(height: 34),
      ],
    );
  }