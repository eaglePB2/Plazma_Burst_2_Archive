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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol226")]
   public dynamic class gun_real_rifle extends MovieClip
   {
      
      public function gun_real_rifle()
      {
         super();
         addFrameScript(0,this.frame1,5,this.frame6);
      }
      
      public function onmade() : void
      {
         this.wep = 2;
         this.zpos = 3;
         this.ready = true;
         this.attachment = 1;
         this.xpos1 = 0.6;
         this.xpos2 = 1;
         this.stat_power = 0.8;
         this.stat_count = 1;
         this.stat_averange = 0.15;
         this.stat_bullets = 5;
         this.stat_class = 0;
         this.sou = MovieClip(root).s_wea_real_rifle;
         this.len1 = 0;
         this.len2 = 38;
         this.size1 = 8;
         this.size2 = 6;
         this.forcars = false;
         MovieClip(root).create_gun(this);
         this.gotoAndStop(2);
      }
      
      internal function frame1() : *
      {
      }
      
      internal function frame6() : *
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
