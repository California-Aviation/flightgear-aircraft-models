# Aircraft models for FlightGear simulator

Models developed for simulator-based flight training and familiarization,
and for historical and aeronautical study.
The collection includes original models and some variants or updates of previously-developed models.
The models are at different stages of development; see the notes on each for
fidelity, limitations, and test results. See [Asset provenance and licensing](PROVENANCE.md)
for origins and terms by aircraft.

## Aircraft

| Group | Aircraft and notes |
| --- | --- |
| Postwar British military jets | [Gloster Meteor F.3 and F.8](Gloster-Meteor/README.md), [Vampire FB.5](DH-Vampire/STATUS.md), [Venom FB.4](DH-Venom/STATUS.md), [Sea Vixen FAW.2](DH-Sea-Vixen/STATUS.md), [Gnat T.1](Folland-Gnat/STATUS.md), [Javelin FAW.9](Gloster-Javelin/STATUS.md), [Swift FR.5](Swift-FR5/STATUS.md), [Lightning F.6](EE-Lightning/STATUS.md), [Hunter GA.11](Hawker-Hunter/pilots-notes.txt), [Harrier GR.3](Hawker-Harrier/), [Blackburn Buccaneer S.2](Blackburn-Buccaneer/README.md), [Canberra B(I)8](EE-Canberra/CanberraBI8-readme.txt), [Valiant B.1](Vickers-Valiant/STATUS.md), [Vulcan B.2](Avro-Vulcan/readme.txt), [Victor K.2](HP-Victor/) |
| Postwar French military jets | [Fouga CM.170 Magister](Fouga-Magister/Read-Me.txt) |
| First World War | [S.E.5a](SE-5a/STATUS.md), [Bristol F.2B Fighter](Bristol-F2B/STATUS.md) |
| Second World War British aircraft | [Westland Lysander Mk III](Westland-Lysander/README.md), [de Havilland Mosquito B Mk XVI and FB Mk VI](DH-Mosquito/) |
| Second World War French aircraft | [Amiot 354 B4](Amiot-354/README.md), [Bloch MB.155 C.1](Bloch-MB155/README.md), [Bloch MB.175 B3](Bloch-MB175/README.md), [Breguet Br.693 AB2](Breguet-Br693/README.md), [Lioré et Olivier LeO 451 B4](LeO-451/README.md) |
| Light aircraft | [Cessna 172RG](Ce-172RG/README.md), [Mooney M20F](Mooney-M20F/README.md), [Lake LA-4](Lake-LA4/README.md), [Dyke JD-2](Dyke-JD-2/README.md), [Bede BD-5J Microjet](Bede-BD-5J/README.md), [Slingsby T67M260 Firefly and T67A](Slingsby-T67/README.md), [de Havilland Canada DHC-2 Beaver (wheels and amphibious floats)](DHC-Beaver/), [Rutan SkiGull](Rutan-SkiGull/README.md) |
| Canard aircraft | [Rutan VariViggen Model 27](Rutan-VariViggen/README.md), [Rutan Long-EZ](Rutan-Long-EZ/Read-Me.txt), [Beechcraft Starship](Beechcraft-Starship/Read-Me.txt), [Velocity SE-FG](Velocity-SE/README.md), [Velocity XL-RG](Velocity-XL/Read-Me.txt) |
| Gyroplanes | [Cavalon 915iS](Autogyro-Cavalon/readme.md), [Trendak Tercel](Trendak-Tercel/README.md), [Wallis WA-116 Agile](Wallis-WA-116/README.md) |
| Helicopters and gyrodyne aircraft | [American Helicopter XH-26 Jet Jeep](American-XH-26/README.md), [Hiller HJ-1 Hornet](Hiller-HJ-1/README.md), [Sud-Ouest SO.1221S Djinn](SO-1221-Djinn/README.md), [Fairey Jet Gyrodyne](Fairey-Jet-Gyrodyne/README.md), [Fairey Rotodyne Y](Fairey-Rotodyne/README.md) |
| Experimental and tailless aircraft | [Gloster E.28/39 Whittle](Gloster-Whittle/README.md), [A.W.52](AW-52/README.md), [D.H.108](DH-108/README.md), [Horten Ho 229](Horten-229/README.md), [Horten Ho IX](Horten-Ho-IX/), [YB-49](Northrop-YB-49/README.md), [Aereon 26](Aereon-26/README.md), [Facetmobile](Wainfan-FMX-4/README.md), [BatRay](Wainfan-FMX-7/README.md), [Talon Topper](Talon-Topper/README.md) |
| U.S. research aircraft | [Douglas D-558-I Skystreak](Douglas-D-558-I/README.md), [Douglas D-558-II Skyrocket](Douglas-D-558-II/README.md), [Bell X-2](Bell-X-2/README.md), [Northrop X-4 Bantam](Northrop-X-4/README.md), [Bell X-5](Bell-X-5/README.md), [Ryan X-13 Vertijet](Ryan-X-13/README.md), [Bell X-14B](Bell-X-14/README.md), [Hiller X-18](Hiller-X-18/README.md), [NASA/Boeing X-36](NASA-X-36/README.md), [NASA/Lockheed Martin X-59 Quesst](NASA-X-59/README.md) |
| Lockheed reconnaissance aircraft | [A-12 Oxcart](Lockheed-A-12/README.md), [M-21 Tagboard](Lockheed-M-21/README.md), [D-21 drone](Lockheed-D-21/README.md), [SR-71A and SR-71B Blackbird](Lockheed-SR-71/README.md) |
| NASA lifting bodies | [M2-F1](NASA-M2-F1/STATUS.md), [M2-F2](NASA-M2-F2/STATUS.md), [M2-F3](NASA-M2-F3/STATUS.md), [HL-10](NASA-HL-10/STATUS.md), [Hyper III](NASA-Hyper-III/STATUS.md), [X-24A](NASA-X-24A/STATUS.md), [X-24B](NASA-X-24B/STATUS.md), [X-38](NASA-X-38/README.md) |
| Suborbital spaceplanes | [SpaceShipOne and White Knight](Rutan-SS1/Read-Me.txt), [SpaceShipTwo (VSS Unity)](Rutan-SS2/README.md), [Virgin Galactic Delta Class (concept)](Virgin-Delta/README.md) |

## Install and fly

1. Clone this repository, or use **Code → Download ZIP** and extract it.
2. In the FlightGear launcher, add the checkout or extracted directory under
   **Add-ons → Additional aircraft folders**, then select an aircraft.
   You can also copy individual aircraft folders into an existing aircraft
   search directory. From the directory containing the aircraft folders,
   you can run:

   ```sh
   fgfs --fg-aircraft="$PWD" --aircraft=DH-Vampire
   ```

Check the aircraft notes for dependencies and special starts.
