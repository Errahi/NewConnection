using System;
using System.Data;
using System.Data.SqlClient;
using System.Text;
using System.Web.UI;
using System.Xml.Linq;
using iTextSharp.text;
using iTextSharp.text.pdf;
using iTextSharp.text.html;
using System.IO;
using System.Text.RegularExpressions;
using iTextSharp.text.html.simpleparser;
using System.Activities.Expressions;
using System.Web.UI.WebControls;
using System.Web;
using System.Collections.Generic;
using System.Linq;
using DatabaseLayer.Conn;
using Microsoft.ApplicationBlocks.Data;



public partial class downloadApplication : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {


        if (Request.QueryString["RegNum"] != null)
        {
            generatePDF(Request.QueryString["RegNum"].ToString());
        }


        //generatePDF("2231827");
    }

    private void generatePDF(string RegistrationNumber)
    {
        try
        {
            // Fetch data from the database
            DataSet ds = FetchDataFromDatabase(RegistrationNumber);

            if (ds.Tables[0].Rows.Count > 0)
            {
                // Create a new PDF document
                Document pdfDoc = new Document(PageSize.A4, 10F, 10f, 10f, 10f);
                using (System.IO.MemoryStream memoryStream = new System.IO.MemoryStream())
                {
                    PdfWriter writer = PdfWriter.GetInstance(pdfDoc, memoryStream);
                    pdfDoc.Open();

                    // Font styles
                    BaseFont bf = BaseFont.CreateFont(BaseFont.HELVETICA, BaseFont.CP1252, BaseFont.NOT_EMBEDDED);
                    Font headerFont = new Font(bf, 9, Font.BOLD);
                    Font normalFont = new Font(bf, 9, Font.NORMAL);

                    // Title Table with Images
                    PdfPTable titleTable = new PdfPTable(3); // Table with 3 columns: Image | Title | Image
                    titleTable.WidthPercentage = 100;
                    titleTable.SetWidths(new float[] { 1, 6, 1 }); // Adjust column widths for proper alignment

					System.Net.ServicePointManager.ServerCertificateValidationCallback = delegate { return true; };

					//string logoPath = Server.MapPath("~/images/logodhvbn.png");
					//iTextSharp.text.Image logoImage = iTextSharp.text.Image.GetInstance(logoPath);
					//logoImage.ScaleToFit(100f, 100f);
					//PdfPCell logoCell = new PdfPCell(logoImage);
					//titleTable.AddCell(logoCell);

				AddImageToCell(titleTable, "https://econnection.dhbvn.org.in/images/logodhvbn.png", normalFont, Element.ALIGN_LEFT);
					AddTitleToCell(titleTable, "DAKSHIN HARYANA BIJLI VITRAN NIGAM LIMITED APPLICATION FORM FOR ELECTRICITY CONNECTION", normalFont);
					string imagePath = ds.Tables[0].Rows[0]["ApplicantPic"].ToString();

					//iTextSharp.text.Image applicantImage = iTextSharp.text.Image.GetInstance(imagePath);
					//applicantImage.ScaleToFit(100f, 100f); // Optional: Resize
					//applicantImage.Alignment = Element.ALIGN_RIGHT;
					//PdfPCell imageCell = new PdfPCell(applicantImage);
					//imageCell.Border = Rectangle.NO_BORDER;
					//titleTable.AddCell(imageCell);

					
					AddImageToCell(titleTable, ds.Tables[0].Rows[0]["ApplicantPic"].ToString(), normalFont, Element.ALIGN_RIGHT);
                   

                    pdfDoc.Add(titleTable);
                    //pdfDoc.Add(new Paragraph("\n"));

                    // Office Details Table
                    PdfPTable officeDetailsTable = CreateOfficeDetailsTable(ds, headerFont, normalFont);
                    pdfDoc.Add(officeDetailsTable);
                   // pdfDoc.Add(new Paragraph("\n")); 
                   // Office Details Table1
                    PdfPTable officeDetailsTable1 = CreateOfficeDetailsTable1(ds, headerFont, normalFont);
                    pdfDoc.Add(officeDetailsTable1);
                   // pdfDoc.Add(new Paragraph("\n"));

                    // Application Details Table
                    PdfPTable applicationDetailsTable = CreateApplicationDetailsTable(ds, headerFont, normalFont);
                    pdfDoc.Add(applicationDetailsTable);
                   // pdfDoc.Add(new Paragraph("\n"));

                    // Applicant Particulars Table
                    PdfPTable applicantParticularsTable = CreateApplicantParticularsTable(ds, headerFont, normalFont);
                    pdfDoc.Add(applicantParticularsTable);
                   // pdfDoc.Add(new Paragraph("\n"));  
                   // Applicant Particulars Table1
                    PdfPTable applicantParticularsTable1 = CreateApplicantParticularsTable1(ds, headerFont, normalFont);
                    pdfDoc.Add(applicantParticularsTable1);
                   // pdfDoc.Add(new Paragraph("\n"));

                    // Premise Details Table
                    PdfPTable premiseDetailsTable = CreatePremiseDetailsTable(ds, headerFont, normalFont);
                    pdfDoc.Add(premiseDetailsTable);
                    //pdfDoc.Add(new Paragraph("\n"));

                    // Load Details Table
                    PdfPTable loadDetailsTable = CreateLoadDetailsTable(ds, headerFont, normalFont);
                    pdfDoc.Add(loadDetailsTable);
                    //pdfDoc.Add(new Paragraph("\n"));      
                    // Other Address Details Table
                    PdfPTable OtherAddressTable = CreateOtherAddressTable(ds, headerFont, normalFont);
                    pdfDoc.Add(OtherAddressTable);
                    //pdfDoc.Add(new Paragraph("\n"));
                    // Other Address Details Table
                    PdfPTable OtherAddressTable1 = CreateOtherAddressTable1(ds, headerFont, normalFont);
                    pdfDoc.Add(OtherAddressTable1);
                    //pdfDoc.Add(new Paragraph("\n"));
                    // Other Address Details Table
                    PdfPTable SupplyMeterTable = CreateSupplyMeterTable(ds, headerFont, normalFont);
                    pdfDoc.Add(SupplyMeterTable);
                    //pdfDoc.Add(new Paragraph("\n"));

                    // Final Sections Table
                    PdfPTable finalSectionsTable = CreateFinalSectionsTable(headerFont, normalFont);
                    pdfDoc.Add(finalSectionsTable);
                    pdfDoc.Add(new Paragraph("\n"));

                    // Date and Signature Table
                    PdfPTable DateSignatureDetailsTable = CreateDateSignatureDetailsTable(headerFont, normalFont);
                    pdfDoc.Add(DateSignatureDetailsTable);

                    // Close the document
                    pdfDoc.Close();

                    // Send the PDF file to the browser for download
                    byte[] bytes = memoryStream.ToArray();
                    System.Web.HttpContext.Current.Response.Clear();
                    System.Web.HttpContext.Current.Response.ContentType = "application/pdf";
                    System.Web.HttpContext.Current.Response.AddHeader("Content-Disposition", "attachment; filename=rptPrintApplicationFormSubdiv_DHBVN.pdf");
                    System.Web.HttpContext.Current.Response.Buffer = true;
                    System.Web.HttpContext.Current.Response.Cache.SetCacheability(System.Web.HttpCacheability.NoCache);
                    System.Web.HttpContext.Current.Response.BinaryWrite(bytes);
                    System.Web.HttpContext.Current.Response.End();
                    System.Web.HttpContext.Current.Response.Close();
                }
            }
        }
        catch (Exception ex)
        {
            // Log or display the error message
            Console.WriteLine(ex.Message);
            Response.Write("An error occurred: " + ex.Message);
        }
    }

	private DataSet FetchDataFromDatabase(string registrationNumber)
	{
		using (SqlConnection con = dbConnection.GetConnection())
		{
			using (SqlCommand cmd = new SqlCommand("PrintVerifiedNewConnectionDetailNew", con))
			{
				cmd.CommandType = CommandType.StoredProcedure;
				cmd.CommandTimeout = 180; // increase timeout as needed
				cmd.Parameters.AddWithValue("@ID", registrationNumber);

				using (SqlDataAdapter da = new SqlDataAdapter(cmd))
				{
					DataSet ds = new DataSet();
					da.Fill(ds);
					return ds;
				}
			}
		}
	}

	//private DataSet FetchDataFromDatabase(string registrationNumber)
	//{
	//    // Simulate fetching data from the database
	//    SqlConnection con = dbConnection.GetConnection();
	//    SqlParameter[] Params = { new SqlParameter("@ID", registrationNumber) };
	//    return Microsoft.ApplicationBlocks.Data.SqlHelper.ExecuteDataset(con, CommandType.StoredProcedure, "PrintVerifiedNewConnectionDetailNew", Params);
	//}

	private void AddImageToCell(PdfPTable table, string imageUrl, Font font, int alignment)
    {
        try
        {
            iTextSharp.text.Image image = iTextSharp.text.Image.GetInstance(imageUrl);
            image.ScaleToFit(50f, 50f); // Resize image
            PdfPCell cell = new PdfPCell(image);
            cell.Border = PdfPCell.NO_BORDER;
            cell.HorizontalAlignment = alignment;
            table.AddCell(cell);
        }
        catch (Exception ex)
        {
            Console.WriteLine("Error loading image: {ex.Message}");
            PdfPCell cell = new PdfPCell(new Phrase("Image Not Available", font));
            cell.Border = PdfPCell.NO_BORDER;
            cell.HorizontalAlignment = alignment;
            table.AddCell(cell);
        }
    }

    private void AddTitleToCell(PdfPTable table, string titleText, Font font)
    {
        Paragraph title = new Paragraph(titleText, font);
        title.Alignment = Element.ALIGN_CENTER;
        PdfPCell titleCell = new PdfPCell(title);
        titleCell.Border = PdfPCell.NO_BORDER;
        titleCell.HorizontalAlignment = Element.ALIGN_CENTER;
        table.AddCell(titleCell);
    }

    private PdfPTable CreateOfficeDetailsTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(3);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 1, 1, 1 });
        table.AddCell(CreateCell("Office Details [ To be filled by office or system generated based Area input ] :", headerFont, true, 3));
        table.AddCell(CreateCell("Operation Sub-Division", normalFont, false,0));
        table.AddCell(CreateCell("Application Number", normalFont, false, 0));
        table.AddCell(CreateCell("Date of Application", normalFont, false,0));
       
        return table;
    }

    private PdfPTable CreateOfficeDetailsTable1(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(3);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 1, 1, 1 });
       table.AddCell(CreateCell(ds.Tables[0].Rows[0]["SubDivisionName"].ToString() + " (" + ds.Tables[0].Rows[0]["SDName"].ToString() + ")", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ApplicationNumber"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["Date"].ToString(), normalFont, false, 1));
        return table;
    }

    private PdfPTable CreateApplicationDetailsTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(2);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 3, 3 });
        table.AddCell(CreateCell("(2) Application For", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["NewConnReConnection"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("(3) Category of Supply", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["CategoryConnection"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("(4) Type of Supply", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["TypeOfConnection"].ToString(), normalFont, false, 1));
        return table;
    }

    private PdfPTable CreateApplicantParticularsTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(2);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 3, 3 });
        
        table.AddCell(CreateCell("(5) Applicant Particulars", headerFont, false, 2));
        
        
        return table;
    }
    private PdfPTable CreateApplicantParticularsTable1(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(2);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 3, 3 });
        
       // table.AddCell(CreateCell("(5) Applicant Particulars", headerFont, false, Element.ALIGN_LEFT));
        table.AddCell(CreateCell("(a) Type of Applicant", normalFont, false, Element.ALIGN_LEFT));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ProfessionName"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("(b) Name of the Applicant [person/firm/Company/trust]", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["Name"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("(c) Name & Designation of Authorized Signatory in case of Companies", normalFont, false, 1));
        table.AddCell(CreateCell("NA", normalFont, false, 1));
        table.AddCell(CreateCell("(d) Name of Father/ Husband/Director/Partner/Trustee", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["FatherName"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("(e) Identity Proof of the Applicant", normalFont, false, Element.ALIGN_LEFT));

        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["IdentityText"].ToString(), normalFont, false, 1));
        return table;
    }

    private PdfPTable CreatePremiseDetailsTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(4);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 2, 2, 2, 2 });
    table.AddCell(CreateCell("Premise Details  where connection is required", headerFont, false, 4));
        table.AddCell(CreateCell("Plot /House/Flat No.", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["House"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Sector/Colony/Street", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["StreetName"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Village/Town/City", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["City"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Landmark/Neighbor", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["LandMark"].ToString(), normalFont, false, 1)); 
        table.AddCell(CreateCell("Pin", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["PinCode"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Mobile No", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["PhoneNumberPermanent"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Email", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["EmailID"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Aadhar No", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["IdentityCardNumber"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell("Correspondence Address", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["OldPermanentAddress"].ToString(), normalFont, false, 4));
        return table;
    }

    private PdfPTable CreateLoadDetailsTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(3);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 2, 2, 2 });
        table.AddCell(CreateCell("(6) Applied Load Details :", headerFont, false, 3));
        table.AddCell(CreateCell("Account Number", normalFont, false, 1));
        table.AddCell(CreateCell("Connected Load [kW]", normalFont, false, 1));
        table.AddCell(CreateCell("Contract Demand [kVa]", normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ExistingAccountNumber"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ConnectedLoad"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ConnectedLoadKWKVA"].ToString(), normalFont, false, 1));
        return table;
    }
    private PdfPTable CreateOtherAddressTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(6);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 2, 2, 2,2,2,2 });
        table.AddCell(CreateCell("(7) Details of Connection on the same premise/property/other connections in the name of Applicant", headerFont, false, 6));
        table.AddCell(CreateCell("Account Holder", normalFont, false, 1));
        table.AddCell(CreateCell("Account Number", normalFont, false, 1));
        table.AddCell(CreateCell("Address", normalFont, false, 1));
        table.AddCell(CreateCell("Category", normalFont, false, 1));
        table.AddCell(CreateCell("Connected Load [KW]", normalFont, false, 1));
        table.AddCell(CreateCell("Contract Demand [KVA]", normalFont, false, 1));
        return table;
    } 
    private PdfPTable CreateOtherAddressTable1(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(6);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 2, 2, 2,2,2,2 });
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["TenantName"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ExistingAccountNumber"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["TenantStreetName"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ExistingCategory"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ExistConnectedload"].ToString(), normalFont, false, 1));
        table.AddCell(CreateCell(ds.Tables[0].Rows[0]["ExitContractDemand"].ToString(), normalFont, false, 1));
        return table;
    }
    private PdfPTable CreateSupplyMeterTable(DataSet ds, Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(1);
        table.WidthPercentage = 100;
        table.AddCell(CreateCell("(8) Option of Consumer to Supply Meter & Metering Equipment:" + ds.Tables[0].Rows[0]["SupplyOfMeterEquipment"].ToString(), normalFont, false, 1));
        
        return table;
    }

    private PdfPTable CreateFinalSectionsTable(Font headerFont, Font normalFont)
    {
        PdfPTable table = new PdfPTable(1);
        table.WidthPercentage = 100;
        table.AddCell(CreateCell("(9) Declaration by Consumer : I/We hereby declare that", headerFont, false, 1));
        table.AddCell(CreateCell("(a) The information provided in this application is true to my knowledge.", normalFont, false, 1));
        table.AddCell(CreateCell("(b) I/We agree to abide by all the Rules & Regulations of the Nigam & HERC.", normalFont, false, 1));
        table.AddCell(CreateCell("(c) I/We will deposit electricity dues and old dues if any , as per the applicable electricity tariff and other charges failing which the supply of electricity will be liable to be disconnected.", normalFont, false, 1));
        table.AddCell(CreateCell("(d) I/We will own the responsibility of security and safety of the meter, cut-out and the installation.", normalFont, false, 1));
        table.AddCell(CreateCell("(e) I/We am/are the owner(s) / legal occupier of the premises in which supply of electricity is hereby requisitioned  for which true copies of documents are submitted.", normalFont, false, 1));
        return table;
    }

    private PdfPTable CreateDateSignatureDetailsTable(Font headerFont, Font normalFont)
    {
        DateTime date = DateTime.Now;
        string todayDate = date.ToString("dd/MM/2025");
        PdfPTable table = new PdfPTable(2);
        table.WidthPercentage = 100;
        table.SetWidths(new float[] { 2, 2 });
       
        table.AddCell(CreateCell("Dated:-" + " " + todayDate, normalFont, false, 1));
        table.AddCell(CreateCell("Signature of applicant", normalFont, false, 1));
       return table;
    }

    private PdfPCell CreateCell(string text, Font font, bool isHeader, int colspan)
    {
        PdfPCell cell = new PdfPCell(new Phrase(text, font));
        cell.Colspan = colspan;
        cell.Border = PdfPCell.BOX;// Adds border to the cell
        cell.BorderColor = Color.GRAY;
        cell.HorizontalAlignment = isHeader ? Element.ALIGN_CENTER : Element.ALIGN_LEFT;
        cell.Padding = 5f;
        return cell;
    }


   

}

