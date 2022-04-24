on(release){
   if(_root.nick.text != "Your Name Here" && _root.nick.text != "Your Name Here!" && _root.nick.text != "Your Name Here!!" && _root.nick.text != "Your Name Here!!!")
   {
      _root["aso#61343"] = _root.nick.text;
      my_so.data.myname = _root["aso#61343"];
      _root.gotoAndStop(2);
   }
   else if(_root.nick.text == "Your Name Here")
   {
      _root.nick.text = "Your Name Here!";
   }
   else if(_root.nick.text == "Your Name Here!")
   {
      _root.nick.text = "Your Name Here!!";
   }
   else if(_root.nick.text == "Your Name Here!!")
   {
      _root.nick.text = "Your Name Here!!!";
   }
   else if(_root.nick.text == "Your Name Here!!!")
   {
      _root.nick.text = "LOL";
   }
}
