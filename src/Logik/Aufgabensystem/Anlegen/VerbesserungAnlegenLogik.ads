with KartenDatentypen;
with AufgabenDatentypen;
with KartenabmessungenRecord;

private with KartenverbesserungDatentypen;

with LeseWeltkarteneinstellungen;

package VerbesserungAnlegenLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   procedure VerbesserungAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      VerbesserungExtern : in AufgabenDatentypen.Einheitenbefehle_Gebilde_Enum)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

private

   WelcheVerbesserung : KartenverbesserungDatentypen.Verbesserungen_Gebilde_Enum;

end VerbesserungAnlegenLogik;
