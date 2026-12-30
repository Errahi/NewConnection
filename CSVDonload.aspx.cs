using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Text;

public partial class CSVDonload : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }
    public override void VerifyRenderingInServerForm(Control control)
    {


    }

    protected void btncsvdownload_Click(object sender, EventArgs e)
    {


        string filename = "Download";
        StringBuilder strData = new StringBuilder();
        try
        {
            for (int i = 0; i < 5; i++)
            {

                strData.Append("123400000018,http:\\112.196.3.254\\applicationform\\document\\paymnent.pdf,ADFGTH,675-RTR-768,4454565666,08-08-1988,08-08-1988,08-08-2016,10/11/2015 11:45:33 AM,A");
                strData.AppendLine(); 
            }
            strData.Append("123400000018,http:\\112.196.3.254\\applicationform\\document\\paymnent.pdf,ADFGTH,675-RTR-768,4454565666,08-08-1988,08-08-1988,08-08-2016,10/11/2015 11:45:33 AM,A");

            HttpContext.Current.Response.Clear();
            HttpContext.Current.Response.ClearHeaders();
            HttpContext.Current.Response.ContentType = "application/CSV";
            HttpContext.Current.Response.AppendHeader("content-disposition", "attachment; filename=" + filename + ".csv");
            HttpContext.Current.Response.Write(strData.ToString());
            //HttpContext.Current.ApplicationInstance.CompleteRequest();


            //HttpContext.Current.Response.ContentType = "application/octet-stream";
            //HttpContext.Current.Response.AppendHeader("content-Disposition", "attachment; filename=" + sAttachmentFileName + "\"");
            //HttpContext.Current.Response.Clear();
            //HttpContext.Current.Response.WriteFile(Server.MapPath("~/StudentDocFiles/" + sAttachmentFileName));
            HttpContext.Current.Response.Flush();
            HttpContext.Current.Response.End();

        }
        catch (Exception ex)
        {

            throw ex;
        }
    }
}