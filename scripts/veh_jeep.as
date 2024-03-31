package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol104")]
   public dynamic class veh_jeep extends MovieClip
   {
      
      public var gui:MovieClip;
      
      public var w1:MovieClip;
      
      public var w2:MovieClip;
      
      public var carbody:MovieClip;
      
      public function veh_jeep()
      {
         super();
         addFrameScript(0,this.frame1);
      }
      
      internal function frame1() : *
      {
      }
   }
}

