import 'package:edriver_updated/src/components/bottom_rounded_header.dart';
import 'package:edriver_updated/src/core/utils/app_insect.dart';
import 'package:flutter/material.dart';

import '../widget/job_request_card.dart';

class JobRequestScreen extends StatelessWidget {
  const JobRequestScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          const ScreenHeaderWithButton(
            value: 'Job Listing',
          ),
          Expanded(
            child: Padding(
              padding:  AppInsets.all(all: 12),
              child: ListView.builder(
                itemCount: 10,
                itemBuilder: (context, index) {
                  return const JobRequestCard(
                    price: 'Rs. 1500',
                    pickupLocation: 'Gulshan Town,',
                    dropOffLocation: 'Johar Town,',
                    message: 'Please deliver safely!',
                  );

                },

              ),
            ),
          ),
        ],


      ),

    );
  }
}

