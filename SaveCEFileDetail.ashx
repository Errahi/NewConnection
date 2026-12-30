<%@ WebHandler Language="C#" Class="SaveCEFileDetail" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class SaveCEFileDetail : IHttpHandler {
    SqlConnection con = new SqlConnection();
    bool flag = false;
    Int32 Status = 0;
    public void ProcessRequest (HttpContext context) {
        context.Response.ContentType = "text/plain";
        // Get Image
        String image = context.Request.Form["result"];
        image = image.Substring(image.IndexOf(',') + 1);


        // Allowed extensions
        String[] allowedExtensions = { ".gif", ".jpg", ".jpeg", ".png" };
        // Get file name
        String filename = context.Request.Form["name"].ToString();
        String ID = filename.Split('_')[1].Replace(" ", "");
        //String uniqueName = Guid.NewGuid().ToString("N").Substring(0, 8);
        String serverPath = "";
        String FileName = filename.Split('_')[0];
        String FileType = filename.Split('_')[2];
        // path to store images
        // Create the directory if needed...

        if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/Apply/CEFiles/" + ID)))
        {
            System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/Apply/CEFiles/" + ID));
        }
        serverPath = HttpContext.Current.Server.MapPath("~/Apply/CEFiles/" + ID + "/");

        // Get the file extensions form the file name   
        String fileExtension = System.IO.Path.GetExtension(filename.Split('_')[0]).ToLower();

        if (allowedExtensions.Contains(fileExtension))
        {
            File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
            string FullPath = "/Apply/Document/" + ID + "/" + FileName;
            // Update Record in the table ApplicationForm
            SqlParameter[] Params = 
            { 
                new SqlParameter("@ApplicationFormID",Convert.ToInt32(ID)),
                new SqlParameter("@FileName",FileName),
                new SqlParameter("@FilePath",FullPath),
                new SqlParameter("@UploadedDate",DateTime.Now),
                 new SqlParameter("@DocumentType",filename.Split('_')[2]),
                 //new SqlParameter("@DocumentTitle",Title),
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
                Status = res;
            }
            flag = true;
        }
        else
        {
            context.Response.Write(flag);
        }
    }
 
    public bool IsReusable {
        get {
            return false;
        }
    }

}