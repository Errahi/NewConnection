<%@ WebHandler Language="C#" Class="UploadFilesByType" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadFilesByType : IHttpHandler
{
    bool flag = false;
    SqlConnection con = new SqlConnection();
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
        String ID = filename.Split('_')[1].Replace(" ", "");
        String FileType = filename.Split('_')[2];
        //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
        String serverPath = "";
        String FileName = filename.Split('_')[0];

        // Get the file extensions form the file name   
        String fileExtension = System.IO.Path.GetExtension(filename.Split('_')[0]).ToLower();


        if (FileType == "DemandNotice")
        {
            // path to store images
            // Create the directory if needed...
            if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/DemandNotice/" + ID)))
            {
                System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/DemandNotice/" + ID));
            }
            serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/DemandNotice/" + ID + "/");
        }
        else if (FileType == "TestReport")
        {
            // path to store images
            // Create the directory if needed...
            if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TestReport/" + ID)))
            {
                System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TestReport/" + ID));
            }
            serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/TestReport/" + ID + "/");
        }
        else if (FileType == "CEReceipt")
        {
            // path to store images
            // Create the directory if needed...
            if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID)))
            {
                System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID));
            }
            serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEFiles/" + ID + "/");
        }
        //else if (FileType == "SingleLindDiagram")
        //{
        //    // path to store images
        //    // Create the directory if needed...
        //    if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID)))
        //    {
        //        System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID));
        //    }
        //    serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEFiles/" + ID + "/"); 
        //}
        //else if (FileType == "Performa")
        //{
        //    // path to store images
        //    // Create the directory if needed...
        //    if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID)))
        //    {
        //        System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/CEFiles/" + ID));
        //    }
        //    serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/CEFiles/" + ID + "/");
        //}

        if (allowedExtensions.Contains(fileExtension))
        {

            if (!File.Exists(serverPath + FileName))
            {
                File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
                flag = true;
                context.Response.Write(flag);
            }
            else
            {

                File.Delete(FileName);
                File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
                flag = true;
                context.Response.Write(flag);
            }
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