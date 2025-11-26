import 'package:flutter/material.dart';

import '../model/profile_tile_model.dart';

ProfileData ronanProfile = ProfileData(
  name: "Ronan The Best",
  position: "10year Exp Flutter Developer",
  avatarUrl: 'assets/ronan.jpg',
  tiles: [
    TileData(icon: Icons.phone, title: "Phone Number", value: "+855 168 1629"),
    TileData(icon: Icons.location_on, title: "Address", value: "Kamchea Cambodia"),
    TileData(icon: Icons.email, title: "Mail", value: "ronan.ogogr@cadt.edu"),
    // additional tiles
    TileData(icon: Icons.work, title: "Company", value: "Google Flutter Team"),
    TileData(icon: Icons.language, title: "Website", value: "www.ronan.dev"),
    TileData(icon: Icons.code, title: "GitHub", value: "github.com/ronan"),
    TileData(icon: Icons.person, title: "LinkedIn", value: "linkedin.com/in/ronan"),
    TileData(icon: Icons.school, title: "Education", value: "CADT University"),
  ],
);