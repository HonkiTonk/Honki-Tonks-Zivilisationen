with KartenverbesserungDatentypen;
with VerbesserungenDatenbank;
with KartenerweiterungenDatentypen;

with WegeStandard;
with VerbesserungenStandard;

package body StandardVerbesserungenDatenbank is

   procedure StandardVerbesserungenDatenbankLaden
   is begin
            
      VerbesserungenSchleife:
      for VerbesserungenSchleifenwert in KartenverbesserungDatentypen.Verbesserungen_Vorhanden_Enum'Range loop
         
         case
           VerbesserungenSchleifenwert
         is
            when VerbesserungenStandard.StadtlisteArray'Range =>
               VerbesserungenDatenbank.Verbesserungenliste (VerbesserungenSchleifenwert) := VerbesserungenStandard.Stadtliste (VerbesserungenSchleifenwert);
               
            when VerbesserungenStandard.GebildelisteArray'Range =>
               VerbesserungenDatenbank.Verbesserungenliste (VerbesserungenSchleifenwert) := VerbesserungenStandard.Gebildeliste (VerbesserungenSchleifenwert);
         end case;
         
      end loop VerbesserungenSchleife;
      
   end StandardVerbesserungenDatenbankLaden;
   
   
   
   procedure StandardWegeDatenbankLaden
   is begin
      
      WegeSchleife:
      for WegeSchleifenwert in KartenerweiterungenDatentypen.Wegart_Vorhanden_Enum'Range loop
         
         VerbesserungenDatenbank.Wegeliste (WegeSchleifenwert) := WegeStandard.Wegeliste (WegeSchleifenwert);
         
      end loop WegeSchleife;
      
   end StandardWegeDatenbankLaden;

end StandardVerbesserungenDatenbank;
