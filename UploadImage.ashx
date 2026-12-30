<%@ WebHandler Language="C#" Class="UploadImage" %>

using System;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using System.IO;
using System.Data;
using System.Data.SqlClient;

public class UploadImage : IHttpHandler, System.Web.SessionState.IRequiresSessionState 
{
     bool flag = false;
    SqlConnection con = new SqlConnection();
    public void ProcessRequest(HttpContext context)
    {
        var uploadedImage = context.Request.Files["image"];


        String filename = uploadedImage.FileName;
        String ID = filename.Split('-')[1].Replace(" ", "");
        String Reason = "";
        String DocName = "";
       
            Reason = filename.Split('-')[3];
            DocName = filename.Split('-')[4];
        

        String serverPath = "";
        String FileName = filename.Split('-')[0];
        // path to store images
        // Create the directory if needed...
       
            if (!System.IO.Directory.Exists(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TransferOrder/" + ID)))
            {
                System.IO.Directory.CreateDirectory(System.Web.HttpContext.Current.Server.MapPath(@"~/ApplyNew/TransferOrder/" + ID));
            }
            serverPath = HttpContext.Current.Server.MapPath("~/ApplyNew/TransferOrder/" + ID + "/");

            //File.WriteAllBytes(serverPath + FileName, "");

            using (var fileStream = File.Create(@serverPath + FileName))
            {
                uploadedImage.InputStream.Seek(0, SeekOrigin.Begin);
                uploadedImage.InputStream.CopyTo(fileStream);

            }
        
        //using (var image = System.Drawing.Image.FromStream(uploadedImage.InputStream))
        //{

        //    image.Save(@serverPath + FileName);
        //}
        string FullPath = string.Empty;

       
            FullPath = "/ApplyNew/TransferOrder/" + ID + "/" + FileName;
        
        

       SqlParameter[] Params =
            { 
                new SqlParameter("@ApplicationFormID",Convert.ToInt32(ID)),
                new SqlParameter("@DocumentName",FileName),
                new SqlParameter("@FilePath",FullPath),
                new SqlParameter("@UploadedDate",DateTime.Now),
                new SqlParameter("@DocumentType",filename.Split('-')[2].ToString ()),
                new SqlParameter("@DocumentTitle",DocName),
                new SqlParameter("@Reason",Reason),
                new SqlParameter("@DocName",DocName)
                
            };

       string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            con = new SqlConnection(Databasename);
            //if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "1")
            //{
            //    string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnew"].ToString();
            //    con = new SqlConnection(Databasename);

            //}
            //else if (HttpContext.Current.Session["OfficeTypeCode"].ToString() == "2" && HttpContext.Current.Session["AreaType"].ToString() == "2")
            //{
            //    string Databasename = System.Configuration.ConfigurationManager.ConnectionStrings["cnnewdh"].ToString();
            //    con = new SqlConnection(Databasename);


            //}
            
            

            Int32 res = Convert.ToInt32(Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteScalar(con, CommandType.StoredProcedure, "sp_UHBVN_UploadDocumentTEstSelfNew", Params));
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
        
    

    public bool IsReusable
    {
        get { return false; }
    }
}