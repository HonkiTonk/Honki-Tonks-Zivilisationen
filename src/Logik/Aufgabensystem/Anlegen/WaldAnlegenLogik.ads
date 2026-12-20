with KartenDatentypen;
with KartenabmessungenRecord;

with LeseWeltkarteneinstellungen;

private with KartenzusatzgrundDatentypen;

package WaldAnlegenLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   procedure WaldAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte
              );

private

   NeuerGrund : KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum;

end WaldAnlegenLogik;
