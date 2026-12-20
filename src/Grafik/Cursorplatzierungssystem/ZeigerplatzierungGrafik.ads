private with Sf.System.Vector2;

with SpeziesDatentypen;

private with KartenabmessungenRecord;

with LeseSpeziesbelegung;

package ZeigerplatzierungGrafik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   
   procedure Weltkarte
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) = SpeziesDatentypen.Mensch_Spieler_Enum
              );
   
private
   
   Sichtbereich : KartenabmessungenRecord.KartenfeldumgebungPositivRecord;
      
   Kartenänderung : KartenabmessungenRecord.KartenfeldumgebungRecord;
   
   Mausposition : Sf.System.Vector2.sfVector2f;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;

end ZeigerplatzierungGrafik;
