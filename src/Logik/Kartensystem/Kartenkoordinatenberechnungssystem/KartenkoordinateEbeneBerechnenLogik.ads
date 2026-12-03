with KartenDatentypen;

package KartenkoordinateEbeneBerechnenLogik is
   pragma Elaborate_Body;

   function KartenkoordinateEbeneBerechnen
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis;
   
private
   
   ÜberhangEbene : Integer;
   ZwischenwertEbene :Integer;
   
   
         
   function KartenkoordinateEbeneÜbergangUnten
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis;
   
   function KartenkoordinateEbeneÜbergangOben
     (EbeneExtern : in KartenDatentypen.EbeneVorhanden;
      ÄnderungEbeneExtern : in KartenDatentypen.EbeneBasis)
      return KartenDatentypen.EbeneBasis;

end KartenkoordinateEbeneBerechnenLogik;
