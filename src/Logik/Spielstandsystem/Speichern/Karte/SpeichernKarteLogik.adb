with Ada.Exceptions; use Ada.Exceptions;

with SystemDatentypenHTSEB;
with MeldungssystemHTSEB;
with UmwandlungssystemHTSEB;

with KartenKonstanten;
with LadezeitenDatentypen;
with KartenRecords;

with LeseWeltkarteneinstellungen;

with SpielstandAllgemeinesLogik;
with SpeichernSichtbarkeitLogik;
with LadezeitenLogik;
with SpeichernBasisgrundLogik;
with SpeichernZusatzbelegungLogik;
with KartentestsLogik;
with SpeichernRohstoffeLogik;

-- with DiagnosesystemHTSEB;

-- Bei Änderungen am Speichersystem auch immer das Ladesystem anpassen!
package body SpeichernKarteLogik is

   function Karte
     (DateiSpeichernExtern : in File_Type)
      return Boolean
   is begin
      
      -- Wenn ich hier auch noch die Dicke und Art des Kartenrands mitspeichere, dann könnte ich das beim Speichern der Karte sparen, wäre vermutlich kleiner? äöü
      -- Wobei ich ja immer noch den Zusatz und die Sichtbarkeit speichern muss, bringt dass denn viel? äöü
      KartenRecords.PermanenteKartenparameterRecord'Write (Stream (File => DateiSpeichernExtern),
                                                           LeseWeltkarteneinstellungen.GesamteEinstellungen);
      
      FelderanzahlZusatzgrund := SystemDatentypenHTSEB.AchtElemente'First;
      SpeichernZusatzbelegungLogik.Leersetzung;
      
      FelderanzahlSichtbarkeit := SystemDatentypenHTSEB.AchtElemente'First;
      SichtbarkeitFelderreiheFestgelegt := (others => (others => False));
      
      VorhandeneSpezies := SpielstandAllgemeinesLogik.VorhandeneSpeziesanzahl (SpeichernLadenExtern => True);
      GesamtgrößeSpezieszusammenfassung := 0;
      
      Ebenen := (LeseWeltkarteneinstellungen.EbeneAnfang, LeseWeltkarteneinstellungen.EbeneEnde);
      
      -- Hier und auch beim Laden/Kartengenerator nehme ich die Ebene einfach als gegeben hin, mal anpassen wenn ich die Ebenenanzahl einstellbar mache. äöü
      SpeicherzeitKarteBasiswert := 100.00 / (Float (KartentestsLogik.VorhandeneEbenen (EbenenExtern => Ebenen)) * Float (LeseWeltkarteneinstellungen.Senkrechte));
      
      case
        VorhandeneSpezies
      is
         when 1 .. 8 =>
            SpeicherzeitSichtbarkeitBasiswert := 100.00 / (Float (KartentestsLogik.VorhandeneEbenen (EbenenExtern => Ebenen)) * Float (LeseWeltkarteneinstellungen.Senkrechte));
              
         when others =>
            null;
      end case;
      
      EbeneSchleife:
      for EbeneSchleifenwert in Ebenen.EbeneAnfang .. Ebenen.EbeneEnde loop
         SenkrechteSchleife:
         for SenkrechteSchleifenwert in KartenKonstanten.AnfangSenkrechte .. LeseWeltkarteneinstellungen.Senkrechte loop
            WaagerechteSchleife:
            for WaagerechteSchleifenwert in KartenKonstanten.AnfangWaagerechte .. LeseWeltkarteneinstellungen.Waagerechte loop
               
               case
                 SpeichernBasisgrundLogik.Basisgrund (KoordinatenExtern    => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                      DateiSpeichernExtern => DateiSpeichernExtern)
               is
                  when False =>
                     return False;
                     
                  when True =>
                     SpeichernZusatzbelegungLogik.ZusätzeAbfragen (KoordinatenExtern => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                    FelderanzahlExtern => FelderanzahlZusatzgrund);
                     
                     FelderanzahlZusatzgrund := FelderanzahlZusatzgrund + 1;
               end case;
               
               case
                 SpeichernRohstoffeLogik.Rohstoffe (KoordinatenExtern    => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                    DateiSpeichernExtern => DateiSpeichernExtern)
               is
                  when False =>
                     return False;
                     
                  when True =>
                     null;
               end case;
                 
               
               if
                 FelderanzahlZusatzgrund <= SystemDatentypenHTSEB.AchtElemente'Last
               then
                  null;
                  
               elsif
                 SpeichernZusatzbelegungLogik.Aufteilung (DateiSpeichernExtern => DateiSpeichernExtern) = False
               then
                  return False;
                        
               else
                  FelderanzahlZusatzgrund := SystemDatentypenHTSEB.AchtElemente'First;
                  SpeichernZusatzbelegungLogik.Leersetzung;
               end if;
               
               case
                 VorhandeneSpezies
               is
                  when 1 .. 8 =>
                     SichtbarkeitFelderreiheFestgelegt
                       := SpeichernSichtbarkeitLogik.SichtbarkeitsbelegungFelderreihe (AktuelleSichtbarkeitFelderbelegungExtern => SichtbarkeitFelderreiheFestgelegt,
                                                                                       KoordinatenExtern                        => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                       FelderanzahlExtern                       => FelderanzahlSichtbarkeit);
                     FelderanzahlSichtbarkeit := FelderanzahlSichtbarkeit + 1;
                     
                     if
                       FelderanzahlSichtbarkeit <= SystemDatentypenHTSEB.AchtElemente'Last
                     then
                        null;
                        
                     elsif
                       False = SpeichernSichtbarkeitLogik.Felderreihe (DateiSpeichernExtern => DateiSpeichernExtern,
                                                                       SichtbarkeitExtern   => SichtbarkeitFelderreiheFestgelegt)
                     then
                        return False;
                        
                     else
                        FelderanzahlSichtbarkeit := SystemDatentypenHTSEB.AchtElemente'First;
                        SichtbarkeitFelderreiheFestgelegt := (others => (others => False));
                     end if;
                     
                  when 9 .. 18 =>
                     GesamtgrößeSpezieszusammenfassung := GesamtgrößeSpezieszusammenfassung
                       + SpeichernSichtbarkeitLogik.SpeicherverbrauchErmitteln (KoordinatenExtern       => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                VorhandeneSpeziesExtern => VorhandeneSpezies);
               end case;
               
            end loop WaagerechteSchleife;
         
            LadezeitenLogik.SpielstandSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Karte_Enum,
                                                 ZeitExtern            => SpeicherzeitKarteBasiswert);
            
            case
              VorhandeneSpezies
            is
               when 1 .. 8 =>
                  LadezeitenLogik.SpielstandSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum,
                                                       ZeitExtern            => SpeicherzeitSichtbarkeitBasiswert);
                  
               when others =>
                  null;
            end case;
            
         end loop SenkrechteSchleife;
      end loop EbeneSchleife;
            
      LadezeitenLogik.SpielstandMaximum (BerechnungszeitExtern => LadezeitenDatentypen.Karte_Enum);
      
      if
        FelderanzahlZusatzgrund = SystemDatentypenHTSEB.AchtElemente'First
      then
         null;
            
      elsif
        SpeichernZusatzbelegungLogik.Aufteilung (DateiSpeichernExtern => DateiSpeichernExtern) = False
      then
         return False;
                        
      else
         null;
      end if;
      
      case
        VorhandeneSpezies
      is
         when 1 .. 8 =>
            if
              FelderanzahlSichtbarkeit = SystemDatentypenHTSEB.AchtElemente'First
            then
               null;
            
            elsif
              False = SpeichernSichtbarkeitLogik.Felderreihe (DateiSpeichernExtern => DateiSpeichernExtern,
                                                              SichtbarkeitExtern   => SichtbarkeitFelderreiheFestgelegt)
            then
               return False;
                        
            else
               null;
            end if;
            
            LadezeitenLogik.SpielstandMaximum (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum);
      
            return True;
            
         when 9 .. 18 =>
            GesamteFelderanzahl := 5 * Positive (LeseWeltkarteneinstellungen.Senkrechte) * Positive (LeseWeltkarteneinstellungen.Waagerechte);
            ByteanzahlAchtFelderzusammenfassung := Float'Ceiling (Float (GesamteFelderanzahl) / 8.00) * Float (VorhandeneSpezies);
      end case;
      
      -- Die 0/1 in ein Enum umbasteln? äöü
      if
        Positive (ByteanzahlAchtFelderzusammenfassung) < GesamtgrößeSpezieszusammenfassung
      then
         SystemDatentypenHTSEB.EinByte'Write (Stream (File => DateiSpeichernExtern),
                                              0);
         return Felderzusammenfassung (DateiSpeichernExtern => DateiSpeichernExtern,
                                       EbenenExtern         => Ebenen);
                  
      else
         SystemDatentypenHTSEB.EinByte'Write (Stream (File => DateiSpeichernExtern),
                                              1);
         return Spezieszusammenfassung (DateiSpeichernExtern => DateiSpeichernExtern,
                                        EbenenExtern         => Ebenen);
      end if;
      
   exception
      when StandardAdaFehler : others =>
         MeldungssystemHTSEB.Logik (MeldungExtern => "SpeichernKarteLogik.Karte: Konnte nicht gespeichert werden: "
                                    & UmwandlungssystemHTSEB.Decode (TextExtern => Exception_Information (X => StandardAdaFehler)));
         return False;
         
   end Karte;
   
   
   
   function Felderzusammenfassung
     (DateiSpeichernExtern : in File_Type;
      EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord)
      return Boolean
   is begin
      
      FelderanzahlSichtbarkeit := SystemDatentypenHTSEB.AchtElemente'First;
      SichtbarkeitFelderreiheFestgelegt := (others => (others => False));
      
      SpeicherzeitSichtbarkeitBasiswert := 100.00 / (Float (KartentestsLogik.VorhandeneEbenen (EbenenExtern => EbenenExtern)) * Float (LeseWeltkarteneinstellungen.Senkrechte));
      
      EbeneSchleife:
      for EbeneSchleifenwert in EbenenExtern.EbeneAnfang .. EbenenExtern.EbeneEnde loop
         SenkrechteSchleife:
         for SenkrechteSchleifenwert in KartenKonstanten.AnfangSenkrechte .. LeseWeltkarteneinstellungen.Senkrechte loop
            WaagerechteSchleife:
            for WaagerechteSchleifenwert in KartenKonstanten.AnfangWaagerechte .. LeseWeltkarteneinstellungen.Waagerechte loop
               
               SichtbarkeitFelderreiheFestgelegt
                 := SpeichernSichtbarkeitLogik.SichtbarkeitsbelegungFelderreihe (AktuelleSichtbarkeitFelderbelegungExtern => SichtbarkeitFelderreiheFestgelegt,
                                                                                 KoordinatenExtern                        => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                                                 FelderanzahlExtern                       => FelderanzahlSichtbarkeit);
               FelderanzahlSichtbarkeit := FelderanzahlSichtbarkeit + 1;
                     
               if
                 FelderanzahlSichtbarkeit <= SystemDatentypenHTSEB.AchtElemente'Last
               then
                  null;
                        
               elsif
                 False = SpeichernSichtbarkeitLogik.Felderreihe (DateiSpeichernExtern => DateiSpeichernExtern,
                                                                 SichtbarkeitExtern   => SichtbarkeitFelderreiheFestgelegt)
               then
                  return False;
                  
               else
                  FelderanzahlSichtbarkeit := SystemDatentypenHTSEB.AchtElemente'First;
                  SichtbarkeitFelderreiheFestgelegt := (others => (others => False));
               end if;
               
            end loop WaagerechteSchleife;
            
            LadezeitenLogik.SpielstandSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum,
                                                 ZeitExtern            => SpeicherzeitSichtbarkeitBasiswert);
            
         end loop SenkrechteSchleife;
      end loop EbeneSchleife;
      
      if
        FelderanzahlSichtbarkeit = SystemDatentypenHTSEB.AchtElemente'First
      then
         null;
            
      elsif
        False = SpeichernSichtbarkeitLogik.Felderreihe (DateiSpeichernExtern => DateiSpeichernExtern,
                                                        SichtbarkeitExtern   => SichtbarkeitFelderreiheFestgelegt)
      then
         return False;
                        
      else
         null;
      end if;
            
      LadezeitenLogik.SpielstandMaximum (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum);
      
      return True;
      
   exception
      when StandardAdaFehler : others =>
         MeldungssystemHTSEB.Logik (MeldungExtern => "SpeichernKarteLogik.Felderzusammenfassung: Konnte nicht gespeichert werden: "
                                    & UmwandlungssystemHTSEB.Decode (TextExtern => Exception_Information (X => StandardAdaFehler)));
         return False;
      
   end Felderzusammenfassung;
   
   
   
   function Spezieszusammenfassung
     (DateiSpeichernExtern : in File_Type;
      EbenenExtern : in KartenabmessungenRecord.KartenebenenVorhandenRecord)
      return Boolean
   is begin
      
      SpeicherzeitSichtbarkeitBasiswert := 100.00 / (Float (KartentestsLogik.VorhandeneEbenen (EbenenExtern => EbenenExtern)) * Float (LeseWeltkarteneinstellungen.Senkrechte));
      
      EbeneSchleife:
      for EbeneSchleifenwert in EbenenExtern.EbeneAnfang .. EbenenExtern.EbeneEnde loop
         SenkrechteSchleife:
         for SenkrechteSchleifenwert in KartenKonstanten.AnfangSenkrechte .. LeseWeltkarteneinstellungen.Senkrechte loop
            WaagerechteSchleife:
            for WaagerechteSchleifenwert in KartenKonstanten.AnfangWaagerechte .. LeseWeltkarteneinstellungen.Waagerechte loop
               
               case
                 SpeichernSichtbarkeitLogik.Spezieszeile (KoordinatenExtern       => (EbeneSchleifenwert, SenkrechteSchleifenwert, WaagerechteSchleifenwert),
                                                          VorhandeneSpeziesExtern => VorhandeneSpezies,
                                                          DateiSpeichernExtern    => DateiSpeichernExtern)
               is
                  when False =>
                     return False;
                     
                  when True =>
                     null;
               end case;
               
            end loop WaagerechteSchleife;
            
            LadezeitenLogik.SpielstandSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum,
                                                 ZeitExtern            => SpeicherzeitSichtbarkeitBasiswert);
            
         end loop SenkrechteSchleife;
      end loop EbeneSchleife;
            
      LadezeitenLogik.SpielstandMaximum (BerechnungszeitExtern => LadezeitenDatentypen.Sichtbarkeit_Enum);
      
      return True;
      
   exception
      when StandardAdaFehler : others =>
         MeldungssystemHTSEB.Logik (MeldungExtern => "SpeichernKarteLogik.Spezieszusammenfassung: Konnte nicht gespeichert werden: "
                                    & UmwandlungssystemHTSEB.Decode (TextExtern => Exception_Information (X => StandardAdaFehler)));
         return False;
      
   end Spezieszusammenfassung;

end SpeichernKarteLogik;
