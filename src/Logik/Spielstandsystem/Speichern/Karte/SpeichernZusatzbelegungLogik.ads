with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;

private with SystemDatentypenHTSEB;

with KartenabmessungenRecord;
with KartenDatentypen;

private with KartenverbesserungDatentypen;
private with StadtRecords;
private with KartenArrays;
private with KartenRecords;

with LeseWeltkarteneinstellungen;

package SpeichernZusatzbelegungLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;
   
   procedure Leersetzung;
   
   procedure ZusätzeAbfragen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FelderanzahlExtern : in Positive)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );
   
   function Aufteilung
     (DateiSpeichernExtern : in File_Type)
      return Boolean;
   
private
      
   FeldeffekteVorhanden : SystemDatentypenHTSEB.EinByte;
   AktuellerFeldeffekt : SystemDatentypenHTSEB.EinByte;
   
   FeldelementeVorhanden : SystemDatentypenHTSEB.EinByte;
   AktuellesFeldelement : SystemDatentypenHTSEB.EinByte;
   
   type ZusatzgrundArray is array (SystemDatentypenHTSEB.AchtElemente'Range) of KartenRecords.ZusatzgrundRecord;
   Zusatzgrund : ZusatzgrundArray;
   
   type FlussArray is array (ZusatzgrundArray'Range) of KartenRecords.FlussRecord;
   Fluss : FlussArray;
   
   type WegArray is array (ZusatzgrundArray'Range) of KartenRecords.WegRecord;
   Weg : WegArray;
   
   type VerbesserungArray is array (ZusatzgrundArray'Range) of KartenverbesserungDatentypen.Verbesserungen_Enum;
   Verbesserung : VerbesserungArray;
   
   type StadtArray is array (ZusatzgrundArray'Range) of StadtRecords.SpeziesStadtnummerRecord;
   Stadt : StadtArray;
   
   type FeldeffekteArray is array (ZusatzgrundArray'Range) of KartenArrays.FeldeffektArray;
   Feldeffekte : FeldeffekteArray;
   
   
   
   function ZusatzgrundSchreiben
     (ZusatzgrundExtern : in ZusatzgrundArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;
   
   function FlussSchreiben
     (FlussExtern : in FlussArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;
   
   function WegSchreiben
     (WegExtern : in WegArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;
   
   function VerbesserungSchreiben
     (VerbesserungExtern : in VerbesserungArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;
   
   function StadtSchreiben
     (StadtExtern : in StadtArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;
   
   function FeldeffekteSchreiben
     (FeldeffekteExtern : in FeldeffekteArray;
      DateiSpeichernExtern : in File_Type)
      return Boolean;

end SpeichernZusatzbelegungLogik;
