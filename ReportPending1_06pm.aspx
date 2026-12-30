<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ReportPending.aspx.cs" Inherits="ReportPending" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        @import url(https://fonts.googleapis.com/css?family=Montserrat);

        /*basic reset*/
        * {
            margin: 0;
            padding: 0;
        }

        body {
            font-family: montserrat, arial, verdana;
        }

        .logo-section {
            background: #fff;
            padding: 10px 30px;
        }

        .topnav {
            overflow: hidden;
            background-color: #184977;
        }


            .topnav a {
                float: left;
                display: block;
                color: #f2f2f2;
                text-align: center;
                padding: 15px 40px;
                text-decoration: none;
                font-size: 17px;
            }

                .topnav a:hover {
                    background-color: #ddd;
                    color: black;
                }

                .topnav a.active {
                    background-color: #0c2338;
                    color: white;
                }

            .topnav .icon {
                display: none;
            }

        .dropdown {
            float: left;
            overflow: hidden;
        }

            .dropdown .dropbtn {
                font-size: 17px;
                border: none;
                outline: none;
                color: white;
                padding: 14px 16px;
                background-color: inherit;
                font-family: inherit;
                margin: 0;
            }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: #f9f9f9;
            min-width: 160px;
            box-shadow: 0px 8px 16px 0px rgba(0,0,0,0.2);
            z-index: 1;
        }

            .dropdown-content a {
                float: none;
                color: black;
                padding: 12px 16px;
                text-decoration: none;
                display: block;
                text-align: left;
            }

        .topnav a:hover, .dropdown:hover .dropbtn {
            background-color: #555;
            color: white;
        }

        .dropdown-content a:hover {
            background-color: #ddd;
            color: black;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .dropdown {
            position: inherit !important;
        }


        @media(max-width:767px) {
            .logo {
                width: -webkit-fill-available;
            }

            .topnav a:not(:first-child) {
                display: none;
            }

            .topnav a.icon {
                float: right;
                display: block;
            }

            .dropdown .dropbtn {
                display: none;
            }

            .topnav.responsive {
                position: relative;
            }

                .topnav.responsive .icon {
                    position: absolute;
                    right: 0;
                    top: 0;
                }

                .topnav.responsive a {
                    float: none;
                    display: block;
                    text-align: left;
                }

            .topnav a {
                padding: 15px 25px !important;
            }

            .logo-section {
                padding: 10px 10px !important;
            }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="col-md-12">
            <table style="width: 95%; border: 1px solid; margin: 0 auto; border-collapse: collapse; text-align: center;">
                <tbody>
                    <h2 style="text-align: center; background: azure; padding: 20px;">Circle wise abstract of Pending PHED applications</h2>
                    <tr>
                        <td style="border: 1px solid; height: 35px;" colspan="2">From:</td>
                        <td style="border: 1px solid;" colspan="2">
                           <%-- <input type="text" id="txtFromDate" runat="server" placeholder="dd-mm-yyyy" readonly="readonly"
                                class="datepicker startdate nav-search-input-1" />--%>
                            <asp:TextBox ID="txtFromDate" runat="server" CssClass="datepicker startdate nav-search-input-1"></asp:TextBox>
                        </td>
                        <td style="border: 1px solid;" colspan="2">To:</td>
                        <td style="border: 1px solid;" colspan="2">
                            <%--<input type="text" id="txtToDate" runat="server" placeholder="dd-mm-yyyy" readonly="readonly"
                                class="datepicker startdate nav-search-input-1" />--%>
                            <asp:TextBox ID="txtToDate" runat="server" CssClass="datepicker startdate nav-search-input-1"></asp:TextBox>

                        </td>
                    </tr>
                    <tr>
                        <td colspan="4" height="35px">
                            <asp:Button ID="showReport" runat="server" name="btnSearchSummary" Text="Show Report" OnClick="btnsubmit_Click" Style="padding: 6px 20px; background: #184977; color: #fff;"></asp:Button>
                            <asp:Button ID="Export" runat="server" name="btnExport" Text="Export" OnClick="btnexportexcel_Click" Style="padding: 6px 20px; background: #184977; color: #fff;"></asp:Button>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>

        <div class="col-md-12">
            <table style="width: 70%; border: 1px solid; margin: 0 auto; border-collapse: collapse; text-align: center;">
                <tbody>
                    <tr>
                        <td style="border: 1px solid; background: lightblue; font-size: 20px; font-weight: 700; height: 40px;" colspan="4">DAKSHIN HARYANA BIJLI VITRAN NIGAM LIMITED</td>
                    </tr>
                    <tr>
                        <td style="border: 1px solid; background: lightblue; font-size: 16px; font-weight: 600; height: 40px;" colspan="4">CIRCLE WISE ABSTRACT OF PHED APPLICATIONS</td>
                    </tr>
                    <tr style="background: lightblue;">
                        <td colspan="1" style="height: 40px;">From date</td>
                        <td>
                            <asp:Label ID="lblFromDate" runat="server"></asp:Label></td>
                        <td colspan="1" style="border-left: 1px solid;">To date</td>
                        <td>
                            <asp:Label ID="lblToDate" runat="server"></asp:Label></td>
                    </tr>
                </tbody>
            </table>
            <table style="width: 70%; border: 1px solid; margin: 0 auto; border-collapse: collapse; text-align:left;">
                <thead>
                    <tr>
                        <th style="border: 1px solid;">Sr. No.</th>
                        <th style="border: 1px solid;">Circle Name</th>
                        <th style="border: 1px solid;">No. of Pending applications as on
                            <asp:Label ID="pendinfromdate" runat="server"></asp:Label></th>
                        <th style="border: 1px solid;">No. of Applications received from
                            <asp:Label ID="lblAppFromDate1" runat="server"></asp:Label>
                            to
                            <asp:Label ID="lblAppToDate2" runat="server"></asp:Label></th>
                        <th style="border: 1px solid;">Total Received Applications</th>
                        <th style="border: 1px solid;">No. of applications released from
                            <asp:Label ID="lblApprelFromDate1" runat="server"></asp:Label>
                            to
                            <asp:Label ID="lblApprelToDate1" runat="server"></asp:Label></th>
                        <th style="border: 1px solid;">Pending Within 30 Days</th>
                        <th style="border: 1px solid;">Pending Outside 30 Days</th>
                        <th style="border: 1px solid;">Total Pending Applications</th>
                        <th style="border: 1px solid;">Pending  for Initial Payment</th>
                        <th style="border: 1px solid;">Rejected Application</th>
                        <th style="border: 1px solid;">Rejected Connection <br />Due to Non Payment</th>
                        <th style="border: 1px solid;">Rejected Connection <br />With Other Reason</th>

                    </tr>
                </thead>
                <tbody>
                    <asp:Literal ID="ltrrptPending" runat="server"></asp:Literal>
                </tbody>
                <tfoot>
                    <tr>
                        <td>Total</td>
                        <td></td>
                        <td>
                            <asp:LinkButton ID="lnkpending1" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton2" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton3" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton4" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton5" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton6" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton7" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton8" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton9" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton10" runat="server" Text=""></asp:LinkButton></td>
                        <td><asp:LinkButton ID="lnkButton11" runat="server" Text=""></asp:LinkButton></td>
                    </tr>
                </tfoot>
            </table>
        </div>
        <link href="bootstrap/css/jquery-ui.css" rel="stylesheet" type="text/css" />
        <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
        <script src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
        <script defer="defer" type="text/javascript" src="bootstrap/js/bootstrap.min.js"></script>
        <script src="Scripts/googlechartjsapi.js" type="text/javascript"></script>
        <script type="text/javascript" src="https://www.google.com/jsapi"></script>

        <script type="text/javascript">
            $(document).ready(function () {
                var date = new Date();
                var currentMonth = date.getMonth();
                var currentDate = date.getDate();
                var currentYear = date.getFullYear();
                $('.datepicker').datepicker({ dateFormat: 'dd-mm-yy', changeMonth: true, changeYear: true, maxDate: new Date(currentYear, currentMonth, currentDate) });
            });


            function validate_date(txtDate) {
                var currVal = txtDate;
                if (currVal == '')
                    return false;

                var rxDatePattern = /^(\d{1,2})(\/|-)(\d{1,2})(\/|-)(\d{4})$/; //Declare Regex
                var dtArray = currVal.match(rxDatePattern); // is format OK?

                if (dtArray == null)
                    return false;

                //Checks for mm/dd/yyyy format.
                dtMonth = dtArray[3];
                dtDay = dtArray[1];
                dtYear = dtArray[5];

                if (dtMonth < 1 || dtMonth > 12)
                    return false;
                else if ((dtDay < 1 || dtDay > 31 || dtArray[1].length != 2))
                    return false;
                else if ((dtMonth == 4 || dtMonth == 6 || dtMonth == 9 || dtMonth == 11) && dtDay == 31)
                    return false;
                else if (dtMonth == 2) {
                    var isleap = (dtYear % 4 == 0 && (dtYear % 100 != 0 || dtYear % 400 == 0));
                    if (dtDay > 29 || (dtDay == 29 && !isleap))
                        return false;
                }
                return true;
            }

            function CheckValidation() {
                var status = false;

                if ($("#txtFromDate").val().trim() == '') {
                    alert('Please select start date.');
                    $('#txtFromDate').focus();
                }

                else if ($("#txtToDate").val().trim() == '') {
                    alert('Please select end date.');
                    $('#txtToDate').focus();
                }

                else if ($("#txtFromDate").val().trim() != '' && $("#txtToDate").val().trim() != '') {
                    status = true;
                }

                return status;
            }
        </script>
    </form>

</body>
</html>
