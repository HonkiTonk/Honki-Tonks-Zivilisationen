with KartenverbesserungDatentypen;
with KartendatenbankRecord;
with KartenerweiterungenDatentypen;

package VerbesserungenDatenbank is
   pragma Preelaborate;
   
   type VerbesserungenlisteArray is array (KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum'Range) of KartendatenbankRecord.VerbesserungenlisteRecord;
   Verbesserungenliste : VerbesserungenlisteArray;
   
   type WegelisteArray is array (KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum'Range) of KartendatenbankRecord.WegelisteRecord;
   Wegeliste : WegelisteArray;
         
end VerbesserungenDatenbank;
