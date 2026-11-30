with Bedrock.Input; use Bedrock.Input;
with Thuja.Buffers; use Thuja.Buffers;
with Ada.Calendar; use Ada.Calendar;

package Thuja.Widgets.Buttons is

   type State is record
      Enabled           : Boolean := True;
      Highlighted_Until : Time := Time_Of (1901, 1, 1);
   end record;

   procedure Handle
     (S           : in out State;
      E           : Event;
      Used        : out Boolean;
      Was_Clicked : out Boolean);

   procedure Draw
     (Frame : in out Buffer;
      Area  : Rect;
      Text  : String;
      S     : State)
     with Pre => In_Range (Area);

end Thuja.Widgets.Buttons;
