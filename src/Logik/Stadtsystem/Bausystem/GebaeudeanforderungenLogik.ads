with SpeziesDatentypen;
with StadtDatentypen;
with StadtRecords;
with StadtKonstanten;

private with KartenzusatzgrundDatentypen;
private with KartenverbesserungDatentypen;
private with KartenDatentypen;
private with KartenerweiterungenDatentypen;
private with KartenrohstoffeDatentypen;
private with KartenbasisgrundDatentypen;
private with KartenabmessungenRecord;

with LeseGrenzen;
with LeseSpeziesbelegung;

package GebaeudeanforderungenLogik is
   pragma Elaborate_Body;
   use type SpeziesDatentypen.Spieler_Enum;
   
   function AnforderungenErfüllt
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      IDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
     with
       Pre => (
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
private
   use type KartenbasisgrundDatentypen.Basisgrund_Enum;
   use type KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
   use type KartenerweiterungenDatentypen.Flussart_Enum;
   use type KartenrohstoffeDatentypen.Rohstoffe_Enum;
   use type KartenverbesserungDatentypen.Verbesserungen_Enum;
   use type KartenerweiterungenDatentypen.Wegart_Enum;
   
   Stadtumgebung : KartenabmessungenRecord.UmgebungDreiRecord;
   
   KartenWert : KartenabmessungenRecord.KartenfeldNaturalRecord;
   Stadtkoordinaten : KartenabmessungenRecord.KartenfeldNaturalRecord;
   
   -- Den Record und die LeerUmgebung mal in Globales verschieben? äöü
   type UmgebungRecord is record
      
      Basisgrund : KartenbasisgrundDatentypen.Basisgrund_Enum;
      Zusatzgrundart : KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      Flussart : KartenerweiterungenDatentypen.Flussart_Enum;
      Rohstoffe : KartenrohstoffeDatentypen.Rohstoffe_Enum;
      Verbesserung : KartenverbesserungDatentypen.Verbesserungen_Enum;
      Wegart : KartenerweiterungenDatentypen.Wegart_Enum;
      
   end record;
   
   LeerUmgebung : constant UmgebungRecord := (
                                              Basisgrund     => KartenbasisgrundDatentypen.Leer_Basisgrund_Enum,
                                              Zusatzgrundart => KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum,
                                              Flussart       => KartenerweiterungenDatentypen.Leer_Flussart_Enum,
                                              Rohstoffe      => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum,
                                              Verbesserung   => KartenverbesserungDatentypen.Leer_Verbesserungen_Enum,
                                              Wegart         => KartenerweiterungenDatentypen.Leer_Wegart_Enum
                                             );
   
   type UmgebungArray is array (KartenDatentypen.SenkrechteUmgebungDrei'Range, KartenDatentypen.WaagerechteUmgebungDrei'Range) of UmgebungRecord;
   Umgebung : UmgebungArray;
      
   procedure UmgebungDurchgehen
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord)
     with
       Pre => (
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
   
   
   function NotwendigeGebäudeVorhanden
     (StadtSpeziesNummerExtern : in StadtRecords.SpeziesStadtnummerRecord;
      GebäudeIDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
     with
       Pre => (
                 StadtSpeziesNummerExtern.Nummer in StadtKonstanten.AnfangNummer .. LeseGrenzen.Städtegrenzen (SpeziesExtern => StadtSpeziesNummerExtern.Spezies)
               and
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => StadtSpeziesNummerExtern.Spezies) /= SpeziesDatentypen.Leer_Spieler_Enum
              );
   
   function UmgebungVorhanden
     (BasisgrundExtern : in KartenbasisgrundDatentypen.Basisgrund_Enum;
      ZusatzgrundartExtern : in KartenzusatzgrundDatentypen.Zusatzgrundart_Enum;
      FlussartExtern : in KartenerweiterungenDatentypen.Flussart_Enum;
      RohstoffeExtern : in KartenrohstoffeDatentypen.Rohstoffe_Enum;
      VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum)
      return Boolean
     with
       Pre => (
                 BasisgrundExtern /= KartenbasisgrundDatentypen.Leer_Basisgrund_Enum
               or
                 ZusatzgrundartExtern /= KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum
               or
                 FlussartExtern /= KartenerweiterungenDatentypen.Leer_Flussart_Enum
               or
                 RohstoffeExtern /= KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum
               or
                 VerbesserungExtern /= KartenverbesserungDatentypen.Leer_Verbesserungen_Enum
               or
                 WegartExtern /= KartenerweiterungenDatentypen.Leer_Wegart_Enum
              );
   
   function NotwendigeUmgebung
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      GebäudeIDExtern : in StadtDatentypen.GebäudeIDVorhanden)
      return Boolean
     with
       Pre => (
                 LeseSpeziesbelegung.Belegung (SpeziesExtern => SpeziesExtern) /= SpeziesDatentypen.Leer_Spieler_Enum
              );

end GebaeudeanforderungenLogik;
