with SpeziesDatentypen;
with KartenabmessungenRecord;
with KartenDatentypen;

with LeseWeltkarteneinstellungen;

with Contracts;

package LeseZeiger is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   function KoordinatenAktuell
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              ),
         
       Post => (
                  Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenAktuell'Result) = True
               );
   pragma Inline (KoordinatenAktuell);
   
   function EbeneAktuell
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenDatentypen.EbeneBasis
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              );
   pragma Inline (EbeneAktuell);

   function KoordinatenAlt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              ),
         
       Post => (
                  Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenAlt'Result) = True
               );
   pragma Inline (KoordinatenAlt);
   
   function SenkrechteAlt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenDatentypen.SenkrechtePositiv
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              ),
         
       Post => (
                  SenkrechteAlt'Result <= LeseWeltkarteneinstellungen.Senkrechte
               );
   pragma Inline (SenkrechteAlt);
   
   function WaagerechteAlt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenDatentypen.WaagerechtePositiv
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              ),
         
       Post => (
                  WaagerechteAlt'Result <= LeseWeltkarteneinstellungen.Waagerechte
               );
   pragma Inline (WaagerechteAlt);
   
   function GanzerEintrag
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return KartenabmessungenRecord.ZeigerRecord
     with
       Pre => (
                 Contracts.SpeziesBelegt (SpeziesExtern => SpeziesExtern) = True
              ),
         
       Post => (
                  Contracts.Koordinatenprüfung (KoordinatenExtern => GanzerEintrag'Result.KoordinatenAktuell) = True
                and
                  Contracts.Koordinatenprüfung (KoordinatenExtern => GanzerEintrag'Result.KoordinatenAlt) = True
               );
   pragma Inline (GanzerEintrag);

end LeseZeiger;
