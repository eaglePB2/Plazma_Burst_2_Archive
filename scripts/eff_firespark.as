package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol141")]
   public dynamic class eff_firespark extends MovieClip
   {
      
      public function eff_firespark()
      {
         super();
         addFrameScript(80,this.frame81);
      }
      
      internal function frame81() : *
      {
         this.stop();
         this.visible = false;
      }
   }
}

