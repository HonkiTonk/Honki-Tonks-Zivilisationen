with KartenKonstanten;
with LadezeitenDatentypen;
with RohstoffKonstanten;
with KartenbasisgrundDatentypen;

with SchreibeWeltkarte;
with LeseWeltkarte;

with ZufallsgeneratorenKartenLogik;
with KartengeneratorVariablenLogik;
with UmwandlungenRecords;
with LadezeitenLogik;

package body KartengeneratorKernrohstoffeLogik is

   procedure Rohstoffe
     (LadezeitbasisExtern : in SystemDatentypenHTSEB.LadezeitBasis)
   is begin
      
      SenkrechteSchleife:
      for SenkrechteSchleifenwert in KartenKonstanten.AnfangSenkrechte .. KartengeneratorVariablenLogik.KartengrößeLesen.Senkrechte loop
         WaagerechteSchleife:
         for WaagerechteSchleifenwert in KartenKonstanten.AnfangWaagerechte .. KartengeneratorVariablenLogik.KartengrößeLesen.Waagerechte loop
            
            -- Die beiden Generatoren in einen Zusammenfassen. äöü
            -- Sollte möglich sein mit einer einzelnen Boolean abfrage. äöü
            -- Oder doch nicht so einfach? äöü
            -- case
            --   KartengeneratorVariablenLogik.RohstoffMehrfachLesen
            --  is
            --    when True =>
            RohstoffMehrfach (KoordinatenExtern => (KartenKonstanten.KernKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
            
            --    when False =>
            --       RohstoffEinmal (KoordinatenExtern => (KartenKonstanten.KernKonstante, SenkrechteSchleifenwert, WaagerechteSchleifenwert));
            --   end case;
            
         end loop WaagerechteSchleife;
         
         LadezeitenLogik.KartengeneratorSchreiben (BerechnungszeitExtern => LadezeitenDatentypen.Generiere_Rohstoffe_Enum,
                                                   ZeitExtern            => LadezeitbasisExtern);
         
      end loop SenkrechteSchleife;
      
   end Rohstoffe;
   
   
   
   procedure RohstoffMehrfach
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
   is begin
      
      VorhandenerGrund := LeseWeltkarte.Gesamtgrund (KoordinatenExtern => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern));
      
      case
        VorhandenerGrund.Basisgrund
      is
         when KartenbasisgrundDatentypen.Basisgrund_Kernfläche_Flüssig_Enum'Range =>
            return;
            
         when others =>
            VorhandenerFluss := LeseWeltkarte.Flussart (KoordinatenExtern => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern));
      end case;
      
      RohstoffeSchleife:
      for RohstoffeSchleifenwert in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Range loop
         GenerierungSchleife:
         loop
      
            Rohstoff := ZufallsgeneratorenKartenLogik.KartengeneratorRohstoffbereich (AnfangExtern => KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'First,
                                                                                      EndeExtern   => KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Last);
            
            if
              RohstoffKonstanten.BasisgrundRohstoffe (VorhandenerGrund.Basisgrund, Rohstoff) = True
              or
                RohstoffKonstanten.ZusatzgrundRohstoffe (VorhandenerGrund.Zusatzgrund.Zusatzgrundart, Rohstoff) = True
              or
                RohstoffKonstanten.FlussRohstoffe (VorhandenerFluss, Rohstoff) = True
            then
               SchreibeWeltkarte.Rohstoffe (KoordinatenExtern    => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern),
                                            RohstoffnummerExtern => RohstoffeSchleifenwert,
                                            RohstoffExtern       => Rohstoff);
                  
               exit GenerierungSchleife;
               
            else
               null;
            end if;
                    
         end loop GenerierungSchleife;
      end loop RohstoffeSchleife;
      
   end RohstoffMehrfach;
   
   
   
   procedure RohstoffEinmal
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord)
   is begin
      
      VorhandenerGrund := LeseWeltkarte.Gesamtgrund (KoordinatenExtern => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern));
      
      RohstoffeSchleife:
      for RohstoffeSchleifenwert in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Range loop
         GenerierungSchleife:
         loop
      
            Rohstoff := ZufallsgeneratorenKartenLogik.KartengeneratorRohstoffbereich (AnfangExtern => KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'First,
                                                                                      EndeExtern   => KartenrohstoffeDatentypen.Rohstoffe_Mineralien_Erde'Last);
                        
            if
              False = RohstoffeVergleichen (KoordinatenExtern => KoordinatenExtern,
                                            RohstoffExtern    => Rohstoff)
            then
               null;
            
            elsif
              RohstoffKonstanten.BasisgrundRohstoffe (VorhandenerGrund.Basisgrund, Rohstoff) = True
              or
                RohstoffKonstanten.ZusatzgrundRohstoffe (VorhandenerGrund.Zusatzgrund.Zusatzgrundart, Rohstoff) = True
              or
                RohstoffKonstanten.FlussRohstoffe (VorhandenerFluss, Rohstoff) = True
            then
               SchreibeWeltkarte.Rohstoffe (KoordinatenExtern    => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern),
                                            RohstoffnummerExtern => RohstoffeSchleifenwert,
                                            RohstoffExtern       => Rohstoff);
                  
               exit GenerierungSchleife;
                  
            else
               null;
            end if;
            
         end loop GenerierungSchleife;
      end loop RohstoffeSchleife;
      
   end RohstoffEinmal;
   
   
   
   function RohstoffeVergleichen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldVorhandenRecord;
      RohstoffExtern : in KartenrohstoffeDatentypen.Rohstoffe_Vorhanden_Enum)
      return Boolean
   is
      use type KartenrohstoffeDatentypen.Rohstoffe_Enum;
   begin
      
      VergleichenSchleife:
      for VergleichenSchleifenwert in KartenrohstoffeDatentypen.Rohstoffanzahl_Enum'Range loop
                  
         if
           RohstoffExtern = LeseWeltkarte.Rohstoffe (KoordinatenExtern    => UmwandlungenRecords.KartenfeldVorhandenNatural (KoordinatenExtern => KoordinatenExtern),
                                                     RohstoffnummerExtern => VergleichenSchleifenwert)
         then
            return False;
            
         else
            null;
         end if;
               
      end loop VergleichenSchleife;
      
      return True;
      
   end RohstoffeVergleichen;

end KartengeneratorKernrohstoffeLogik;
