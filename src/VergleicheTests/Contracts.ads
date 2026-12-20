with SystemDatentypenHTSEB;

with KartenabmessungenRecord;
with SpeziesDatentypen;

package Contracts is
   pragma Elaborate_Body;

   function Koordinatenprüfung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean;
   pragma Inline (Koordinatenprüfung);

   function VorhandeneKoordinatenprüfung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
      return Boolean;
   pragma Inline (VorhandeneKoordinatenprüfung);

   function Ladezeiten
     (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis)
      return Boolean;
   pragma Inline (Ladezeiten);

   function SpeziesSpieler
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean;
   pragma Inline (SpeziesSpieler);

   function SpeziesKI
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean;
   pragma Inline (SpeziesKI);

   function SpeziesBelegt
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean;
   pragma Inline (SpeziesBelegt);

end Contracts;
