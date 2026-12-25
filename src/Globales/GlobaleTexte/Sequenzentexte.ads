with ArraysHTSEB;
with TextKonstantenHTSEB;

package Sequenzentexte is
   pragma Elaborate_Body;
   
   IntroEnde : constant Positive := 2;
   AbspannEnde : constant Positive := 4;
   
   Intro : ArraysHTSEB.AllgemeinesTextArray (1 .. IntroEnde) := (others => TextKonstantenHTSEB.FehlenderText);
   Abspann : ArraysHTSEB.AllgemeinesTextArray (1 .. AbspannEnde) := (others => TextKonstantenHTSEB.FehlenderText);

end Sequenzentexte;
