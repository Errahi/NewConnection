<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Reportpendingbackup.aspx.cs" Inherits="Default3" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>DHBVN-Dakshin Haryana Bijli Vitran Nigam</title>
     <meta name="description" content="This is page-header (.page-header &gt; h1)" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link rel="stylesheet" type="text/css" href="css/demo.css" />
    <link rel="stylesheet" type="text/css" href="css/style.css" />
    <!--basic styles-->
    <link href="bootstrap/css/bootstrap.min.css" rel="stylesheet" />
    <link href="bootstrap/css/bootstrap-responsive.min.css" rel="stylesheet" />
    <link rel="stylesheet" href="themes/font-awesome/css/font-awesome.min.css" />
    <!--[if IE 7]>
          <link rel="stylesheet" href="themes/font-awesome/css/font-awesome-ie7.min.css" />
        <![endif]-->
    <!--page specific plugin styles-->
    <link rel="stylesheet" href="themes/css/prettify.css" />
    <!--fonts-->
    <link rel="stylesheet" href="https://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.minHT.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
   
    <style type="text/css">
        .auto-style1 {
            width: 102px;
        }
    </style>
   <script type="text/javascript">
        function validateForm()
         {
            var AppNo = document.getElementById('<%= txtOldApp.ClientID %>').value;
            if (AppNo.trim() == '') {
                alert('Please enter App no.');
                return false; // Stop postback
            }
            var subdiv = document.getElementById('<%= txtSubDiv.ClientID %>').value;
            if (subdiv.trim() == '') {
                alert('Please enter Sub-Division.');
                return false; // Stop postback
            }
         }

       

   </script>
    <style type="text/css">
        rect
        {
            width: 120px !important;
            height: 90px !important;
        }
        g
        {
            width: 120px !important;
            height: 90px !important;
        }
        .modal-overlay {
            display: none; /* Hidden by default */
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5); /* Semi-transparent background */
            justify-content: center;
            align-items: center;
            z-index: 9999;
        }

        /* Modal content styling */
        .modal-content {
            background-color: #F4F4F4;
            padding: 20px;
            border-radius: 5px;
            box-shadow: 0 4px 8px rgba(0, 0, 0, 0.3);
            width: 500px;
            text-align: center;
        }

        /* Button styling */
        button {
            padding: 10px 20px;
            font-size: 16px;
            cursor: pointer;
        }

    </style>
     <!--dhrampal-->
     <style>
        /* Style for the drop-down container */
        .dropdowns {
            display: flex;
            justify-content: space-around;
            margin-bottom: 20px;
        }

        /* Style for the table to resemble Excel */
        table {
            border-collapse: collapse;
            width: 100%;
        }

        th, td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: left;
        }

        th {
            background-color: #f2f2f2;
        }

        tr:nth-child(even) {
            background-color: #f9f9f9;
        }

        /* Style for the table container with scroll */
        .table-container {
            max-height: 300px;  /* Set the height for the scrollable container */
            overflow-y: auto;   /* Enable vertical scrolling */
        }

        /* Style for the "Go" button */
        .go-button {
            margin-top: 40px;
            padding: 8px 15px;
            background-color: #3D9DB3;
            color: white;
            border: none;
            cursor: pointer;
            font-size: 16px;
        }

        .go-button:hover {
            background-color: #45a049;
        }
    </style>
	<style>
        table {
          border-collapse: collapse;
          border-spacing: 0;
          width: 100%;
          border: 1px solid #ddd;
        }

        th {
          text-align: left;
          padding: 8px;
          font-weight:900;
        }

        td {
          text-align: left;
          padding: 8px;
        }

        tr:nth-child(even){background-color: #f2f2f2}
     </style>

     <!--end dhrampal-->
   
</head>
<body style="font-family: 'Ubuntu', sans-serif !important;">
    
    <!--Header-->
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container-fluid">
                <small class="brand">
                    <img src="images/logodhvbn.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                    Nigam </small>     
            </div>   
        </div> 
        </div>
    <!--Header END-->

    <form id="form1" runat="server">
        
           <asp:Panel ID="pnlModal" runat="server" CssClass="modal-overlay" Style="display:none;">
            <div class="modal-content">
                
                <h2>

                      <asp:Label ID="lblAlertInfo" ForeColor="Red" Font-Size="12" runat="server"  Font-Bold="true"></asp:Label>
                </h2>
                <asp:Button ID="btnCloseModal" runat="server" CssClass="btn btn-primary" Text="Close" OnClick="btnCloseModal_Click" />

                 <asp:Button ID="btnClosemeonly" runat="server" CssClass="btn btn-primary"  Text="Close" OnClick="btnClosemeonly_Click" />
            </div>
        </asp:Panel>
        <div class="space-2">
        </div>
        <div class="container">
            <div id="container_demo">
                <div id="wrapper" class="wrapper_login" style="width:100% !important">
                    <fieldset>
                        <!--Transfer-->
                        <legend style="text-align: center;"></legend>
                        <div style="float: left; padding: 3px 10px; margin-top: 10px;width:40%; height: 275px;" class="abt_text animate form login_1">
                           <h1 style="line-height: 18px !important;">
                            Transfer Application</h1>
                            <table width="95%" style="border: 0px solid #336699;">
                              <tr>
                                  <td style="width: 79px; padding-left: 40px;">
                                    <span class="right"><span>App no:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width:30%;">
                                    <input  type="text" id="txtOldApp" placeholder="Old App. No." runat="server" />
                                </td>
                                <td style="width:18%;">
                                    <span>Div Code :</span><span class="red">*</span>
                                </td>
                                  <td style="width:30%;">
                                    <input type="text" id="txtSubDiv" placeholder="eg. H13" runat="server" />
                                </td>

                                  </tr>
                                <tr>
                                <td colspan="2">
                                
                                    <div>
                                         
                                           <br /><br />
                                    <p class="login button" style="margin-bottom: 0px;">
                                        <asp:Button ID="btnSubmit" OnClientClick="return validateForm();" class="Apply" style="width: 100px !important;" runat="server" Text="Transfer" OnClick="btnSubmit_Click" />
                                        
                                      
                                    </p>
                                        </div>
                                         </td>
                                    </tr>

                            </table>
                             <!--End Transfer-->

                            <!--Rollback-->
                            </div>
                        <div style="float: right; padding: 3px 10px; margin-top: 10px;width:55%; height: 275px;" class="abt_text animate form login_1">
                           <h1 style="line-height: 18px !important;">
                            Application Rollback</h1>
                       
                        <table width="95%" style="border: 0px solid #336699;">
                            <tr>
                                
                                
                                <td style="padding-left: 20px;" class="auto-style1">
                                    <span class="right"><span>App no:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width:30%; padding-left: 0px;">
                                    <input  type="text" placeholder="App. No." />
                                </td>
                                <td style="width: 10px;">
                                    <span class="right"><span>Category:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width:30%; padding-left: 0px;">
                                    <input  type="text" placeholder="Category" />
                                </td>
                                </tr>
                          </table>
                            <table>
                            <tr>

                                <td class="auto-style1">
                                    <span class="right"><span>Step From:</span><span class="red">*</span> </span>
                                </td>
                                <td valign="bottom" style="width: 100px; padding-left: 0px;">
                                    <span class="left">
                                        <select id="#" style="height: 25px; width: 175px !important; font-size: 12px;"
                                            class="select_field" tabindex="3">
                                            <option value="-1">--- Select ---</option>
                                            <option value="0">2.Saral Mapping</option>
                                            <option value="1">3.New application for completeness</option>
                                            <option value="1">4.Observation Send to Consumer</option>
                                            <option value="1">5.observation resolve by Consumer</option>
                                            <option value="1">6.site verification</option>
                                            <option value="1">7.Sanction of load & estimate</option>
                                            <option value="1">8.Issue of demand notice</option>
                                            <option value="1">9.Compliance of demand notice & test report</option>
                                            <option value="1">10.Issue of Service Connection order</option>
                                            <option value="1">11.Release of connection</option>
                                            <option value="1">12.Application outside RTS timeline</option>
                                        </select>
                                    </span>
                                </td>



                                <td class="auto-style1">
                                    <span class="right"><span style=" padding-left: 20px;">Step To:</span><span class="red">*</span> </span>
                                </td>
                                <td valign="bottom" style="width: 100px; padding-left: 0px;">
                                    <span class="left">
                                        <select id="#" style="height: 25px; width: 175px !important; font-size: 12px;"
                                            class="select_field" tabindex="3">
                                            <option value="-1">--- Select ---</option>
                                            <option value="0">2.Saral Mapping</option>
                                            <option value="1">3.New application for completeness</option>
                                            <option value="1">4.Observation Send to Consumer</option>
                                            <option value="1">5.observation resolve by Consumer</option>
                                            <option value="1">6.site verification</option>
                                            <option value="1">7.Sanction of load & estimate</option>
                                            <option value="1">8.Issue of demand notice</option>
                                            <option value="1">9.Compliance of demand notice & test report</option>
                                            <option value="1">10.Issue of Service Connection order</option>
                                            <option value="1">11.Release of connection</option>
                                            <option value="1">12.Application outside RTS timeline</option>
                                        </select>
                                    </span>
                                </td>
                                 <tr>
                                <td colspan="4"></td>
                            </tr><br />
                            <tr>
                            <td colspan="4" style="display:none;"  id="#"><br />
                                     <span>Consumer name is : </span> <span style="margin-left:5px;"><asp:Label ID="#" ClientIDMode="Static"  style="color:black; font-size:16px; font-weight:bold;"></asp:Label></span>
                                </td>
                            </tr>
                                <tr>
                                <td colspan="2">
                                
                                    <div>
                                         
                                           <br />
                                    <p class="login button" style="margin-bottom: 0px;">
                                        <asp:Button ID="Button1" class="Apply" style="width: 110px !important;" runat="server" Text="Rollback"  />
                                        
                                      
                                    </p>
                                        </div>
                                         </td>
                                    </tr>


                                </tr>
                            </table>
                            </div>
                        <!--End Rollback-->

                        <!--Show Password-->
                           <div style="float: left; padding: 3px 10px; margin-top: 10px;width:40%; height: 275px;" class="abt_text animate form login_1">
                           <h1 style="line-height: 18px !important;">
                           Show Password</h1>
                            <table width="95%" style="border: 0px solid #336699;">
                                <tr>
                                <td style="width:14%; padding-left:80px;">
                                    Username :
                                </td>
                                <td style="width:20%;">
                                    <input id="txtusername" name="username"  runat="server" required="required" type="text" placeholder="username" />
                                </td>
                                
                            </tr>
                                <tr><td><br /></td></tr>
                                <tr>
                                <td style="width:20%;">

                                    <p class="login button" style="margin-bottom: 30px;">
                                        
                                        <asp:Button ID="btnShowPass" class="Apply" style="width: 180px !important;" runat="server" Text="Show Password" OnClick="btnShowPass_Click" />

                                    </p>
                                        
                                </td>
                            </tr>
                            <tr>
                                <td colspan="4"></td>
                            </tr>
                            <tr>
                            <td colspan="4" id="td_Message">
                              <asp:Label ID="lblPassword" runat="server" ClientIDMode="Static"  style="color:red; font-size:16px; font-weight:bold;"></asp:Label>
                                </td>
                            </tr>

                                </table>

                    </div>
                    <!--END Show Password-->
                         <div style="float: left; padding: 3px 10px; margin-top: 10px;width:40%; height: 275px;" class="abt_text animate form login_1">
                             <h1 style="line-height: 18px !important;">
                           Payment</h1>
                              <table>
                            <tr>

                                <td class="auto-style1">
                                    <span class="right"><span>Payment:</span><span class="red">*</span> </span>
                                </td>
                                <td valign="bottom" style="width: 100px; padding-left: 0px;">
                                    <span class="left">
                                        <select id="ddlPaymentType" style="height: 25px; width: 175px !important; font-size: 12px;"
                                            class="select_field" tabindex="3" runat="server">
                                            <option value="-1">--- Select ---</option>
                                            <option value="0">1.Customer Payment</option>
                                            <option value="1">2.Demand Notice</option>
                                            <option value="2">3.Additional Payment</option>
                                            
                                        </select>
                                    </span>
                                </td>
                                <td style="width: 10px;">
                                    <span class="right"><span>App No:</span><span class="red">*</span> </span>
                                </td>
                                <td style="width:40%; padding-left: 30px;">
                                    <input  type="text" id="txtAppNumber" runat="server" placeholder="App No" />
                                </td>
                                </tr>
                                  <tr>
                                <td colspan="2">
                                
                                    <div>
                                         
                                           <br />
                                    <p class="login button" style="margin-bottom: 0px;">
                                        <asp:Button ID="BtnUpdate" class="Apply" style="width: 110px !important;" runat="server" Text="Payment" OnClick="BtnUpdate_Click"  />
                                        
                                      
                                    </p>
                                        </div>
                                         </td>
                                    </tr>
                                  </table>
                         </div>
                    </fieldset>

                </div>
                <!--/dhrampal-->
                <div class="container">
        <h1>Acceptance of application</h1>

                            <!-- Three Drop-Down Menus -->
        <div class="dropdowns">
            <div Style = "padding-top:25px;">
                <label for="category">Category:<span class="red">*</span></label>
                <select id="category" runat="server">
                                            <option value="-1">--- Select ---</option>
                                            <option value="1">1.Payment Pending Applications</option>
                                            <option value="2">2.Saral Mapping</option>
                                            <option value="3">3.New application for completeness</option>
                                            <option value="4">4.Observation Send to Consumer</option>
                                            <option value="5">5.observation resolve by Consumer</option>
                                            <option value="6">6.Unresolved observation by consumer</option>
                                            <option value="7">7.site verification</option>
                                            <option value="8">8.Sanction of load & estimate</option>
                                            <option value="9">9.Issue of demand notice</option>
                                            <option value="10">10.Compliance of demand notice & test report</option>
                                            <option value="11">11.Issue of Service Connection order</option>
                                            <option value="12">12.Release of connection</option>
                                            
                </select>
            </div>
                                                 <div Style = "padding-top:25px">
                                                        <tr class="td_even">
                                                        <td>
                                                            <span class="right"><span>Circle :</span><span class="red">*</span></span>
                                                        </td>

                                                        </tr>
                                                         <span class="left">
                                                              <asp:DropDownList ID="ddlCircle" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlCircle_SelectedIndexChanged" >

                                                              </asp:DropDownList>
                                                            </span>
                                                            </div>

                                                    
                                                            <div Style = "padding-top:25px">
                                                                <tr class="td_even">
                                                                    <td>
                                                                <span class="right"><span>Sub-Div:</span><span class="red">*</span></span>
                                                                        </td>
                                                                    </tr>
                                                                 <span class="left">
                                                              <asp:DropDownList ID="ddlsubdiv" runat="server" >

                                                              </asp:DropDownList>
                                                            </span>
                                                            </div>
            <!-- Go Button next to Year dropdown -->
            <div>
                <asp:button class="go-button" id="goButton" OnClientClick="return validateForm();" runat="server" Text="Go" OnClick="goButton_Click"/>
            </div>
        </div>

<!-- List OF APPLICATION -->

                    <div style="overflow-x:auto;height:500px">

                        <asp:GridView DataKeyNames="id" ID="grdapp"   Height="100"  runat="server">

                            <%--<Columns>
                                <asp:BoundField DataField="ApplicationNumber"  HeaderText="Application No"/> 
                                  <asp:BoundField DataField="Name"  HeaderText="Name"/> 
                                AutoGenerateColumns="false"
                            </Columns>--%>
                        </asp:GridView>

                        </div>


                    <!-- end List OF APPLICATION -->


                </div>
                <!--/end dhrampal-->


                </div>
        </div>
    </form>


    <!--/footer-->
    <div class="navbar navbar-inverse">
        <div class="navbar-inner">
            <div class="container">
                <small class="brand" style="text-align:right; font-size:20px">DHBVN 1993 &copy </small>
                <!--/.brand-->
               
                <!--/.w8-nav-->
            </div>
            <!--/.container-fluid-->
        </div>
        <!--/.navbar-inner-->
        </div>

</body>
</html>
