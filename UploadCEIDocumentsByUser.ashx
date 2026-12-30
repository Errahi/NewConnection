<%@ WebHandler Language="C#" Class="UploadFiles" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadFiles : IHttpHandler
{

    bool flag = false;
    Int32 Status = 0;
    SqlConnection con = new SqlConnection();
    public void ProcessRequest(HttpContext context)
    {
        if (context.Request.Files.Count > 0)
        {
            HttpFileCollection files = context.Request.Files;
            String FilePath = string.Empty;
            for (int i = 0; i < files.Count; i++)
            {
                HttpPostedFile file = files[i];

                string ApplicationID = files.AllKeys[i].Split('_')[1].ToString();
                string DocType = files.AllKeys[i].Split('_')[2].ToString();
                string DocumentTitle = files.AllKeys[i].Split('_')[3].ToString();
                string UploadedBy = files.AllKeys[i].Split('_')[4].ToString();
                string IsReSubmitted = files.AllKeys[i].Split('_')[5].ToString();
                Int32 Type = Convert.ToInt32(files.AllKeys[i].Split('_')[6].ToString());            // IF TYPE=1  THEN DOCUMENT UPLOAD FIRST TIME AND TYPE=2 RESUBMITTED
                string FileExtension = System.IO.Path.GetExtension(files.AllKeys[i].Split('_')[0]).ToLower();
                string DocumentName = DocumentTitle + FileExtension;
                string ServerPath = context.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID);

                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID));
                }
                FilePath = ServerPath + "/" + DocumentName;

                file.SaveAs(FilePath);
                Int32 res = 0;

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
                
                // Document uploaded first time
                if (Type == 1)
                {
                    SqlParameter[] Params = 
                { 
                    new SqlParameter("@ApplicationID",ApplicationID),
                    new SqlParameter("@UploadedBy",UploadedBy),
                    new SqlParameter("@DocumentType",DocType),
                    new SqlParameter("@DocumentTitle",DocumentTitle),
                    new SqlParameter("@DocumentName",DocumentName),
                    new SqlParameter("@DocumentPath",FilePath),
                    new SqlParameter("@IsReSubmitted",IsReSubmitted),
                    new SqlParameter("@UploadedDate",DateTime.Now)
                };

                    res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_SaveCEIDocumentDetailByUser", Params));
                }
                else if (Type == 2)
                {
                    SqlParameter[] Params = 
                { 
                    new SqlParameter("@ApplicationID",ApplicationID),
                    new SqlParameter("@UploadedBy",UploadedBy),
                    new SqlParameter("@DocumentType",DocType),
                    new SqlParameter("@DocumentTitle",DocumentTitle),
                    new SqlParameter("@DocumentName",DocumentName),
                    new SqlParameter("@DocumentPath",FilePath),
                    new SqlParameter("@IsReSubmitted",IsReSubmitted),
                    new SqlParameter("@UploadedDate",DateTime.Now)
                };

                    res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_ReSubmitCEIDocumentDetailByUser", Params));
                }

                if (res > 0)
                {
                    Status = res;
                }
            }
            flag = true;
            context.Response.Write(Status);
        }
        else
        {
            flag = true;
            context.Response.Write(Status);
        }

    }

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}