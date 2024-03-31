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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol467")]
   public dynamic class gun_shotgun extends MovieClip
   {
      
      public function gun_shotgun()
      {
         super();
         addFrameScript(0,this.frame1,15,this.frame16);
      }
      
      public function onmade() : void
      {
         this.wep = 3;
         this.zpos = 9;
         this.ready = true;
         this.attachment = 0;
         this.xpos1 = 0.9;
         this.xpos2 = 1;
         this.stat_power = 1.1;
         this.stat_count = 3;
         this.stat_averange = 0.2;
         this.stat_bullets = 2;
         this.stat_class = 0;
         this.sou = MovieClip(root).s_wea_shotgun;
         this.len1 = 0;
         this.len2 = 15;
         this.size1 = 7;
         this.size2 = 3;
         this.forcars = false;
         MovieClip(root).create_gun(this);
         this.gotoAndStop(2);
      }
      
      internal function frame1() : *
      {
      }
      
      internal function frame16() : *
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
