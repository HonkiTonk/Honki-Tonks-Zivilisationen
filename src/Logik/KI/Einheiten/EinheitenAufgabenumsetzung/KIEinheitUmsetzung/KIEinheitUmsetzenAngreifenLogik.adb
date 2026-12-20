with KartenRecordKonstanten;
with KartenabmessungenRecord;

with LeseEinheitenGebaut;

package body KIEinheitUmsetzenAngreifenLogik is

   function Angreifen
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord)
      return Boolean
   is
      use type KartenabmessungenRecord.KartenfeldNaturalRecord;
   begin
      
      case
        LeseEinheitenGebaut.KIZielKoordinaten (EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern) = KartenRecordKonstanten.LeerKoordinate
      is
         when True =>
            return False;
            
         when False =>
            return True;
      end case;
      
   end Angreifen;

end KIEinheitUmsetzenAngreifenLogik;
