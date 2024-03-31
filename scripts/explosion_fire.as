package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol279")]
   public dynamic class explosion_fire extends MovieClip
   {
      
      public var expl:MovieClip;
      
      public function explosion_fire()
      {
         super();
         addFrameScript(20,this.frame21);
      }
      
      internal function frame21() : *
      {
         this.stop();
         this.visible = false;
      }
   }
}

