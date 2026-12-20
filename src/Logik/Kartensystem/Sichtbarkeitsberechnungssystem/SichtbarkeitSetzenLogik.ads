with SpeziesDatentypen;
with KartenabmessungenRecord;
with KartenKonstanten;
with KartenDatentypen;

private with StadtRecords;
private with EinheitenRecords;
private with KartenzusatzgrundDatentypen;
private with KartenbasisgrundDatentypen;

with LeseWeltkarteneinstellungen;
with LeseSpeziesbelegung;

package SichtbarkeitSetzenLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   
   procedure SichtbarkeitSetzen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte in KartenKonstanten.AnfangSenkrechte .. LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte in KartenKonstanten.AnfangWaagerechte .. LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );

   procedure EbenenBerechnungen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
     with
       Pre => (
                 KoordinatenExtern.Senkrechte in KartenKonstanten.AnfangSenkrechte .. LeseWeltkarteneinstellungen.Senkrechte
               and
                 KoordinatenExtern.Waagerechte in KartenKonstanten.AnfangWaagerechte .. LeseWeltkarteneinstellungen.Waagerechte
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
private
      
   EbeneAnfang : KartenDatentypen.EbeneVorhanden;
   EbeneEnde : KartenDatentypen.EbeneVorhanden;

   Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Vorhanden_Enum;
   Zusatzgrund : KartenzusatzgrundDatentypen.Zusatzgrundart_Vorhanden_Enum;

   FremdeStadt : StadtRecords.SpeziesStadtnummerRecord;

   FremdeEinheit : EinheitenRecords.SpeziesEinheitnummerRecord;

end SichtbarkeitSetzenLogik;
