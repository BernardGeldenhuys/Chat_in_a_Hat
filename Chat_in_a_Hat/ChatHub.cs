using Microsoft.AspNet.SignalR;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.IO;

namespace Chat_in_a_Hat
{
    public class ChatHub : Hub
    {
        public void Send(string name, string message)
        {
            // Get the current timestamp 
            string timestamp = DateTime.Now.ToString("HH:MM");
            // Call the broadcastMessage method to update clients.
            Clients.All.broadcastMessage(name, message,timestamp);
            WriteToTextFile(name + ": "+timestamp+": " + message);
        }

        
        public void WriteToTextFile(string data)
        {
            /* Alternative code to write to a text file
            var fileDirectory = Path.Combine(Environment.GetFolderPath(Environment.SpecialFolder.ApplicationData), "ChatInAHat");
            var filePath = Path.Combine(fileDirectory, "history.log");

            if (!Directory.Exists(fileDirectory))
            {
                Directory.CreateDirectory(fileDirectory);
            }

            try
            {
                using (StreamWriter writer = new StreamWriter(filePath, true))
                {
                    writer.WriteLine(data);
                }
            }

            catch (IOException ex)
            {
                Console.WriteLine("An error occurred while writing to the file: " + ex.Message);
            }
             */ 

            //Bernard
            //string filePath = @"C:\Users\Yajna.Baran\Desktop\ITEHA3_B33_Assement_Tygervalley_X32P2HVM8__bkn4qrjf5\Chat_in_a_Hat\Chat_in_a_Hat\Chat_History\ChatHistory.txt";

            string filePath = HttpContext.Current.Server.MapPath("~/App_Data/ChatHistory.txt");

            try
            {
                using (System.IO.StreamWriter writer = new System.IO.StreamWriter(filePath, true))
                {
                    writer.WriteLine(data);
                }
            }

            catch (IOException ex)
            {
                Console.WriteLine("An error occurred while writing to the file: " + ex.Message);
            }
        } 



    }

   

}