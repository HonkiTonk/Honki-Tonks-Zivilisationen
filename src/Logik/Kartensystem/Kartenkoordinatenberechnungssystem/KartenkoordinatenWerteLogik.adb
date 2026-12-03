package body KartenkoordinatenWerteLogik is

   procedure SenkrechteVerschiebungSchreiben
     (ÜbergangExtern : in KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum)
   is begin
      
      VerschiebungSenkrechte := ÜbergangExtern;
      
   end SenkrechteVerschiebungSchreiben;
   
   

   procedure WaagerechteVerschiebungSchreiben
     (ÜbergangExtern : in KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum)
   is begin
      
      VerschiebungWaagerechte := ÜbergangExtern;
      
   end WaagerechteVerschiebungSchreiben;
   
   

   function SenkrechteVerschiebungLesen
      return KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum
   is begin
      
      return VerschiebungSenkrechte;
      
   end SenkrechteVerschiebungLesen;
   
   

   function WaagerechteVerschiebungLesen
      return KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum
   is begin
      
      return VerschiebungWaagerechte;
      
   end WaagerechteVerschiebungLesen;

end KartenkoordinatenWerteLogik;
