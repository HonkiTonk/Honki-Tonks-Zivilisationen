with KartenverbesserungDatentypen;
with KartendatenbankRecord;
with KartenwegeDatentypenNeu;

package VerbesserungenDatenbank is
   pragma Preelaborate;
   
   type VerbesserungenlisteArray is array (KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum'Range) of KartendatenbankRecord.VerbesserungenlisteRecord;
   Verbesserungenliste : VerbesserungenlisteArray;
   
   type WegelisteArray is array (KartenwegeDatentypenNeu.Wegart_Vorhanden_Enum'Range) of KartendatenbankRecord.WegelisteRecord;
   Wegeliste : WegelisteArray;
         
end VerbesserungenDatenbank;
