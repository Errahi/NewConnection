<%@ WebHandler Language="C#" Class="UploadCEDetail" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadCEDetail : IHttpHandler
{
    SqlConnection con = new SqlConnection();
    bool flag = false;
    public void ProcessRequest(HttpContext context)
    {
        context.Response.ContentType = "text/plain";
        // Get Image
        //String RarZipFile = context.Request.Form["result"];

        context.Response.ContentType = "application/zip,application/x-rar-compressed";

        //HttpFileCollection files = context.Request.Files;
        //String image = context.Request.Form["file"];
        byte[] buffer = new byte[context.Request.InputStream.Length];

        using (BinaryReader br = new BinaryReader(context.Request.InputStream))
            br.Read(buffer, 0, buffer.Length);

        // Allowed extensions
        String[] allowedExtensions = { ".zip", ".rar" };
        // Get file name
        String filename = context.Request.Form["FileType"].ToString();
        String ApplicationID = context.Request.Form["UserID"];
        //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
        String serverPath = "";
        String FileName = filename;

        // Get the file extensions form the file name   
        String fileExtension = "." + context.Request.Form["Extension"];
        String UploadedBy = context.Request.Form["UploadedBy"];
        String DocType = string.Empty;
        String DocumentTitle = string.Empty;
        String DocumentName = string.Empty;
        Int32 IsReSubmitted = Convert.ToInt32(context.Request.Form["IsReSubmission"]);

        // Create the directory if needed...

        if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID)))
        {
            System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID));
        }
        serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEFiles/" + ApplicationID + "/");

        DocumentName = filename + fileExtension;
        String fullPath = serverPath + DocumentName;

        if (allowedExtensions.Contains(fileExtension))
        {
            File.WriteAllBytes(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ApplicationID) + '/' + filename + fileExtension + "", buffer);

            //Int32 Status = 0;
            if (filename == "SingleLindDiagram")
            {
                DocType = "1";
                DocumentTitle = filename;
                //Status = 0; // 
            }
            else
            {
                DocType = "2";
                DocumentTitle = filename;
                //Status = 1;
            }
            //SqlParameter[] Params = 
            //{ 
            //    new SqlParameter("@FilePath",fullPath),
            //    new SqlParameter("@UploadedDate",DateTime.Now),
            //    new SqlParameter("@ID",ID),
            //    new SqlParameter("@UploadedBy",UploadedBy),
            //    new SqlParameter("@Status",Status)  ,// Status For SingleLineDiagram Or Performa
            //    new SqlParameter("@FileName",filename +fileExtension) 
            //};

            //Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_UpdateApplicationFormCEDetail", Params));

            SqlParameter[] Params = 
                { 
                    new SqlParameter("@ApplicationID",ApplicationID),
                    new SqlParameter("@UploadedBy",UploadedBy),
                    new SqlParameter("@DocumentType",DocType),
                    new SqlParameter("@DocumentTitle",DocumentTitle),
                    new SqlParameter("@DocumentName",DocumentName),
                    new SqlParameter("@DocumentPath",fullPath),
                    new SqlParameter("@IsReSubmitted",IsReSubmitted),
                    new SqlParameter("@UploadedDate",DateTime.Now)
                };
            if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current. Session["AreaType"].ToString() == "1")
            {
                string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
                con = new SqlConnection(Databasename);

            }
            else if (HttpContext.Current .Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current. Session["AreaType"].ToString() == "2")
            {
                string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
                con = new SqlConnection(Databasename);


            }
            
            

            Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_SaveCEIDocumentDetail", Params));
            if (res > 0)
            {
                flag = true;
            }
            else
            {
                flag = false;
            }
            context.Response.Write(flag);
        }
        else
        {
            context.Response.Write(flag);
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