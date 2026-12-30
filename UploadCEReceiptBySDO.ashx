<%@ WebHandler Language="C#" Class="UploadCEReceiptBySDO" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadCEReceiptBySDO : IHttpHandler
{

    bool flag = false;
    SqlConnection con = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);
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
        //String UploadedBy = context.Request.Form["UploadedBy"].ToString();
        String UploadedBy = context.Request.Form["UploadedBy"].ToString();
        String ID = filename.Split('_')[1].Replace(" ", "");
        String FileType = filename.Split('_')[2];
        //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
        String serverPath = "";
        String FileName = filename.Split('_')[0];

        // Get the file extensions form the file name   
        String fileExtension = System.IO.Path.GetExtension(filename.Split('_')[0]).ToLower();

        // String fullPath = serverPath + filename + fileExtension;
        String FileNameWithExtension =  filename + fileExtension;
        
        if (FileType == "CEReceipt")
        {
            // path to store images
            // Create the directory if needed...
            if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID)))
            {
                System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID));
            }
            serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEFiles/" + ID + "/");


        }
        Int32 PicApprovedStatus = 1;
        if (allowedExtensions.Contains(fileExtension))
        {
            File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
            //if (UploadedBy == "SDO")
            //{
            //    PicApprovedStatus = 2;
            //}
            SqlParameter[] Params = 
            { 
                new SqlParameter("@ApplicationID",ID),
                new SqlParameter("@UploadedBy",UploadedBy),
                new SqlParameter("@CEReceiptFile",FileName),
                new SqlParameter("@PicApprovedStatus",PicApprovedStatus),
                new SqlParameter("@UploadedDate",DateTime.Now)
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

            Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "UHBVN_SaveCEReceiptBySDONew", Params));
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