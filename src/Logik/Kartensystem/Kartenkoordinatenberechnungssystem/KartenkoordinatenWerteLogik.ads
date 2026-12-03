with KartenartDatentypen;
with KartenDatentypen;

package KartenkoordinatenWerteLogik is
   pragma Preelaborate;

   -- Achsenverschiebung einstellbar machen. äöü
   VerschiebungswertSenkrechte : constant KartenDatentypen.Achsenverschiebung := 0.50;
   VerschiebungswertWaagerechte : constant KartenDatentypen.Achsenverschiebung := 0.50;
   
   procedure SenkrechteVerschiebungSchreiben
     (ÜbergangExtern : in KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum);

   procedure WaagerechteVerschiebungSchreiben
     (ÜbergangExtern : in KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum);
   
   

   function SenkrechteVerschiebungLesen
      return KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;

   function WaagerechteVerschiebungLesen
      return KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
   
   
private
   
   VerschiebungSenkrechte : KartenartDatentypen.Kartenform_Senkrechte_Einstellbar_Enum;
   
   VerschiebungWaagerechte : KartenartDatentypen.Kartenform_Waagerechte_Einstellbar_Enum;
      
end KartenkoordinatenWerteLogik;
