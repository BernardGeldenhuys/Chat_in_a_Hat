using Microsoft.Owin;
using Owin;
using Serilog;
using System;
using System.Threading.Tasks;
using System.Web.Hosting;

[assembly: OwinStartup(typeof(Chat_in_a_Hat.Startup))]

namespace Chat_in_a_Hat
{
    public class Startup
    {
        public void Configuration(IAppBuilder app)
        {
            /* 
            //Configure Serilog to write to a text file 
            var fileDirectory = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "ChatInAHat");
            var filePath = Path.Combine(fileDirectory, "output.log");

            if (!Directory.Exists(fileDirectory))
            {
                Directory.CreateDirectory(fileDirectory);
            }

            try
            {
                Log.Logger = new LoggerConfiguration()
                    .WriteTo.File(filePath)
                    .CreateLogger();
            }

            catch (Exception ex)
            {
                //Log the exception with more details
                Log.Error(ex, "An Exception Occured: {message}", ex.Message);
            }
            */






            //Configure Serilog to write to a text file 
            try
            {
                //Bernard
                /*
                Log.Logger = new LoggerConfiguration()
                    .WriteTo.File(@"C:\Users\Yajna.Baran\Desktop\ITEHA3_B33_Assement_Tygervalley_X32P2HVM8__bkn4qrjf5\Chat_in_a_Hat\Chat_in_a_Hat\Logs\LogFile.txt")
                    .CreateLogger(); */

                string logPath = HostingEnvironment.MapPath("~/App_Data/LogFile.txt");

                Log.Logger = new LoggerConfiguration()
                    .WriteTo.File(logPath)
                    .CreateLogger();
            }

            catch (Exception ex)
            {
                //Log the exception with more details
                Log.Error(ex, "An Exception Occured: {message}", ex.Message);
            }

            app.MapSignalR();

        }
    }
}
