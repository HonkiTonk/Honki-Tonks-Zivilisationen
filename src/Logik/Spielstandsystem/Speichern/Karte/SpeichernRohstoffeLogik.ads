with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;

with KartenabmessungenRecord;
with KartenDatentypen;

with LeseWeltkarteneinstellungen;

package SpeichernRohstoffeLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   function Rohstoffe
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      DateiSpeichernExtern : in File_Type)
      return Boolean
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

end SpeichernRohstoffeLogik;
