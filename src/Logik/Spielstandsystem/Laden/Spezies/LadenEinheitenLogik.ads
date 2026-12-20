with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;

with SpeziesDatentypen;

private with EinheitenDatentypen;
private with KartenabmessungenRecord;
private with StadtDatentypen;
private with KampfDatentypen;
private with EinheitenRecords;
private with KIDatentypen;
private with AufgabenDatentypen;

package LadenEinheitenLogik is
   pragma Elaborate_Body;

   function Einheiten
     (LadenPrüfenExtern : in Boolean;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      DateiLadenExtern : in File_Type)
      return Boolean;
   
private
   
   Kartenplatzierung : Boolean;
   
   Belegung : SpeziesDatentypen.Spieler_Belegt_Enum;
   
   VorhandeneEinheiten : EinheitenDatentypen.EinheitenbereichBasis;

   ID : EinheitenDatentypen.EinheitenIDVorhanden;
   
   Koordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   Heimatstadt : StadtDatentypen.StädtebereichBasis;
   
   Lebenspunkte : KampfDatentypen.LebenspunkteVorhanden;
   
   Bewegungspunkte : EinheitenDatentypen.BewegungspunkteVorhanden;
   
   Erfahrungspunkte : KampfDatentypen.ErfahrungspunkteBasis;
   
   Rang : KampfDatentypen.Rang;
   
   Beschäftigung : EinheitenRecords.ArbeitRecord;
   
   BeschäftigungNachfolger : EinheitenRecords.ArbeitRecord;
   
   KIZielKoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   KIBeschäftigt : KIDatentypen.Einheit_Aufgabe_Enum;
   
   KIZielKoordinatenNachfolger : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   KIBeschäftigtNachfolger : KIDatentypen.Einheit_Aufgabe_Enum;
   
   KIVerbesserung : AufgabenDatentypen.Einheiten_Aufgaben_Enum;
   
   AlleMeldungen : EinheitenRecords.EinheitMeldungenArray;
   
   TransportplätzeBelegt : EinheitenDatentypen.TransportplätzeBasis;
   
   Ladung : EinheitenRecords.TransporterArray;
   
   WirdTransportiert : EinheitenDatentypen.EinheitenbereichBasis;
   
   

   function Einheitenwerte
     (LadenPrüfenExtern : in Boolean;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      BelegungExtern : in SpeziesDatentypen.Spieler_Belegt_Enum;
      DateiLadenExtern : in File_Type;
      EinheitExtern : in EinheitenDatentypen.EinheitenbereichVorhanden)
      return Boolean;

end LadenEinheitenLogik;
