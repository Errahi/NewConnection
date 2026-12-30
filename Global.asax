<%@ Application Language="C#" %>
<script runat="server">
    Int32 Status = 0;
    void Application_Start(object sender, EventArgs e) 
    {
        // Code that runs on application startup
        
        // Code that runs when a new session is startedhar
        System.Timers.Timer timScheduledTask = new System.Timers.Timer();
        // In this case, we'll run a task every minute  60 * 1000;
        timScheduledTask.Interval = (60 * 1000);    // This is Call automatically after every minute (60000; // 60 * 1000 (1 minute))

        timScheduledTask.Enabled = true;
        timScheduledTask.Start();

        // Add handler for Elapsed event
        timScheduledTask.Elapsed += new System.Timers.ElapsedEventHandler(timScheduledTask_Elapsed);
       
    }

    void SendMonthlyMail()
    { 
    
    }
    
    void Application_End(object sender, EventArgs e) 
    {
        //  Code that runs on application shutdown

    }
        
    void Application_Error(object sender, EventArgs e) 
    {
        // Code that runs when an unhandled error occurs
        Message.LastException = Server.GetLastError().GetBaseException();
        string message = "Error Caught in Application_Error event\n" +
        "Error in: " + Request.Url.ToString() +
        "\nError Message:" + Message.LastException.Message.ToString() +
        "\nStack Trace:" + Message.LastException.StackTrace.ToString();
        //ToDo: Write to event log.

    }

    void Session_Start(object sender, EventArgs e) 
    {
        
        Session["Start"]= "0";
        //Response.Redirect("login.aspx",false);
    }

    void timScheduledTask_Elapsed(object sender, System.Timers.ElapsedEventArgs e)
    {
        int Count = 0;
        if (DateTime.Now.ToShortTimeString().Equals("7:00 AM"))
        {
            //System.Threading.Thread.Sleep(60000*2);       // Sleep thread for 1 minute
            Message msgSendEmail = new Message();       // Send HtConnection OverDays
            if (DateTime.Today.Day == 1 && Count == 0)
            {
              // msgSendEmail.GetSubdivisionDetailwithMailID();
                Count++;
            }            
            msgSendEmail.GetMailDate();                   
            // Send Weekly To Consumer
            //msgSendEmail.SendWeeklyMailToConsumer();    // No Need to send mail to consumer
            
            // Send Pending Data Mail
            //msgSendEmail.SendDataPendingMail();
        }
    }

    void Session_End(object sender, EventArgs e) 
    {
        // Code that runs when a session ends. 
        // Note: The Session_End event is raised only when the sessionstate mode
        // is set to InProc in the Web.config file. If session mode is set to StateServer 
        // or SQLServer, the event is not raised.

    }
       
</script>
