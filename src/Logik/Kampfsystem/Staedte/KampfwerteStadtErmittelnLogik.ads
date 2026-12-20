with SpeziesDatentypen;
with KampfDatentypen;
with KartenverbesserungDatentypen;
with KartenabmessungenRecord;
with StadtArrays;
with StadtDatentypen;
with SystemDatentypen;

with LeseSpeziesbelegung;

package KampfwerteStadtErmittelnLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;

   function AktuelleVerteidigungStadt
     (IDExtern : in KartenverbesserungDatentypen.Verbesserungen_Städte_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      GebäudeExtern : in StadtArrays.GebäudeArray;
      EinwohnerExtern : in StadtDatentypen.EinwohnerVorhanden;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return KampfDatentypen.KampfwerteBasis
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
   function AktuellerAngriffStadt
     (IDExtern : in KartenverbesserungDatentypen.Verbesserungen_Städte_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      GebäudeExtern : in StadtArrays.GebäudeArray;
      EinwohnerExtern : in StadtDatentypen.EinwohnerVorhanden;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return KampfDatentypen.KampfwerteBasis
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
private
   
   type KampfwerteArray is array (SystemDatentypen.Task_Enum'Range) of KampfDatentypen.KampfwerteBasis;
   Verteidigung : KampfwerteArray;
   Angriff : KampfwerteArray;

end KampfwerteStadtErmittelnLogik;
