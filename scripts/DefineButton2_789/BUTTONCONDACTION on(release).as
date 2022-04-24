on(release){
   if(Key.isDown(17))
   {
      fscommand("fullscreen",false);
      Stage.align = "C";
      Stage.scaleMode = "showAll";
   }
   else
   {
      _root["aso#25830"]("<font color=\"#FFFF00\">Hold CTRL when You press this button</font>");
   }
}
