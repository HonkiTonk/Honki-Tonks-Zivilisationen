private with Ada.Numerics.Discrete_Random;

with KartenDatentypen;
with SpeziesDatentypen;
with KartenabmessungenRecord;

with LeseWeltkarteneinstellungen;
with LeseSpeziesbelegung;

package ZufallsgeneratorenStartkoordinatenLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
     
   function Startkoordinaten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              ),
           
       Post => (
                  Startkoordinaten'Result.Ebene in KartenDatentypen.EbeneUnterflächeOberfläche'Range
                and
                  Startkoordinaten'Result.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                and
                  Startkoordinaten'Result.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
               );

private
   
   Startkoordinate : KartenabmessungenRecord.KartenfeldNaturalRecord;

   package YKartenpunktWählen is new Ada.Numerics.Discrete_Random (Result_Subtype => KartenDatentypen.SenkrechtePositiv);
   package XKartenpunktWählen is new Ada.Numerics.Discrete_Random (Result_Subtype => KartenDatentypen.WaagerechtePositiv);

   YKartenpunktGewählt : YKartenpunktWählen.Generator;
   XKartenpunktGewählt : XKartenpunktWählen.Generator;

end ZufallsgeneratorenStartkoordinatenLogik;
