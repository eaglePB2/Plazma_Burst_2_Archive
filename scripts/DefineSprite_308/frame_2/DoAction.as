set("aso#71929",_root["aso#56196"].colmap.hitTest(this._x - 20 + _root["aso#56196"]._x,this._y + _root["aso#56196"]._y,true));
set("aso#53962",_root["aso#56196"].colmap.hitTest(this._x + 20 + _root["aso#56196"]._x,this._y + _root["aso#56196"]._y,true));
set("aso#49365",_root["aso#56196"].colmap.hitTest(this._x + _root["aso#56196"]._x,this._y - 20 + _root["aso#56196"]._y,true));
set("aso#22625",_root["aso#56196"].colmap.hitTest(this._x + _root["aso#56196"]._x,this._y + 20 + _root["aso#56196"]._y,true));
if(eval("aso#71929") || eval("aso#53962") || eval("aso#22625") || eval("aso#49365"))
{
   set("aso#07863",0);
   set("aso#39200",0);
   if(eval("aso#71929") != eval("aso#53962"))
   {
      set("aso#39200",0);
      if(eval("aso#71929"))
      {
         set("aso#07863",1);
      }
      else
      {
         set("aso#07863",-1);
      }
   }
   else
   {
      set("aso#07863",0);
      if(eval("aso#22625"))
      {
         set("aso#39200",-1);
      }
      else
      {
         set("aso#39200",1);
      }
   }
   k = 0;
   while(k < _root.opt_eff * 0.5 + 1)
   {
      _root["aso#76947"](this._x,this._y,7,5 - Math.random() * 10 + eval("aso#07863") * 5,5 - Math.random() * 10 + eval("aso#39200") * 5);
      k++;
   }
}
else
{
   _root["aso#76947"](this._x,this._y,7);
}
