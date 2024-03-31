package pb2_re10_fla
{
   import adobe.utils.*;
   import flash.accessibility.*;
   import flash.desktop.*;
   import flash.display.*;
   import flash.errors.*;
   import flash.events.*;
   import flash.external.*;
   import flash.filters.*;
   import flash.geom.*;
   import flash.globalization.*;
   import flash.media.*;
   import flash.net.*;
   import flash.net.drm.*;
   import flash.printing.*;
   import flash.profiler.*;
   import flash.sampler.*;
   import flash.sensors.*;
   import flash.system.*;
   import flash.text.*;
   import flash.text.engine.*;
   import flash.text.ime.*;
   import flash.ui.*;
   import flash.utils.*;
   import flash.xml.*;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol224")]
   public dynamic class player_12 extends MovieClip
   {
      
      public var gui:MovieClip;
      
      public var body:MovieClip;
      
      public var arm1:MovieClip;
      
      public var toe:MovieClip;
      
      public var head:MovieClip;
      
      public var arm2:MovieClip;
      
      public var leg1:MovieClip;
      
      public var leg2:MovieClip;
      
      public function player_12()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
         MovieClip(root).create_player(this);
      }
   }
}

