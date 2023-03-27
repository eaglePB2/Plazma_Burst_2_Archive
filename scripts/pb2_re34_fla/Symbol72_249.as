package pb2_re34_fla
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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1915")]
   public dynamic class Symbol72_249 extends MovieClip
   {
      
      public var rays:ag_rays;
      
      public function Symbol72_249()
      {
         super();
         addFrameScript(0,this.frame1,59,this.frame60,89,this.frame90);
      }
      
      internal function frame1() : *
      {
         MovieClip(root).PlaySound_full(MovieClip(root).s_ship_incoming);
      }
      
      internal function frame60() : *
      {
         MovieClip(root).PlaySound_full(MovieClip(root).s_ship_explosion);
         MovieClip(root).PhysicsExplosion(this.parent.x,this.parent.y - 40,50 * 5,25 * 0.6,20 * 10,-1,"ship");
         MovieClip(root).PhysicsExplosion(this.parent.x - 150,this.parent.y - 40,30 * 5,15 * 0.6,10 * 10,-1,"ship");
         MovieClip(root).PhysicsExplosion(this.parent.x + 150,this.parent.y - 40,30 * 5,15 * 0.6,10 * 10,-1,"ship");
         if(!MovieClip(root).MP_mode && MovieClip(root).CMPG_THIS_LEVEL == 39)
         {
            MovieClip(root).EXEC_TRIGGER(1);
         }
      }
      
      internal function frame90() : *
      {
         this.stop();
      }
   }
}

namespace namespace1 = "adobe.utils";
namespace namespace2 = "flash.desktop";
namespace namespace3 = "flash.globalization";
namespace namespace4 = "flash.printing";
namespace namespace5 = "flash.profiler";
namespace namespace6 = "flash.sampler";
namespace namespace7 = "flash.sensors";
namespace namespace8 = "flash.text.engine";
namespace namespace9 = "flash.xml";
