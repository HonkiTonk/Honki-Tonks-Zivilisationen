with Sf.System.Vector2;

with SpeziesDatentypen;
with KartenabmessungenRecord;

with Contracts;

package UmwandlungenGrafik is
   pragma Elaborate_Body;

   function KoordinatenKartenposition
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return Sf.System.Vector2.sfVector2f
     with
       Pre => (
                 Contracts.SpeziesSpieler (SpeziesExtern => SpeziesExtern) = True
               and
                 Contracts.Koordinatenprüfung (KoordinatenExtern => KoordinatenExtern) = True
              ),
         
       Post => (
                  KoordinatenKartenposition'Result.x >= -1.00
                and
                  KoordinatenKartenposition'Result.y >= -1.00
               );
   
private
   
   Sichtbereich : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
   
   Feldposition : Sf.System.Vector2.sfVector2f;
   Kartenfeldfläche : Sf.System.Vector2.sfVector2f;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   ZeigerKoordinatenAlt : KartenabmessungenRecord.KartenfeldNaturalRecord;

end UmwandlungenGrafik;
