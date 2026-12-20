with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;

private with SystemDatentypenHTSEB;

with KartenDatentypen;
with KartenabmessungenRecord;
with SpeziesDatentypen;
with KartenArrays;

with LeseWeltkarteneinstellungen;

private with LeseSpeziesbelegung;

package SpeichernSichtbarkeitLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   
   function SichtbarkeitsbelegungFelderreihe
     (AktuelleSichtbarkeitFelderbelegungExtern : in KartenArrays.SichtbarkeitGesamtArray;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FelderanzahlExtern : in Positive)
      return KartenArrays.SichtbarkeitGesamtArray
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
   function Felderreihe
     (DateiSpeichernExtern : in File_Type;
      SichtbarkeitExtern : in KartenArrays.SichtbarkeitGesamtArray)
      return Boolean;
   
   function SpeicherverbrauchErmitteln
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VorhandeneSpeziesExtern : in SpeziesDatentypen.SpeziesnummernVorhanden)
      return Positive
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
   function Spezieszeile
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VorhandeneSpeziesExtern : in SpeziesDatentypen.SpeziesnummernVorhanden;
      DateiSpeichernExtern : in File_Type)
      return Boolean
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
      
private
   
   Speicherverbrauch : Natural;
   
   SichtbarSpezies : SpeziesDatentypen.SpeziesnummernBasis;
   UnsichtbarSpezies : SpeziesDatentypen.SpeziesnummernBasis;
   VorhandeneSpezies : SpeziesDatentypen.SpeziesnummernBasis;
   
   SichtbarkeitFelderreiheBelegen : KartenArrays.SichtbarkeitGesamtArray;
   GesamteSichtbarkeit : KartenArrays.SichtbarkeitArray;
      
   AktuelleSichtbarkeit : SystemDatentypenHTSEB.EinByte;
   SichtbarkeitVorhanden : SystemDatentypenHTSEB.EinByte;
   
   AktuelleSichtbarkeitVorzeichen : SystemDatentypenHTSEB.EinByteVorzeichen;
   SichtbarkeitVorhandenVorzeichen : SystemDatentypenHTSEB.EinByteVorzeichen;
   
   
   
   function FelderreiheSchreiben
     (DateiSpeichernExtern : in File_Type;
      SichtbarkeitExtern : in KartenArrays.SichtbarkeitGesamtArray;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Boolean
     with
       Pre => (
                LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) in SpeziesDatentypen.Spieler_Belegt_Enum'Range 
              );

end SpeichernSichtbarkeitLogik;
