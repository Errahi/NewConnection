<%@ WebHandler Language="C#" Class="UploadVendorDocuments" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public class UploadVendorDocuments : IHttpHandler {

    SqlConnection con = new SqlConnection();
    bool flag = false;

    SqlConnection conGCRT = new SqlConnection(ConfigurationManager.ConnectionStrings["cnnew"].ConnectionString);

    public void ProcessRequest(HttpContext context)
    {
        try
        {
            context.Response.ContentType = "text/plain";
            // Get Image
            String image = context.Request.Form["result"];
            image = image.Substring(image.IndexOf(',') + 1);


            // Allowed extensions
            String[] allowedExtensions = { ".gif", ".jpg", ".jpeg", ".png", ".pdf" };
            // Get file name
            String filename = context.Request.Form["name"].ToString();
            String ID = filename.Split('-')[1].Replace(" ", "");
            String Reason = "";
            String DocName = "";
            String IssuedBy = "0";

            //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
            String serverPath = "";
            String FileName = filename.Split('-')[0];
            // path to store images
            // Create the directory if needed...
            if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 1)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_ID/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_ID/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/NPR_ID/" + ID + "/");
            }
            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 2)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_DC/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_DC/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/NPR_DC/" + ID + "/");
            }

            else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 3)
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_FD/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_FD/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/NPR_FD/" + ID + "/");

            }
            else
            {
                if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_CH/" + ID)))
                {
                    System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/NPR_CH/" + ID));
                }
                serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/NPR_CH/" + ID + "/");

            }
            // Get the file extensions form the file name   
            String fileExtension = System.IO.Path.GetExtension(filename.Split('-')[0]).ToLower();

            if (allowedExtensions.Contains(fileExtension))
            {
                File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
                string FullPath = string.Empty;

                if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 1)
                {
                    FullPath = "/ApplyNew/NPR_ID/" + ID + "/" + FileName;
                }
                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 2)
                {
                    FullPath = "/ApplyNew/NPR_DC/" + ID + "/" + FileName;
                }
                else if (Convert.ToInt32(filename.Split('-')[2].ToString()) == 3)
                {
                    FullPath = "/ApplyNew/NPR_FD/" + ID + "/" + FileName;
                }
                else
                { 
                    FullPath = "/ApplyNew/NPR_CH/" + ID + "/" + FileName;
                    }




                SqlParameter[] Params =
                 {
                new SqlParameter("@id",Convert.ToInt32(ID)),
                new SqlParameter("@FilePath",FullPath),
               new SqlParameter("@DocumentType",filename.Split('-')[2])
            };

                //string Databasename = context.Session["Databasename"].ToString();
                //con = new SqlConnection(Databasename);
                Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(conGCRT, CommandType.StoredProcedure, "SaveNDCDocument", Params));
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

        catch (Exception ex)
        {
            LogWriter lw = new LogWriter(ex.Message + "UploadVendorDocuments_ProcessRequest");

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