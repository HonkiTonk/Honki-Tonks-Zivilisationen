-- with KartenrohstoffeDatentypen;

-- with SchreibeWeltkarte;
with LeseWeltkarte;

with ZusatzgrundplatzierungssystemLogik;

package body RodenAnlegenLogik is

   procedure RodenAnlegen
     (KoordinatenExtern : in KartenabmessungenRecord.KartenfeldNaturalRecord)
   is begin
      
      ZusatzgrundplatzierungssystemLogik.Zusatzgrundentfernung (KoordinatenExtern => KoordinatenExtern);
      
      case
        LeseWeltkarte.Rohstoff (KoordinatenExtern => KoordinatenExtern)
      is
         -- when KartenrohstoffeDatentypen.Hochwertiges_Holz_Enum =>
         --   SchreibeWeltkarte.Rohstoff (KoordinatenExtern => KoordinatenExtern,
         --                                RohstoffeExtern   => KartenrohstoffeDatentypen.Leer_Rohstoffe_Enum);
            
         when others =>
            null;
      end case;
        
   end RodenAnlegen;

end RodenAnlegenLogik;
