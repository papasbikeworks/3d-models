# Papa's Design Lab

“Real Problems. Practical Designs.” is the series tagline within Papa's Bike Works.

## Model development

### Iterative design workflow

1. Start with the simplest useful shape. Ask only for information needed for the next design decision. Identify provisional dimensions and assumptions.
2. Edit the actual `.scad` files in small, focused steps. Keep the main file path stable so an open OpenSCAD window can reload changes.
3. After each design change, refresh the OpenSCAD preview (F5) or generate a preview image from the updated source. Inspect it and fix errors before review. If previewing is blocked, report the blocker and identify what remains unverified.
4. Show the current preview in the conversation when possible. Keep the camera and scale consistent for comparisons. Add detail, section or assembly views when they clarify the decision. Keep temporary previews out of public history.
5. Summarize what changed and ask for focused feedback. Pause for the user's response before the next design change unless they request autonomous iteration. Repeat steps 2–5 until the user is satisfied.
6. Once the design is accepted, proceed to full rendering, export and verification. Use a full render earlier when a preview leaves geometry uncertain. Keep design acceptance separate from physical testing and publication approval.

### Project structure and portability

- Preserve existing layouts and stable folder names. Keep editable files in `source/` and printable STL exports in `models/`. Identify the main `.scad` file and each printable part in the model README.
- Use only built-in OpenSCAD features and project-local source files. Use relative paths with forward slashes and match filename case exactly. Avoid dependencies on local fonts, absolute paths, external libraries or personal search paths.
- Use `include <constants.scad>` for shared values and `use <parts.scad>` for modules and functions when only their definitions are needed. Keep reusable files free of top-level geometry. Avoid circular dependencies.
- Document the tested OpenSCAD version and any required features. Prefer stable features. Check that the project opens from a clean copy with all required assets.
- Keep private planning, unpublished projects, credentials and production footage out of public history.

### Parameters and dimensions

- Store all constants in `source/constants.scad` using descriptive UPPERCASE names. Group related values and explain the source of measured dimensions, material assumptions and design limits. Avoid unexplained numbers in geometry.
- Use millimeters for lengths and degrees for angles. Document each user parameter's purpose, units, default, valid range or choices, tolerances and dependencies. Distinguish radii from diameters and per-side gaps from total clearance.
- Derive related dimensions from a single source of truth. Keep nominal dimensions, fit allowances, printer compensation and small Boolean overlaps separate. Apply each allowance once.
- When supporting Customizer, group user controls, provide meaningful ranges or choices and keep derived values out of the controls. Verify that changes reach the exported part. Document any supported command-line overrides and presets.
- Use `assert()` with actionable messages for invalid values and combinations. Check positive dimensions, integer counts, available wall thickness, hole spacing and remaining material after cuts. Guard calculations against division by zero and invalid inputs.

### Code organization

- Use descriptive `lower_snake_case` names for modules, functions, parameters and local values. Match surrounding formatting, indent consistently and use named arguments where position or units could be ambiguous.
- Use functions for calculations and modules for geometry. Pass dependencies explicitly, keep intermediate values local and avoid relying on reassignment or hidden global state.
- Give each printable part a module. Separate part geometry, assembly placement, print orientation and preview aids. Make the default output match the documented configuration.
- Document the origin, axes, reference faces and mounting points. Build parts in local coordinates and apply placement transforms at assembly level. Make transform order clear.
- Use loops and shared modules for repeated features. Explain design intent, fit decisions and unusual geometry in comments. Remove obsolete code and temporary debugging output.

### Solid geometry and performance

- Build closed, manifold solids with positive volume. Avoid self-intersections, zero-thickness regions, duplicate faces and connections that touch only along an edge or point.
- Give joined solids a small positive overlap. Extend through-cut tools beyond both faces. Use a named overlap constant small enough to preserve intended dimensions, blind-hole depths and mating surfaces.
- In `difference()`, place the complete base first and group multiple base solids with `union()`. Check that cutters affect only the intended features.
- Prefer simple primitives and 2D profiles followed by extrusion where practical. Check polygon winding, closed contours and polyhedron face orientation. Give twisted or curved geometry enough subdivisions to preserve its shape.
- Choose `$fa` and `$fs` for the required surface accuracy. Use local `$fn` overrides for deliberate facet counts or specific accuracy needs. Check the effective diameter of faceted holes.
- Limit expensive operations such as `minkowski()`, nested hulls and repeated `render()` calls to the geometry that needs them. Use `$preview` for lighter previews and reference geometry. Keep final dimensions independent of preview mode.

### Designing for printing and assembly

- Choose print orientation with bed contact, layer strength, overhangs, bridges, support removal and surface finish in mind. Check the build envelope and place the intended bed face at Z = 0 for flat-bed exports.
- Size walls, floors, ribs, holes and small details for the documented process, material, nozzle and layer height. State assumptions and use measured calibration data when available. Avoid universal fit or strength claims.
- Check mating parts, fastener lengths, head and nut clearances, tool access, insertion paths and moving clearances. Consider lead-ins, edge relief and first-layer expansion where they affect fit.
- For uncertain fits, design a small test coupon that reproduces the critical interface and print orientation. Record measured results separately from design targets.

### Verification before release

- Preview (F5) during development and fully render (F6) each documented export configuration. Investigate warnings, undefined values, missing assets and geometry errors. Remove debug modifiers and exclude reference objects from exports.
- Exercise defaults, supported variants, boundary values and interacting parameters. Confirm that invalid combinations fail clearly. Repeat affected checks after changes and compare critical dimensions with prior results.
- Inspect each exported STL in a slicer. Confirm millimeter scale, bounding dimensions, orientation, expected shell count, mesh integrity and critical features. Review sliced layers for missing walls, closed holes, unsupported regions and unintended gaps.
- Regenerate affected exports from the documented source and settings. Record reproducible steps, versions, results, skipped checks and limitations in the model documentation. Keep render, slicer and physical test results distinct.

## Licensing

Start every original Papa's Bike Works OpenSCAD file, including constants.scad, with this header.

```scad
// Copyright (c) Papa's Bike Works, LLC
// SPDX-License-Identifier: CC-BY-NC-SA-4.0
// https://papasbikeworks.com/
// https://creativecommons.org/licenses/by-nc-sa/4.0/
```

Create a README.md for every model. Include a licensing section and the model's source URL. Describe the collection as publicly available 3D models licensed for noncommercial use.

Check provenance first. Report conflicts before changing any license. Preserve third-party terms and credits. Follow the release checklist for every package and GitHub Release. Keep the official root LICENSE unchanged.

## Evidence and publication

- Prepare the README, changelog, technical files, test records and release ZIP for each model release. Check [licensing guidance](LICENSING.md) and preserve contributor ownership.
- Render and export the documented configuration. Record actual software, settings, measurements, failures and limitations. Say which checks were skipped. Never infer physical testing from a render, version or package.
- Avoid safety-critical designs and unsupported claims. Reassess affected tests after design changes.
- Review every archive entry, third-party permission and embedded asset. Inspect the extracted ZIP and compare the license with the committed original.
- Obtain explicit approval before committing, pushing or publishing. Verify public folders and downloads signed out before adding a project to the website’s ordered JSON catalog. Deployment requires separate approval.
