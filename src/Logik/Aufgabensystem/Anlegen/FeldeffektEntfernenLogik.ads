with KartenDatentypen;
with AufgabenDatentypen;
with KartenabmessungenRecord;

with LeseWeltkarteneinstellungen;

package FeldeffektEntfernenLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   procedure FeldeffektEntfernen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      FeldeffektExtern : in AufgabenDatentypen.Einheitenbefehle_Gelände_Enum)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

end FeldeffektEntfernenLogik;
