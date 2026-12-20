with KartenRecordKonstanten;
with KartenartDatentypen;

with KartenkoordinateEbeneBerechnenLogik;
with KartenkoordinateSenkrechteBerechnenLogik;
with KartenkoordinateWaagerechteBerechnenLogik;
with KartenkoordinatenWerteLogik;

-- Erweitern das es auch direkt einen Zweidimensionalen Bereich zurück gibt. äöü
-- Ist das Sinnvoll? Immerhin ist der Ebenenwert auch für die Korrektheit notwendig? äöü
package body KartenkoordinatenberechnungssystemLogik is

   function Koordinatenberechnung
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      ÄnderungExtern : in KartenabmessungenRecord.KartenfeldRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
   is begin
      
      return Berechnen.Berechnungen (KoordinatenExtern => KoordinatenExtern,
                                     ÄnderungExtern    => ÄnderungExtern);
      
   end Koordinatenberechnung;
   
   
   
   function KoordinatenberechnungEbenenfest
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      ÄnderungExtern : in KartenabmessungenRecord.KartenfeldumgebungRecord)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
   is begin
      
      return Berechnen.Berechnungen (KoordinatenExtern => KoordinatenExtern,
                                     ÄnderungExtern    => (KartenKonstanten.LeerEbeneÄnderung, ÄnderungExtern.Senkrechte, ÄnderungExtern.Waagerechte));
      
   end KoordinatenberechnungEbenenfest;
   
   
   
   function KoordinatenberechnungUmgebungfest
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
      ÄnderungExtern : in KartenDatentypen.EbeneBasis)
      return KartenabmessungenRecord.KartenfeldNaturalRecord
   is begin
      
      return Berechnen.Berechnungen (KoordinatenExtern => KoordinatenExtern,
                                     ÄnderungExtern    => (ÄnderungExtern, KartenKonstanten.LeerSenkrechteÄnderung, KartenKonstanten.LeerWaagerechte));
      
   end KoordinatenberechnungUmgebungfest;
   
   
   
   protected body Berechnen is
      
      function Berechnungen
        (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord;
         ÄnderungExtern : in KartenabmessungenRecord.KartenfeldRecord)
         return KartenabmessungenRecord.KartenfeldNaturalRecord
      is
         use type KartenabmessungenRecord.KartenfeldNaturalRecord;
      begin
      
         if
           KoordinatenExtern = KartenRecordKonstanten.LeerKoordinate
         then
            return KartenRecordKonstanten.LeerKoordinate;
         
         else
            null;
         end if;
      
         case
           ÄnderungExtern.Ebene
         is
            when KartenKonstanten.LeerEbeneÄnderung =>
               NeueKoordinate.Ebene := KoordinatenExtern.Ebene;
            
            when others =>
               NeueKoordinate.Ebene := KartenkoordinateEbeneBerechnenLogik.KartenkoordinateEbeneBerechnen (EbeneExtern         => KoordinatenExtern.Ebene,
                                                                                                           ÄnderungEbeneExtern => ÄnderungExtern.Ebene);
            
               if
                 NeueKoordinate.Ebene = KartenKonstanten.LeerEbene
               then
                  return KartenRecordKonstanten.LeerKoordinate;
               else
                  null;
               end if;
         end case;
      
         KartenkoordinatenWerteLogik.SenkrechteVerschiebungSchreiben (ÜbergangExtern => KartenartDatentypen.Senkrechte_Übergangslos_Enum);
      
         case
           ÄnderungExtern.Senkrechte
         is
            when KartenKonstanten.LeerSenkrechteÄnderung =>
               NeueKoordinate.Senkrechte := KoordinatenExtern.Senkrechte;
            
            when others =>
               NeueKoordinate.Senkrechte := KartenkoordinateSenkrechteBerechnenLogik.KartenkoordinateSenkrechteBerechnen (SenkrechteExtern         => KoordinatenExtern.Senkrechte,
                                                                                                                          ÄnderungSenkrechteExtern => ÄnderungExtern.Senkrechte);
      
               if
                 NeueKoordinate.Senkrechte = KartenKonstanten.LeerSenkrechte
               then
                  return KartenRecordKonstanten.LeerKoordinate;
            
               else
                  null;
               end if;
         end case;
      
         KartenkoordinatenWerteLogik.WaagerechteVerschiebungSchreiben (ÜbergangExtern => KartenartDatentypen.Waagerechte_Übergangslos_Enum);
            
         case
           ÄnderungExtern.Waagerechte
         is
            when KartenKonstanten.LeerWaagerechteÄnderung =>
               NeueKoordinate.Waagerechte := KoordinatenExtern.Waagerechte;
            
            when others =>
               NeueKoordinate.Waagerechte := KartenkoordinateWaagerechteBerechnenLogik.KartenkoordinateWaagerechteBerechnen (WaagerechteExtern         => KoordinatenExtern.Waagerechte,
                                                                                                                             ÄnderungWaagerechteExtern => ÄnderungExtern.Waagerechte);
            
               if
                 NeueKoordinate.Waagerechte = KartenKonstanten.LeerWaagerechte
               then
                  return KartenRecordKonstanten.LeerKoordinate;
                  
               else
                  null;
               end if;
         end case;
      
         case
           KartenkoordinatenWerteLogik.SenkrechteVerschiebungLesen
         is
            when KartenartDatentypen.Senkrechte_Übergangslos_Enum | KartenartDatentypen.Senkrechte_Übergang_Enum =>
               null;
            
            when KartenartDatentypen.Senkrechte_Rückwärts_Verschobener_Übergang_Enum | KartenartDatentypen.Senkrechte_Verschobener_Übergang_Enum =>
               NeueKoordinate.Waagerechte := KartenkoordinateWaagerechteBerechnenLogik.WaagerechteVerschieben (WaagerechteExtern => NeueKoordinate.Waagerechte);
         end case;
      
         case
           KartenkoordinatenWerteLogik.WaagerechteVerschiebungLesen
         is
            when KartenartDatentypen.Waagerechte_Übergangslos_Enum | KartenartDatentypen.Waagerechte_Übergang_Enum =>
               null;
            
            when KartenartDatentypen.Waagerechte_Rückwärts_Verschobener_Übergang_Enum | KartenartDatentypen.Waagerechte_Verschobener_Übergang_Enum =>
               NeueKoordinate.Senkrechte := KartenkoordinateSenkrechteBerechnenLogik.SenkrechteVerschieben (SenkrechteExtern => NeueKoordinate.Senkrechte);
         end case;
      
         return NeueKoordinate;
      
      end Berechnungen;
      
   end Berechnen;

end KartenkoordinatenberechnungssystemLogik;
