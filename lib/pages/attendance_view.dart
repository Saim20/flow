import 'dart:developer';

import 'package:flow/helpers/responsiveness.dart';
import 'package:flow/services/location_controller.dart';
import 'package:flutter/material.dart';
import 'package:geocode/geocode.dart';
import 'package:geolocator/geolocator.dart';

class AttendanceView extends StatefulWidget {
  const AttendanceView({super.key});

  static const routeName = '/attendance';

  @override
  State<AttendanceView> createState() => _AttendanceViewState();
}

class _AttendanceViewState extends State<AttendanceView> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Attendance'),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 20),
            FutureBuilder(
                future: locationController.determinePosition(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const CircularProgressIndicator();
                  } else if (snapshot.hasError) {
                    log(snapshot.error.toString());
                    if (isWideScreen(context)) {
                      return Row(
                        children: [
                          const Icon(Icons.error),
                          const SizedBox(width: 20),
                          Text('Could not determine location!'),
                        ],
                      );
                    } else {
                      return Column(
                        children: [
                          const Icon(Icons.error),
                          const SizedBox(height: 20),
                          Text('Could not determine location!'),
                        ],
                      );
                    }
                  } else {
                    final position = snapshot.data as Position;
                    return Column(
                      children: [
                        FutureBuilder(
                          future: locationController.determineAddress(position),
                          builder: (context, snapshot) {
                            if (snapshot.connectionState ==
                                ConnectionState.waiting) {
                              return const CircularProgressIndicator();
                            } else if (snapshot.hasError) {
                              log(snapshot.error.toString());
                              if (isWideScreen(context)) {
                                return Row(
                                  children: [
                                    const Icon(Icons.error),
                                    const SizedBox(width: 20),
                                    Text('Could not determine address!'),
                                  ],
                                );
                              } else {
                                return Column(
                                  children: [
                                    const Icon(Icons.error),
                                    const SizedBox(height: 20),
                                    Text('Could not determine address!'),
                                    // Show lat & long
                                    Text(
                                      'Latitude: ${position.latitude}, Longitude: ${position.longitude}',
                                    ),
                                  ],
                                );
                              }
                            } else {
                              final Address address = snapshot.data!;
                              return Column(
                                children: [
                                  Text(
                                    'Deviation: ${position.accuracy} metres',
                                  ),
                                  Text(
                                    'Address: ${address.streetNumber} ${address.streetAddress} ${address.city} ${address.region} ${address.countryName}',
                                  ),
                                ],
                              );
                            }
                          },
                        ),
                      ],
                    );
                  }
                }),
            const SizedBox(height: 20),
            const Text('No attendance data available'),
          ],
        ),
      ),
    );
  }
}
