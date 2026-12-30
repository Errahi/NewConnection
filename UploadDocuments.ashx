<%@ WebHandler Language="C#" Class="UploadFile" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Configuration;
using Microsoft.ApplicationBlocks.Data;
using System.Net;

public class UploadFile : IHttpHandler
{
    SqlConnection con = new SqlConnection();
    bool flag = false;
    Int32 Status = 0;
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        // Get Image
        String image = context.Request.Form["result"];
        image = image.Substring(image.IndexOf(',') + 1);


        // Allowed extensions
        String[] allowedExtensions = { ".gif", ".jpg", ".jpeg", ".png" };
        // Get file name
        String filename = context.Request.Form["name"].ToString();
        string[] SplitFileName = filename.Split('_');
        string Title = SplitFileName[3].ToString();

        String ID = SplitFileName[1].Replace(" ", "");
        //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
        String serverPath = "";
        // path to store images
        // Create the directory if needed...

        if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Document/" + ID)))
        {
            System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/Document/" + ID));
        }
        serverPath = HttpContext.Current.Server.MapPath(@"~/ApplyNew/Document/" + ID + "/");

        // Get the file extensions form the file name   
        String fileExtension = System.IO.Path.GetExtension(filename.Split('_')[0]).ToLower();
        String FileName = System.IO.Path.GetFileNameWithoutExtension(filename.Split('_')[0]) + fileExtension;
        if (allowedExtensions.Contains(fileExtension))
        {
            //File.WriteAllBytes(serverPath + uniqueName, Convert.FromBase64String(image));
            //uniqueName = ID + '_' + uniqueName + fileExtension;
            File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
            string FullPath = "/ApplyNew/Document/" + ID + "/" + FileName;
            // Update Record in the table ApplicationForm
            SqlParameter[] Params = 
            { 
                new SqlParameter("@ApplicationFormID",Convert.ToInt32(ID)),
                new SqlParameter("@DocumentName",FileName),
                new SqlParameter("@FilePath",FullPath),
                new SqlParameter("@UploadedDate",DateTime.Now),
                new SqlParameter("@DocumentType",filename.Split('_')[2]),
                new SqlParameter("@DocumentTitle",Title),
            };

            if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
            {
                string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);

            }
            else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
            {
                string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);


            }
            

            Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "sp_UHBVN_UploadDocument ", Params));
            if (res > 0)
            {
                // *************************************** This Code is Used in GetRecord.asmx *******************************
                //string ConnectionDetail = string.Empty;
                //// Get Document Count 
                //SqlParameter[] param = 
                //                        { 
                //                            new SqlParameter("@ApplicationFormID",Convert.ToInt32(ID))
                //                        };
                //DataSet dsConnDetail = SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "GETDOCUMENTDETAIL ", param);
                //if (dsConnDetail.Tables.Count > 0 && dsConnDetail.Tables[0].Rows.Count > 0)
                //{
                //    // if (Convert.ToInt32(dsConnDetail.Tables[0].Rows[0]["Count"]) == 7)
                //    if (Convert.ToInt32(dsConnDetail.Tables[0].Rows[0]["Count"]) > 6)
                //    {
                //        string UserEmailID = string.Empty;
                //        if (dsConnDetail.Tables[0].Rows[0]["SDOEmail"].ToString() == "NA")
                //        {
                //            UserEmailID = ConfigurationManager.AppSettings["AdminEmailID"].ToString();
                //        }
                //        else
                //        {
                //            UserEmailID = dsConnDetail.Tables[0].Rows[0]["SDOEmail"].ToString();
                //        }
                //        // Send SMS
                //        SendSMS("" + dsConnDetail.Tables[0].Rows[0]["SDOMobileNumber"] + "", "Dear " + dsConnDetail.Tables[0].Rows[0]["SectionByUser"] + "<br/>New connection applied in your Sub-division.Please check the details");

                //        // Send Email
                //        ConnectionDetail = "<table width='100%' border='1px' bordercolor='#000'><thead><th>Name</th><th>Address</th><th>Phone Number</th><th>Email Id</th><th>Applied Date</th></thead><tbody>";
                //        ConnectionDetail += "<tr><td>" + dsConnDetail.Tables[0].Rows[0]["Name"] + "</td><td>" + dsConnDetail.Tables[0].Rows[0]["FullAddress"] + "</td><td>" + dsConnDetail.Tables[0].Rows[0]["PhoneNumber"] + "</td><td>" + dsConnDetail.Tables[0].Rows[0]["EmailID"] + "</td><td>" + dsConnDetail.Tables[0].Rows[0]["Date"] + "</td></tr>";
                //        ConnectionDetail += "</tbody></table>";
                //        SendNewConnectionEmail(UserEmailID, "New Connection Applied", ConnectionDetail, "", dsConnDetail.Tables[0].Rows[0]["SectionByUser"].ToString());
                //    }
                //}
                Status = res;
            }
            flag = true;
            context.Response.Write(Status);
        }
        else
        {
            context.Response.Write(Status);
        }
    }

    /// <summary>
    /// Send Sms To SDO if Seven document uploaded
    /// </summary>
    //private void SendSMS(string mobileNumber, string txtMessage)
    //{
    //    if (!string.IsNullOrEmpty(mobileNumber) && mobileNumber != "0000000000")
    //    {
    //        string url = string.Empty, pwd = string.Empty, uid = string.Empty, sender = string.Empty;
    //        string strMobileNumber = string.Empty, strMessage = string.Empty;
    //        try
    //        {
    //            StringBuilder sb = new StringBuilder();
    //            uid = ConfigurationManager.AppSettings["smsusername"].ToString();
    //            pwd = ConfigurationManager.AppSettings["smspassword"].ToString();
    //            url = ConfigurationManager.AppSettings["smsurl"].ToString();
    //            sender = ConfigurationManager.AppSettings["sender"].ToString();
    //            String strPost = url + "&user=" + uid + "&password=" + pwd + "&PhoneNumber=" + mobileNumber + "&Text=" + txtMessage + "&sender=" + sender;

    //            strMobileNumber = "91" + mobileNumber;

    //            object req = (HttpWebRequest)WebRequest.Create(strPost);
    //            WebResponse response = ((HttpWebRequest)req).GetResponse();
    //            StreamReader streamReader = new StreamReader(response.GetResponseStream());
    //            string sTransLatedText = streamReader.ReadToEnd();
    //        }

    //        catch (Exception ex)
    //        {
    //            throw new Exception(ex.Message);
    //        }
    //    }
    //}

    /// <summary>
    /// Send Email to SDO if Seven document uploaded
    /// </summary>
    //private String SendNewConnectionEmail(String EmailId, String Subject, String Description, String Remarks, String ApplicantName)
    //{
    //    String result = string.Empty;
    //    try
    //    {
    //        if (!string.IsNullOrEmpty(EmailId))
    //        {

    //            StringBuilder mailBody = new StringBuilder();
    //            mailBody.Append("<table width='100%' border='1px' bordercolor='#000'><tr rowspan='5'><th><h1>Haryana Bijli Vitran Nigam</h1></th></tr>");
    //            mailBody.Append("<tr rowspan='5'>");
    //            mailBody.Append("<td>Dear Sir ," + ApplicantName + " <br /> New connecton applied in your Sub-Division.Please check the details.<p>" + Description + "</td>");
    //            mailBody.Append("</tr>");
    //            mailBody.Append("</table>");
    //            mailBody.Append("<br/>");
    //            mailBody.Append("" + Remarks + "");
    //            mailBody.Append("<br/>");

    //            mailBody.Append("<span>Thanks & Regards</span>");
    //            mailBody.Append("</tr>");
    //            mailBody.Append("<br/>");
    //            mailBody.Append("<span>Haryana Bijli Vitran Nigam<span>");


    //            String from = "", pwd = "";
    //            from = ConfigurationManager.AppSettings["AdminEmailID"].ToString();
    //            pwd = ConfigurationManager.AppSettings["AdminEmailPwd"].ToString();
    //            System.Net.Mail.MailMessage Mail = new System.Net.Mail.MailMessage(from, EmailId);
    //            Mail.Sender = new System.Net.Mail.MailAddress(from);
    //            Mail.From = new System.Net.Mail.MailAddress(from);
    //            Mail.Subject = Subject;
    //            System.Net.Mail.SmtpClient client = new System.Net.Mail.SmtpClient("smtp.googlemail.com", 587);
    //            client.UseDefaultCredentials = false;
    //            client.Credentials = new System.Net.NetworkCredential(from, pwd);
    //            Mail.IsBodyHtml = true;
    //            Mail.Priority = System.Net.Mail.MailPriority.High;
    //            client.EnableSsl = true;
    //            Mail.Body = mailBody.ToString();
    //            client.Send(Mail);
    //            Mail.Dispose();
    //            result = "SUCCESS";
    //        }
    //    }
    //    catch (Exception ex)
    //    {
    //        result = "FAIL";
    //        throw new Exception(ex.ToString());
    //    }

    //    return result;
    //}

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}