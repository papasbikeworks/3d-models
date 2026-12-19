# Papa's Design Lab

“Real Problems. Practical Designs.” is the series tagline within Papa's Bike Works.

## Model development

- Use only built-in OpenSCAD libraries. Keep project files portable with relative references.
- Store all constants in `constants.scad`. Use UPPERCASE for constant names.
- Use millimeters, descriptive parameters and documented defaults, units, ranges and tolerances. Preserve existing layouts and stable folder names.
- Keep private planning, unpublished projects, credentials and production footage out of public history.

## Licensing

Start every original Papa's Bike Works OpenSCAD file, including constants.scad, with this header.

```scad
// Copyright (c) Papa's Bike Works, LLC
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// https://papasbikeworks.com/
// https://creativecommons.org/licenses/by-nc-sa/4.0/
```

Create a README.md for every model using the licensing section in docs/DESIGN-LAB-MODEL-STANDARD.md. Update the model source URL. Describe the collection as publicly available 3D models licensed for noncommercial use.

Check provenance first. Report conflicts before changing any license. Preserve third-party terms and credits. Follow the release checklist for every package and GitHub Release. Keep the official root LICENSE unchanged.

## Evidence and publication

- Follow the [model and release standard](docs/DESIGN-LAB-MODEL-STANDARD.md) for the README, changelog, technical files, test records and release ZIP. Check [licensing guidance](LICENSING.md) and preserve contributor ownership.
- Render and export the documented configuration. Record actual software, settings, measurements, failures and limitations. Say which checks were skipped. Never infer physical testing from a render, version or package.
- Avoid safety-critical designs and unsupported claims. Reassess affected tests after design changes.
- Review every archive entry, third-party permission and embedded asset. Inspect the extracted ZIP and compare the license with the committed original.
- Obtain explicit approval before committing, pushing or publishing. Verify public folders and downloads signed out before adding a project to the website’s ordered JSON catalog. Deployment requires separate approval.
