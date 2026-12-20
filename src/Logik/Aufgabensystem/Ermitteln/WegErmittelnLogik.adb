with EinheitenRecordKonstanten;
with ProduktionKonstanten;
with KartenzusatzgrundDatentypen;

with LeseWeltkarte;
with LeseForschungenDatenbank;

with MeldungssystemHTSEB;
with ForschungstestsLogik;
with ArbeitszeitWegLogik;
with AufgabeFestlegenLogik;

package body WegErmittelnLogik is
   
   function WegErmitteln
     (EinheitSpeziesNummerExtern : in EinheitenRecords.SpeziesEinheitnummerRecord;
      AnlegenTestenExtern : in Boolean;
      KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Boolean
   is begin
      
      Gesamtgrund := LeseWeltkarte.Gesamtgrund (KoordinatenExtern => KoordinatenExtern);
      
      case
        ArbeitszeitWegLogik.Basiszeit (EinheitSpeziesNummerExtern.Spezies, Gesamtgrund.Basisgrund)
      is
         when ProduktionKonstanten.UnmöglicheArbeit =>
            return False;
         
         when others =>
            WegVorhanden := LeseWeltkarte.Wegart (KoordinatenExtern => KoordinatenExtern);
      end case;

      case
        Gesamtgrund.Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Land_Enum'Range =>
            Arbeitswerte := OberflächeLand (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies,
                                             WegartExtern  => WegVorhanden,
                                             GrundExtern   => Gesamtgrund);
            
         when KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Wasser_Enum'Range =>
            Arbeitswerte := OberflächeWasser (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies,
                                             WegartExtern  => WegVorhanden,
                                               GrundExtern   => Gesamtgrund);
            
         when KartenbasisgrundDatentypen.Basisgrund_Unterfläche_Land_Enum'Range =>
            Arbeitswerte := UnterflächeLand (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies,
                                             WegartExtern  => WegVorhanden,
                                              GrundExtern   => Gesamtgrund);
            
         when KartenbasisgrundDatentypen.Basisgrund_Unterfläche_Wasser_Enum'Range =>
            Arbeitswerte := UnterflächeWasser (SpeziesExtern => EinheitSpeziesNummerExtern.Spezies,
                                             WegartExtern  => WegVorhanden,
                                                GrundExtern   => Gesamtgrund);
               
         when others =>
            return False;
      end case;
      
      case
        Arbeitswerte.Aufgabe
      is
         when AufgabenDatentypen.Leer_Aufgabe_Enum =>
            return False;
            
         when AufgabenDatentypen.Einheitenbefehle_Wege_Enum'Range =>
            null;
            
         when others =>
            MeldungssystemHTSEB.Logik (MeldungExtern => "WegErmittelnLogik.WegErmitteln: Falsche Aufgabe: " & Arbeitswerte.Aufgabe'Wide_Wide_Image);
            return False;
      end case;
      
      case
        AnlegenTestenExtern
      is
         when True =>
            AufgabeFestlegenLogik.AufgabeFestlegen (ArbeitExtern               => (Arbeitswerte.Aufgabe, Arbeitswerte.Arbeitszeit, False),
                                                    EinheitSpeziesNummerExtern => EinheitSpeziesNummerExtern);
            
         when False =>
            null;
      end case;
      
      return True;
      
   end WegErmitteln;
   
   
   
   function OberflächeLand
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      GrundExtern : in KartenRecords.KartengrundRecord)
      return EinheitenRecords.ArbeitRecord
   is begin
            
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Straße_Enum | KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            if
              True = ForschungstestsLogik.TechnologieVorhanden (SpeziesExtern     => SpeziesExtern,
                                                                TechnologieExtern => LeseForschungenDatenbank.Wege (WegartExtern  => WelcheWegart (WegartExtern),
                                                                                                                    SpeziesExtern => SpeziesExtern))
            then
               WelcheArbeit := WelcheWegart (WegartExtern);
               
            else
               return EinheitenRecordKonstanten.KeineArbeit;
            end if;
            
         when others =>
            return EinheitenRecordKonstanten.KeineArbeit;
      end case;
      
      Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => ProduktionKonstanten.MinimaleArbeitszeit,
                                         ZusatzwertExtern => ArbeitszeitWegLogik.Basiszeit (SpeziesExtern, GrundExtern.Basisgrund));

      case
        GrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            null;

         when others =>
            Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => Arbeitszeit,
                                               ZusatzwertExtern => ArbeitszeitWegLogik.Zusatzzeit (SpeziesExtern, GrundExtern.Zusatzgrund.Zusatzgrundart));
      end case;
      
      return (WelcheArbeit, Arbeitszeit);
   
   end OberflächeLand;

   
     
   function OberflächeWasser
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      GrundExtern : in KartenRecords.KartengrundRecord)
      return EinheitenRecords.ArbeitRecord
   is
      use type SpeziesDatentypen.Spezies_Enum;
   begin
      
      -- Eventuell noch Wege für andere Spezies auf Küstengewässer zulassen? äöü
      if
        GrundExtern.Basisgrund in KartenbasisgrundDatentypen.Basisgrund_Oberfläche_Wasser_Enum'Range
        and
          SpeziesExtern /= SpeziesDatentypen.Ekropa_Enum
      then
         return EinheitenRecordKonstanten.KeineArbeit;
         
      else
         null;
      end if;
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Straße_Enum | KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            if
              True = ForschungstestsLogik.TechnologieVorhanden (SpeziesExtern     => SpeziesExtern,
                                                                TechnologieExtern => LeseForschungenDatenbank.Wege (WegartExtern  => WelcheWegart (KartenerweiterungenDatentypen.Schiene_Enum),
                                                                                                                    SpeziesExtern => SpeziesExtern))
            then
               WelcheArbeit := WelcheWegart (KartenerweiterungenDatentypen.Schiene_Enum);
               
            else
               return EinheitenRecordKonstanten.KeineArbeit;
            end if;
            
         when others =>
            return EinheitenRecordKonstanten.KeineArbeit;
      end case;
      
      Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => ProduktionKonstanten.MinimaleArbeitszeit,
                                         ZusatzwertExtern => ArbeitszeitWegLogik.Basiszeit (SpeziesExtern, GrundExtern.Basisgrund));

      case
        GrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            null;

         when others =>
            Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => Arbeitszeit,
                                               ZusatzwertExtern => ArbeitszeitWegLogik.Zusatzzeit (SpeziesExtern, GrundExtern.Zusatzgrund.Zusatzgrundart));
      end case;
      
      return (WelcheArbeit, Arbeitszeit);
   
   end OberflächeWasser;
     
     
     
   function UnterflächeLand
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      GrundExtern : in KartenRecords.KartengrundRecord)
      return EinheitenRecords.ArbeitRecord
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum => -- KartenerweiterungenDatentypen.Straße_Enum | KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            if
              True = ForschungstestsLogik.TechnologieVorhanden (SpeziesExtern     => SpeziesExtern,
                                                                TechnologieExtern => LeseForschungenDatenbank.Wege (WegartExtern  => WelcheWegart (KartenerweiterungenDatentypen.Tunnel_Enum),
                                                                                                                    SpeziesExtern => SpeziesExtern))
            then
               WelcheArbeit := WelcheWegart (KartenerweiterungenDatentypen.Tunnel_Enum);
               
            else
               return EinheitenRecordKonstanten.KeineArbeit;
            end if;
            
         when others =>
            return EinheitenRecordKonstanten.KeineArbeit;
      end case;
      
      Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => ProduktionKonstanten.MinimaleArbeitszeit,
                                         ZusatzwertExtern => ArbeitszeitWegLogik.Basiszeit (SpeziesExtern, GrundExtern.Basisgrund));

      case
        GrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            null;

         when others =>
            Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => Arbeitszeit,
                                               ZusatzwertExtern => ArbeitszeitWegLogik.Zusatzzeit (SpeziesExtern, GrundExtern.Zusatzgrund.Zusatzgrundart));
      end case;
      
      return (WelcheArbeit, Arbeitszeit);
      
   end UnterflächeLand;
     
     
     
   -- Das ist doch ein wenig sinnfrei, oder? äöü
   -- Vielleicht Wasserröhren? Ähnlich wie ein Tunnel? äöü
   function UnterflächeWasser
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Vorhanden_Enum;
      WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum;
      GrundExtern : in KartenRecords.KartengrundRecord)
      return EinheitenRecords.ArbeitRecord
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Straße_Enum | KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            if
              True = ForschungstestsLogik.TechnologieVorhanden (SpeziesExtern     => SpeziesExtern,
                                                                TechnologieExtern => LeseForschungenDatenbank.Wege (WegartExtern  => WelcheWegart (WegartExtern),
                                                                                                                    SpeziesExtern => SpeziesExtern))
            then
               WelcheArbeit := WelcheWegart (WegartExtern);
               
            else
               return EinheitenRecordKonstanten.KeineArbeit;
            end if;
            
         when others =>
            return EinheitenRecordKonstanten.KeineArbeit;
      end case;
      
      Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => ProduktionKonstanten.MinimaleArbeitszeit,
                                         ZusatzwertExtern => ArbeitszeitWegLogik.Basiszeit (SpeziesExtern, GrundExtern.Basisgrund));

      case
        GrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            null;

         when others =>
            Arbeitszeit := ArbeitszeitPrüfen (GrundwertExtern  => Arbeitszeit,
                                               ZusatzwertExtern => ArbeitszeitWegLogik.Zusatzzeit (SpeziesExtern, GrundExtern.Zusatzgrund.Zusatzgrundart));
      end case;
      
      return EinheitenRecordKonstanten.KeineArbeit;
      
      -- return (WelcheArbeit, Arbeitszeit);
   
   end UnterflächeWasser;

end WegErmittelnLogik;
