on(release){
   if(Key.isDown(17))
   {
      fscommand("fullscreen",true);
      Stage.align = "C";
      Stage.scaleMode = "noScale";
   }
   else
   {
      _root["aso#25830"]("<font color=\"#FFFF00\">Hold CTRL when You press this button</font>");
   }
}
