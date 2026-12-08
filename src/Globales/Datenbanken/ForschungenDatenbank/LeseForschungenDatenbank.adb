with ForschungenDatenbank;
with ForschungKonstanten;
with ProduktionKonstanten;

package body LeseForschungenDatenbank is

   function Kosten
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in ForschungenDatentypen.ForschungIDMöglich)
      return ProduktionDatentypen.Lagermenge
   is begin

      case
        IDExtern
      is
         when ForschungKonstanten.LeerForschung =>
            return ProduktionKonstanten.LeerProduktion;

         when others =>
            return ForschungenDatenbank.Forschungsliste (SpeziesExtern, IDExtern).Kosten;
      end case;

   end Kosten;



   function AnforderungForschung
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      IDExtern : in ForschungenDatentypen.ForschungIDMöglich;
      WelcheAnforderungExtern : in ForschungenDatentypen.Forschung_Anforderung_Enum)
      return ForschungenDatentypen.ForschungIDUnmöglich
   is begin

      case
        IDExtern
      is
         when ForschungKonstanten.LeerForschung =>
            return ForschungKonstanten.ForschungUnmöglich;

         when others =>
            return ForschungenDatenbank.Forschungsliste (SpeziesExtern, IDExtern).Anforderung (WelcheAnforderungExtern);
      end case;

   end AnforderungForschung;



   function Verbesserungen
     (VerbesserungExtern : in BefehleDatentypen.Siedler_Verbesserung_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return ForschungenDatentypen.ForschungIDUnmöglich
   is begin

      return ForschungenDatenbank.TechnologieVerbesserungen (VerbesserungExtern, SpeziesExtern);

   end Verbesserungen;



   function Wege
     (WegartExtern : in AufgabenDatentypen.Einheitenbefehle_Wege_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return ForschungenDatentypen.ForschungIDUnmöglich
   is begin

      return ForschungenDatenbank.TechnologieWege (WegartExtern, SpeziesExtern);

   end Wege;



   function Umgebung
     (AnfangEndeExtern : in SystemDatentypenHTSEB.Anfang_Ende_Enum;
      SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum)
      return ForschungenDatentypen.ForschungIDUnmöglich
   is begin

      return ForschungenDatenbank.TechnologieUmgebungsgröße (AnfangEndeExtern, SpeziesExtern);

   end Umgebung;

end LeseForschungenDatenbank;
