# California Aviation aircraft for FlightGear

California Aviation maintains these models for simulator-based flight training
and familiarization, and for historical and aeronautical study. The collection
includes original models and variants or updates of existing FlightGear aircraft.
The models are at different stages of development; see the aircraft notes for
fidelity, limitations, and test results. See the individual packages for upstream
credits and licensing information where provided.

## Aircraft

| Group | Aircraft and notes |
| --- | --- |
| Early British jets | [Vampire FB.5](DH-Vampire/STATUS.md), [Venom FB.4](DH-Venom/STATUS.md), [Sea Vixen FAW.2](DH-Sea-Vixen/STATUS.md), [Gnat T.1](Folland-Gnat/STATUS.md), [Javelin FAW.9](Gloster-Javelin/STATUS.md), [Swift FR.5](Swift-FR5/STATUS.md), [Lightning F.6](EE-Lightning/STATUS.md), [Valiant B.1](Vickers-Valiant/STATUS.md) |
| First World War | [S.E.5a](SE-5a/STATUS.md), [Bristol F.2B Fighter](Bristol-F2B/STATUS.md) |
| Civil aircraft and gyroplanes | [Cessna 172RG](C172RG/README.md), [Mooney M20F](M20F/README.md), [Lake LA-4](Lake-LA4/README.md), [Dyke JD-2](Dyke-JD-2/README.md), [Cavalon 915iS](Cavalon-915IS/readme.md), [Trendak Tercel](Trendak-Tercel/README.md) |
| Experimental and tailless aircraft | [A.W.52](AW-52/README.md), [D.H.108](DH-108/README.md), [Horten Ho 229](Horten-229/README.md), [Horten Ho IX](Horten-Ho-IX/), [YB-49](Northrop-YB-49/README.md), [Aereon 26](Aereon-26/README.md), [Facetmobile](Wainfan-FMX-4/README.md), [BatRay](Wainfan-FMX-7/README.md), [Talon Topper](Talon-Topper/README.md) |
| NASA lifting bodies | [M2-F1](NASA-M2-F1/STATUS.md), [M2-F2](NASA-M2-F2/STATUS.md), [M2-F3](NASA-M2-F3/STATUS.md), [HL-10](NASA-HL-10/STATUS.md), [Hyper III](NASA-Hyper-III/STATUS.md), [X-24A](NASA-X-24A/STATUS.md), [X-24B](x24b/STATUS.md) |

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

The repository includes the model files needed to fly. Some aircraft notes
refer to shared rebuild scripts that are not included in this checkout. Check
the aircraft notes for dependencies and special starts.
