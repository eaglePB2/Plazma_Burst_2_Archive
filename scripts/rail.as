package
{
   import flash.display.MovieClip;
   
   [Embed(source="/_assets/assets.swf", symbol="symbol140")]
   public dynamic class rail extends MovieClip
   {
      
      public function rail()
      {
         super();
         addFrameScript(6,this.frame7);
      }
      
      internal function frame7() : *
      {
         this.stop();
         this.visible = false;
      }
   }
}

