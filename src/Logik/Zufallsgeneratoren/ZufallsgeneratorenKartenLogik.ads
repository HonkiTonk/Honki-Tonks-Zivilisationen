private with Ada.Numerics.Discrete_Random;

with KartenrohstoffeDatentypen;
with KartenabmessungenRecord;

private with KartenDatentypen;

package ZufallsgeneratorenKartenLogik is
   pragma Elaborate_Body;
   use type KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;

   function KartengeneratorLandgrößen
     return KartenabmessungenRecord.KartenfeldumgebungPositivRecord;

   function KartengeneratorRohstoffe
     return KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;

   function KartengeneratorRohstoffbereich
     (AnfangExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum;
      EndeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum
     with
       Pre => (
                 AnfangExtern <= EndeExtern
              );

private

   Zwischenspeicher : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
   Gesamtwert : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;

   Landgröße : KartenabmessungenRecord.LandgrößenRecord;

   package ZufälligeSenkrechteLandgrößen is new Ada.Numerics.Discrete_Random (Result_Subtype => KartenDatentypen.SenkrechtePositiv);
   package ZufälligeWaagerechteLandgrößen is new Ada.Numerics.Discrete_Random (Result_Subtype => KartenDatentypen.WaagerechtePositiv);

   package ZufälligerRohstoff is new Ada.Numerics.Discrete_Random (Result_Subtype => KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum);

   ZufälligeSenkrechteLandgrößeGewählt : ZufälligeSenkrechteLandgrößen.Generator;
   ZufälligeWaagerechteLandgrößeGewählt : ZufälligeWaagerechteLandgrößen.Generator;

   ZufälligerRohstoffGewählt : ZufälligerRohstoff.Generator;

end ZufallsgeneratorenKartenLogik;
