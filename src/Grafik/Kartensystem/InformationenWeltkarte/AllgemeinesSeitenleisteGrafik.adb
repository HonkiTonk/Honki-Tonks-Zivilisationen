with TextKonstantenHTSEB;

with KarteneffekteDatentypen;
with KartenzusatzgrundDatentypen;
with KartenrohstoffeDatentypen;

with LeseWeltkarte;
with LeseZeiger;

with TextberechnungenHoeheGrafik;
with AufgabenbeschreibungenGrafik;
with KartenbeschreibungenGrafik;
with TextaccessverwaltungssystemErweitertGrafik;

package body AllgemeinesSeitenleisteGrafik is

   function AllgemeineInformationen
     (SpeziesExtern : in SpeziesDatentypen.Spezies_Enum;
      TextpositionExtern : in Sf.System.Vector2.sfVector2f;
      MaximaleTextbreiteExtern : in Float)
      return Float
   is begin
        
      YTextposition := TextpositionExtern.y;
      
      case
        SpeziesExtern
      is
         when SpeziesKonstanten.LeerSpezies =>
            Leerzeilen := AnzuzeigenderText'Last;
            
         when others =>
            Leerzeilen := 0;
            AktuelleKoordinaten := LeseZeiger.KoordinatenAktuell (SpeziesExtern => SpeziesExtern);
            
            AnzuzeigenderText (1) := Gesamtgrund (GesamtgrundExtern => LeseWeltkarte.Gesamtgrund (KoordinatenExtern => AktuelleKoordinaten));
            AnzuzeigenderText (2) := Rohstoffe (RohstoffeExtern => LeseWeltkarte.AlleRohstoffe (KoordinatenExtern => AktuelleKoordinaten));
            AnzuzeigenderText (3) := Verbesserung (VerbesserungExtern => LeseWeltkarte.Verbesserung (KoordinatenExtern => AktuelleKoordinaten));
            AnzuzeigenderText (4) := Wegart (WegartExtern => LeseWeltkarte.Wegart (KoordinatenExtern => AktuelleKoordinaten));
            AnzuzeigenderText (5) := Fluss (FlussExtern => LeseWeltkarte.Gesamtfluss (KoordinatenExtern => AktuelleKoordinaten));
            AnzuzeigenderText (6) := Feldeffekte (KoordinatenExtern => AktuelleKoordinaten);
      
            TextSchleife:
            for TextSchleifenwert in TextaccessVariablen.KarteAllgemeinesAccess'Range loop
         
               if
                 AnzuzeigenderText (TextSchleifenwert) = TextKonstantenHTSEB.LeerUnboundedString
               then
                  Leerzeilen := Leerzeilen + 1;
            
               else
                  YTextposition := TextaccessverwaltungssystemErweitertGrafik.TextSkalierenZeichnen (TextExtern               => To_Wide_Wide_String (Source => AnzuzeigenderText (TextSchleifenwert)),
                                                                                                     TextpositionExtern       => (TextpositionExtern.x, YTextposition),
                                                                                                     MaximaleTextbreiteExtern => MaximaleTextbreiteExtern,
                                                                                                     TextAccessExtern         => TextaccessVariablen.KarteAllgemeinesAccess (TextSchleifenwert));
               end if;
         
            end loop TextSchleife;
      end case;
      
      YTextposition := TextberechnungenHoeheGrafik.Leerzeilen (LeerzeilenExtern => Leerzeilen,
                                                               PositionExtern   => YTextposition);
         
      YTextposition := TextberechnungenHoeheGrafik.NeueTextposition (PositionExtern   => YTextposition,
                                                                     ZusatzwertExtern => TextberechnungenHoeheGrafik.KleinerZeilenabstand);
      
      return YTextposition;

   end AllgemeineInformationen;
   
   
   
   function Gesamtgrund
     (GesamtgrundExtern : in KartenRecords.KartengrundRecord)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        GesamtgrundExtern.Zusatzgrund.Zusatzgrundart
      is
         when KartenzusatzgrundDatentypen.Leer_Zusatzgrundart_Enum =>
            return KartenbeschreibungenGrafik.KurzbeschreibungBasisgrund (KartenGrundExtern => GesamtgrundExtern.Basisgrund);
         
         when others =>
            return KartenbeschreibungenGrafik.KurzbeschreibungBasisgrund (KartenGrundExtern => GesamtgrundExtern.Basisgrund) & TextKonstantenHTSEB.Trennzeichen
              & KartenbeschreibungenGrafik.KurzbeschreibungZusatzgrund (KartenGrundExtern => GesamtgrundExtern.Zusatzgrund.Zusatzgrundart);
      end case;
      
   end Gesamtgrund;
   
   
   
   -- Muss auch eine Leeroption haben, da im Himmel/Orbit keine Ressourcen sind.
   -- Wenn überall Rohstoffe korrekt generiert werden diese Textausgabe umbauen. äöü
   -- Wenn ich die Änderbarkeit von Rohstoffen, bsw. durch Krieg oder Landwirtschaft, einbauen will, dann brauch ich immer eine leeroption- äöü
   function Rohstoffe
     (RohstoffeExtern : in KartenArrays.RohstoffeArray)
      return Unbounded_Wide_Wide_String
   is
      use type KartenrohstoffeDatentypen.Rohstoffanzahl_Enum;
   begin
      
      Zwischenspeicher := TextKonstantenHTSEB.LeerUnboundedString;
      
      RohstoffeSchleife:
      for RohstoffeSchleifenwert in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Range loop
         
         case
           RohstoffeExtern (RohstoffeSchleifenwert)
         is
            when KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum =>
               null;
               -- return TextKonstantenHTSEB.LeerUnboundedString;
            
            when others =>
               Zwischenspeicher := Zwischenspeicher & KartenbeschreibungenGrafik.Rohstoffname (KartenRohstoffeExtern => RohstoffeExtern (RohstoffeSchleifenwert));
               
               if
                 RohstoffeSchleifenwert = KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Last
               then
                  null;
                  
               else
                  Zwischenspeicher := Zwischenspeicher & TextKonstantenHTSEB.Trennzeichen;
               end if;
         end case;
         
      end loop RohstoffeSchleife;
      
      return Zwischenspeicher;
      
   end Rohstoffe;
   
   
   
   -- Nach den Rohstoffen auch die Verebsserungen hier umbauen. äöü
   function Verbesserung
     (VerbesserungExtern : in KartenverbesserungDatentypen.Verbesserungen_Enum)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        VerbesserungExtern
      is
         when KartenverbesserungDatentypen.Leer_Verbesserungen_Enum =>
            return TextKonstantenHTSEB.LeerUnboundedString;
            
         when others =>
            return AufgabenbeschreibungenGrafik.KurzbeschreibungVerbesserung (KartenVerbesserungExtern => VerbesserungExtern);
      end case;
      
   end Verbesserung;
   
   
   
   function Wegart
     (WegartExtern : in KartenerweiterungenDatentypen.Wegart_Enum)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        WegartExtern
      is
         when KartenerweiterungenDatentypen.Leer_Wegart_Enum =>
            return TextKonstantenHTSEB.LeerUnboundedString;
            
         when others =>
            return AufgabenbeschreibungenGrafik.KurzbeschreibungWeg (KartenWegExtern => WegartExtern);
      end case;
      
   end Wegart;
   
   
   
   function Fluss
     (FlussExtern : in KartenRecords.FlussRecord)
      return Unbounded_Wide_Wide_String
   is begin
      
      case
        FlussExtern.Flussart
      is
         when KartenerweiterungenDatentypen.Leer_Flussart_Enum =>
            return TextKonstantenHTSEB.LeerUnboundedString;
            
         when others =>
            return KartenbeschreibungenGrafik.KurzbeschreibungFluss (KartenFlussExtern => FlussExtern);
      end case;
      
   end Fluss;
   
   
   
   function Feldeffekte
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
      return Unbounded_Wide_Wide_String
   is begin
      
      Zwischenspeicher := TextKonstantenHTSEB.LeerUnboundedString;
      
      FeldeffekteSchleife:
      for FeldeffektSchleifenwert in KarteneffekteDatentypen.Effekt_Kartenfeld_Vorhanden_Enum'Range loop
      
         if
           False = LeseWeltkarte.Effekt (KoordinatenExtern   => KoordinatenExtern,
                                         WelcherEffektExtern => FeldeffektSchleifenwert)
         then
            null;
            
         elsif
           Zwischenspeicher = TextKonstantenHTSEB.LeerUnboundedString
         then
            Zwischenspeicher := KartenbeschreibungenGrafik.KurzbeschreibungFeldeffekte (FeldeffekteExtern => FeldeffektSchleifenwert);
                  
         else
            Zwischenspeicher := Zwischenspeicher & TextKonstantenHTSEB.Trennzeichen & KartenbeschreibungenGrafik.KurzbeschreibungFeldeffekte (FeldeffekteExtern => FeldeffektSchleifenwert);
         end if;
         
      end loop FeldeffekteSchleife;
      
      return Zwischenspeicher;
      
   end Feldeffekte;

end AllgemeinesSeitenleisteGrafik;
