<%@ WebHandler Language="C#" Class="ReSubmitDocument" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class ReSubmitDocument : IHttpHandler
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

        if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/Apply/Document/" + ID)))
        {
            System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/Apply/Document/" + ID));
        }
        serverPath = HttpContext.Current.Server.MapPath(@"~/Apply/Document/" + ID + "/");

        // Get the file extensions form the file name   
        String fileExtension = System.IO.Path.GetExtension(filename.Split('_')[0]).ToLower();
        String FileName = System.IO.Path.GetFileNameWithoutExtension(filename.Split('_')[0]) + fileExtension;
        if (allowedExtensions.Contains(fileExtension))
        {
            //File.WriteAllBytes(serverPath + uniqueName, Convert.FromBase64String(image));
            //uniqueName = ID + '_' + uniqueName + fileExtension;
            File.WriteAllBytes(serverPath + FileName, Convert.FromBase64String(image));
            string FullPath = "/Apply/Document/" + ID + "/" + FileName;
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
            
            

            Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "sp_UHBVN_ReSubmitRejectedDocument ", Params));
            if (res > 0)
            {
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

    public bool IsReusable
    {
        get
        {
            return false;
        }
    }

}