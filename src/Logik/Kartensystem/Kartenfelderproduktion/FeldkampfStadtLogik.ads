with SpeziesDatentypen;
with KartenDatentypen;
with KampfDatentypen;
with KartenverbesserungDatentypen;
with SystemDatentypen;
with KartenabmessungenRecord;

with LeseSpeziesbelegung;
with LeseWeltkarteneinstellungen;

package FeldkampfStadtLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   function Feldkampf
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KampfartExtern : in KampfDatentypen.Kampf_Enum;
      KampfBasiswertExtern : in KampfDatentypen.KampfwerteEinheiten;
      StadttypExtern : in KartenverbesserungDatentypen.Verbesserungen_Städte_Enum;
      TaskExtern : in SystemDatentypen.Task_Enum)
      return KampfDatentypen.KampfwerteBasis
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
               and
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
private
   
   type KampfArray is array (SystemDatentypen.Task_Enum'Range) of KampfDatentypen.KampfwerteBasis;
   Gesamtwert : KampfArray;

end FeldkampfStadtLogik;
