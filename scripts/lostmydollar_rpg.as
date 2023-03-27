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
   
   [Embed(source="/_assets/assets.swf", symbol="symbol1560")]
   public dynamic class lostmydollar_rpg extends MovieClip
   {
      
      public function lostmydollar_rpg()
      {
         super();
         addFrameScript(0,this.frame1,9,this.frame10,14,this.frame15,29,this.frame30,39,this.frame40,49,this.frame50);
      }
      
      public function onmade() : void
      {
         this.wep = 5;
         this.zpos = 3 + 2;
         this.ready = true;
         this.attachment = 1;
         this.xpos1 = 0.6;
         this.xpos2 = 1;
         this.stat_power = 3.4;
         this.stat_count = 1;
         this.stat_averange = 0.2;
         this.stat_averange_min = 0;
         this.stat_averange_max = 0.4;
         this.stat_averange_add = 0.2;
         this.stat_averange_substract = 0.006;
         this.stat_bullets = 30;
         this.stat_class = 1;
         this.sou = MovieClip(root).s_wea_rocket;
         this.stat_cursor = 2;
         this.len1 = 0;
         this.len2 = 14;
         this.size1 = 14;
         this.size2 = 7;
         this.cost = 1800;
         this.costupg = 650;
         if(!MovieClip(root).MP_mode)
         {
            if(this.upg == 0)
            {
               this.stat_averange *= 2;
               this.stat_power *= 0.7;
            }
            if(this.upg == 1)
            {
               this.stat_averange *= 1.5;
               this.stat_power *= 0.8;
            }
            if(this.upg == 2)
            {
               this.stat_averange *= 1;
               this.stat_power *= 0.9;
            }
            if(this.upg == 3)
            {
               this.stat_averange *= 0.5;
               this.stat_power *= 1;
            }
         }
         this.forcars = false;
         MovieClip(root).create_gun(this);
         this.gotoAndStop(2);
      }
      
      internal function frame1() : *
      {
      }
      
      internal function frame10() : *
      {
         if(MovieClip(root) != null)
         {
            if(MovieClip(root).currentLabel == "gaming")
            {
               if(this.picken_by == -1 || MovieClip(root).mens[this.picken_by].curwea != this.idd)
               {
                  this.gotoAndPlay(7);
                  this.floatframe = 7;
               }
            }
         }
      }
      
      internal function frame15() : *
      {
         this.xpos1 = 0.6;
         this.xpos2 = 0.6;
      }
      
      internal function frame30() : *
      {
         this.xpos1 = 0.6;
         this.xpos2 = 1;
      }
      
      internal function frame40() : *
      {
         if(MovieClip(root) != null)
         {
            if(MovieClip(root).currentLabel == "gaming")
            {
               if(this.picken_by == -1 || MovieClip(root).mens[this.picken_by].curwea != this.idd)
               {
                  this.gotoAndPlay(7);
                  this.floatframe = 7;
               }
               else
               {
                  this.xpos1 = 0.6;
                  this.xpos2 = 1;
                  MovieClip(root).PlaySound(MovieClip(root).s_rl_reload,this.x,this.y);
               }
            }
         }
      }
      
      internal function frame50() : *
      {
         this.ready = true;
         this.gotoAndStop(2);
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
