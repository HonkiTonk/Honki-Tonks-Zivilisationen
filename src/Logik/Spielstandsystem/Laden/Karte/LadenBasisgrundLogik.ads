with Ada.Streams.Stream_IO; use Ada.Streams.Stream_IO;

with KartenabmessungenRecord;
with KartenDatentypen;

private with KartenbasisgrundDatentypen;

with LeseWeltkarteneinstellungen;

package LadenBasisgrundLogik is
   pragma Elaborate_Body;
   use type KartenDatentypen.SenkrechteBasis;
   use type KartenDatentypen.WaagerechteBasis;

   function BasisgrundEinlesen
     (DateiLadenExtern : in File_Type;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      LadenPrüfenExtern : in Boolean)
      return Boolean
     with
       Pre => (
                 if
                   LadenPrüfenExtern
                     then
                 (KoordinatenExtern.Senkrechte <= LeseWeltkarteneinstellungen.Senkrechte
                  and
                    KoordinatenExtern.Waagerechte <= LeseWeltkarteneinstellungen.Waagerechte)
              );
   
private
   
   Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;

end LadenBasisgrundLogik;
