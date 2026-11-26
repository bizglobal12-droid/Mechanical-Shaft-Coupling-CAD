# Design Specifications and Engineering Notes

## Project
Rigid flange shaft coupling — preliminary educational CAD exercise.

## Nominal dimensions
- Shaft / bore diameter: 20 mm
- Hub outside diameter: 40 mm
- Hub length: 30 mm per half
- Flange outside diameter: 80 mm
- Flange thickness: 10 mm per half
- Bolt count: 4
- Bolt-circle diameter (PCD): 60 mm
- Bolt-hole diameter: 8 mm (assumed clearance)

## Configuration
Two identical coupling halves are arranged face-to-face. Each half has a cylindrical hub and an integral flange. The shaft bore is continuous through each half. Four equally spaced fastener positions are located on a 60 mm pitch-circle diameter.

## Modelling notes
- DXF 2D file contains front, side-profile and end views with principal dimensions and labels.
- DXF 3D file is a faceted visual assembly made from 3DFACE entities. It is intended for viewing and basic CAD inspection.
- OpenSCAD source is the editable parametric model and includes bolt clearance holes.
- The DXF 3D view simplifies the bolt holes and fastener geometry; use the SCAD source for the more complete parametric geometry.

## Assumptions and limitations
This is not a production-ready design. No torque requirement, transmitted power, rotational speed, material, keyway, key dimensions, shaft fit, hub fit, bolt grade, preload, tolerances, surface finish, fatigue life, stress analysis, or safety factor has been supplied or verified. No manufacturing or operating recommendation is made.

Before manufacture, a qualified mechanical engineer must select materials and fasteners, calculate torque capacity, check shaft and key stresses, flange and bolt stresses, fatigue, alignment, fit and tolerances, and validate applicable standards.
