package
{
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.system.*;
   import flash.text.*;
   import flash.ui.*;
   import flash.utils.*;
   
   use namespace namespace1;
   use namespace namespace2;
   use namespace namespace3;
   use namespace namespace4;
   use namespace namespace5;
   use namespace namespace6;
   use namespace namespace7;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol272")]
   public dynamic class item_grenade_shield extends MovieClip
   {
      
      public function item_grenade_shield()
      {
         super();
         addFrameScript(0,this.frame1,8,this.frame9);
      }
      
      internal function frame1() : *
      {
      }
      
      public function onmade() : void
      {
         this.wep = -2;
         this.zpos = 7;
         this.attachment = 0;
         this.xpos1 = 0.9;
         this.xpos2 = 1;
         this.ready = true;
         this.stat_power = 0;
         this.stat_count = 0;
         this.stat_averange = 0;
         this.stat_averange_min = 0;
         this.stat_averange_max = 0;
         this.stat_averange_add = 0;
         this.stat_averange_substract = 0;
         this.stat_bullets = 3;
         this.stat_class = 0;
         this.stat_cursor = 1;
         this.nadekind = 3;
         this.cost = 200;
         this.costupg = 0;
         this.len1 = 0;
         this.len2 = 3;
         this.size1 = 4;
         this.size2 = 4;
         this.forcars = false;
         MovieClip(root).create_gun(this);
         this.gotoAndStop(2);
      }
      
      internal function frame9() : *
      {
         this.ready = true;
         this.gotoAndStop(2);
      }
   }
}

namespace namespace1 = "adobe.utils";
namespace namespace2 = "flash.desktop";
namespace namespace3 = "flash.printing";
namespace namespace4 = "flash.profiler";
namespace namespace5 = "flash.sampler";
namespace namespace6 = "flash.text.engine";
namespace namespace7 = "flash.xml";
