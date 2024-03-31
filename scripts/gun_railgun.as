package
{
   import flash.accessibility.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   
   use namespace namespace1;
   use namespace namespace2;
   use namespace namespace3;
   use namespace namespace4;
   use namespace namespace5;
   use namespace namespace6;
   use namespace namespace7;
   use namespace namespace8;
   use namespace namespace9;
   use namespace namespace10;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol463")]
   public dynamic class gun_railgun extends MovieClip
   {
      
      public function gun_railgun()
      {
         super();
         addFrameScript(0,this.frame1,17,this.frame18,29,this.frame30);
      }
      
      public function onmade() : void
      {
         this.wep = 4;
         this.zpos = 3;
         this.ready = true;
         this.attachment = 1;
         this.xpos1 = 0.4;
         this.xpos2 = 1;
         this.stat_power = 4;
         this.stat_count = 1;
         this.stat_averange = 0;
         this.stat_bullets = 1;
         this.stat_class = 2;
         this.sou = MovieClip(root).s_wea_railgun;
         this.len1 = 0;
         this.len2 = 25;
         this.size1 = 7;
         this.size2 = 5;
         this.forcars = false;
         MovieClip(root).create_gun(this);
         this.gotoAndStop(2);
      }
      
      internal function frame1() : *
      {
      }
      
      internal function frame18() : *
      {
         MovieClip(root).PlaySound(MovieClip(root).s_reload);
      }
      
      internal function frame30() : *
      {
         this.ready = true;
         this.gotoAndStop(2);
      }
   }
}

namespace namespace1 = "adobe.utils";
namespace namespace2 = "flash.desktop";
namespace namespace3 = "flash.external";
namespace namespace4 = "flash.globalization";
namespace namespace5 = "flash.printing";
namespace namespace6 = "flash.profiler";
namespace namespace7 = "flash.sampler";
namespace namespace8 = "flash.sensors";
namespace namespace9 = "flash.text.engine";
namespace namespace10 = "flash.xml";
