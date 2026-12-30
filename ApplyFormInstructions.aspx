<%@ Page Language="C#" AutoEventWireup="true" CodeFile="ApplyFormInstructions.aspx.cs"
    Inherits="ApplyFormInstructions" %>

<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">
<html xmlns="http://www.w3.org/1999/xhtml">
<head id="Head1" runat="server">
    <meta charset="utf-8" />
    <title>APPLICATION & AGREEMENT FORM IN RESPECT OF H.T. INDUSTRIAL</title>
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
    <link rel="stylesheet" href="http://fonts.googleapis.com/css?family=Open+Sans:400,300" />
    <!--ace styles-->
    <link rel="stylesheet" href="themes/css/w8.min.css" />
    <link rel="stylesheet" href="themes/css/w8-responsive.min.css" />
    <link rel="stylesheet" href="themes/css/w8-skins.min.css" />

    <script src="Scripts/jquery-1.10.1.min.js" type="text/javascript"></script>
    <script src="Scripts/jquery-1.4.3.min.js" type="text/javascript"></script>

    <style type="text/css">
        .btnlogin {
            width: 150px;
            cursor: pointer;
            background: rgb(61, 157, 179);
            padding: 8px 5px;
            font-family: 'BebasNeueRegular', 'Arial Narrow',Arial,sans-serif;
            color: #fff;
            font-size: 24px;
            border: 1px solid rgb(28, 108, 122);
            margin-bottom: 10px;
            text-shadow: 0 1px 1px rgba(0, 0, 0, 0.5);
            -webkit-border-radius: 3px;
            -moz-border-radius: 3px;
            border-radius: 3px;
            -webkit-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -moz-box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            box-shadow: 0px 1px 6px 4px rgba(0, 0, 0, 0.07) inset, 0px 0px 0px 3px rgb(254, 254, 254), 0px 5px 3px 3px rgb(210, 210, 210);
            -webkit-transition: all 0.2s linear;
            -moz-transition: all 0.2s linear;
            -o-transition: all 0.2s linear;
            transition: all 0.2s linear;
        }

        .abt_text {
            position: relative;
            top: 0px;
            width: 45%;
            height: 55%;
            padding: 0px 0% 60px 0%;
            margin: 0 0 35px 0;
            background: #dff0d8;
            -webkit-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -moz-box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            box-shadow: 0pt 2px 5px rgba(105, 108, 109, 0.7), 0px 0px 8px 5px rgba(208, 223, 226, 0.4) inset;
            -webkit-box-shadow: 5px;
            -moz-border-radius: 5px;
            border-radius: 5px;
        }

        .Apply {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }

            .Apply:focus, .Apply:hover {
                color: #005580 !important;
            }
    </style>
    <style type="text/css">
        /*For Popup Message box Start*/

        .web_dialog_overlay {
            position: fixed;
            top: 0;
            right: 0;
            bottom: 0;
            left: 0;
            height: 100%;
            width: 100%;
            margin: 0;
            padding: 0;
            background: #000000;
            opacity: .15;
            filter: alpha(opacity=15);
            -moz-opacity: .15;
            z-index: 101;
            display: none;
            position: absolute;
        }

        .web_dialog {
            display: none;
            position: fixed;
            width: 380px;
            height: 150px;
            top: 50%;
            left: 50%;
            margin-left: -190px;
            margin-top: -100px;
            background-color: #ffffff;
            border: 2px solid #336699;
            padding: 0px;
            z-index: 102;
            font-family: Verdana;
            font-size: 10pt;
            position: fixed;
        }

        .web_dialog_title {
            border-bottom: solid 2px #336699;
            background-color: #336699;
            padding: 4px;
            color: White;
            font-weight: bold;
        }

            .web_dialog_title a {
                color: White;
                text-decoration: none;
            }

        .align_right {
            text-align: right;
        }
        /*Pop Up End*/
        .LabelClass {
            font-family: Bookman Old Style;
            color: #000000;
            font-size: 16px;
            font-weight: normal;
        }
    </style>
    <style type="text/css">
        span {
            color: #FDBA14;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.8);
        }

        body {
            background: #fff;
        }

        th {
            font-size: 13px;
        }

        table {
            border: 1px solid #DDDDDD;
        }

        .Apply {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 16px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
        }

        .uploadbutton {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 12px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
            width: 166px !important;
            height: 32px;
        }

        .btnsmall {
            background-color: #4AB3C6 !important;
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-color: #1798C4 #1798C4 #1487AD !important;
            color: #333333;
            text-shadow: 0 1px 1px rgba(255, 255, 255, 0.33);
            border-radius: 6px 6px 6px 6px !important;
            font-size: 12px !important;
            line-height: normal !important;
            padding: 9px 14px !important;
            width: 80px !important;
            height: 32px;
        }

        select, input, textarea {
            margin: 0 !important;
        }

        .container {
            width: 1170px;
        }
    </style>
</head>
<body>
    <div id="dvSaveloading" style="display: none; height: 100%; position: fixed; width: 100%; z-index: 1000;">
        <div style="margin: 175px 0 0 618px;">
            <%--<img id="img1" src="bootstrap/img/processing.gif" />--%>
            <img id="img1" src="../bootstrap/img/loading.gif" />
            <strong>saving....</strong>
        </div>
    </div>
    <form id="form2" runat="server">
        <div class="navbar navbar-inverse">
            <div class="navbar-inner">
                <div class="container-fluid">
                    <small class="brand">
                        <img src="bootstrap/img/uhbvn_small.png" />&nbsp;&nbsp;Uttar Haryana Bijli Vitran
                    Nigam </small>
                    <!--/.brand-->
                    <ul class="nav ace-nav pull-right">
                        <small class="brand">
                            <img src="bootstrap/img/dhbvn_small.png" />&nbsp;&nbsp;Dakshin Haryana Bijli Vitran
                        Nigam </small>
                    </ul>
                    <!--/.w8-nav-->
                </div>
                <!--/.container-fluid-->
            </div>
            <!--/.navbar-inner-->
        </div>
        <div class="space-12">
        </div>
        <div class="container" style="background: #438eb9 none repeat scroll 0 0; border-radius: 7px 7px; margin: 20px auto;">
            <div id="container_demo">
                <div id="wrapper" style="min-height: 50px !important;">
                    <div id="dvTitle">
                        <%--<div id="dvLogo" style="float: left; box-shadow: 0 0 4px -2px #555555;">
                        <img alt="" src="bootstrap/img/uhbvn.PNG" style="width: 120px;" />
                    </div>--%>
                        <div id="dvDescription" style="padding: 12px 0 0 29px; vertical-align: top; font-size: 14px; line-height: 28px;">

                            <h2 style="text-align: center; color: #fff; margin-bottom: 5px; font-weight: bold;">Procedure For Applying Online Connection</h2>
                            <strong style="font-size: 16px; color: #fff;">HARYANA BIJLI VITRAN NIGAM LTD APPLICATION & AGREEMENT FORM IN RESPECT OF CONSUMERS WITH
                            </strong>

                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div style="background: #fff;" class="container">
            <div id="dvApply" style="margin-left: 20px; margin-right: 20px; margin-bottom: 20px; font-size: 14px; font-family: Arial,Verdana,Sans-Serif; font-style: normal; text-align: justify;">

                <!-- Instructions for Applicants -->
                <div id="dvDocuments" style="display: block; background-color: #eee; padding: 10px;">
                    <ul style="list-style:square;">
                        <li>Users should fill in the details in the On-Line Application form at the appropriate
                        places very carefully.</li>
                        <%-- <li>Users have to enter their details and upload the photograph in the online application
                            form. Users are required to upload their photograph as per the specifications given
                            in the Guidelines for Scanning and Upload of Photograph.</li>--%>
                        <li>Form detail should be spelt correctly in the application as it appears in the form.
                        Any change/alteration found may disqualify the application.</li>
                        <li>Users should cross-check the data before submitting.</li>
                        <li>When the data is saved, E-form number will be generated by the system and displayed
                        on the screen.</li>
                        <li>Track your connection application using E-form number</li>
                        <li>Before pressing the “APPLY” button, users are advised to verify every field filled
                        in the application. No change/edit will be allowed after submission.</li>
                        <li>Once the application is completely filled, applicant should submit the data by pressing
                        the apply button.</li>
                        <li>Applicants are required to take a printout of the application form.</li>
                        <li>Applicants should note down the E-form number</li>
                        <li>Note Point 2:- "The above procedure is the only valid for applying new connection
                        for the mentioned categories."
                        <ul>
                            <li>Industrial Any Load </li>
                            <li>Other Category Above 20 KW</li>
                        </ul>
                        </li>
                    </ul>
                    <h4 style="text-align: center;" class="smaller lighter green">
                        <i class="icon-list alert-success"></i><span style="color: Green">List of documents
                        to be attached </span>
                    </h4>
                    <p>
                        (i)	Proof of Ownership / Legal occupation of the premises. This may be any one of the following :
                    <ul>
                        <li>(a)	Copy of sale deed/allotment letter or lease deed or rent deed in the name of the applicant
                        </li>
                        <li>(b)	Property tax receipt or tax demand notice as proof of ownership and rent deed or any other legal proof of being a tenant and paying rent as proof of occupancy. 
                        </li>
                        <li>(c)	For agriculture supply connection- a copy of Khasra Girdawari/Jamabandi in the name of applicant. 
                        </li>
                    </ul>
                    </p>
                    <p>
                        (ii)	Proof of identity:-
                      <ul>
                          <li>(a)	Where the applicant is an individual (any one of the documents given below).
                              <ul>
                                  <li>-	Electoral identity card.</li>
                                  <li>-	Passport </li>
                                  <li>-	Driving license </li>
                                  <li>-	Ration card</li>
                                  <li>-	Photo identity card issued by a Govt. Agency</li>
                                  <li>-	Pan card </li>
                                  <li>-	Aadhar card
                                  </li>
                              </ul>
                          </li>
                          <li>(b)	Where the applicant is a Company, Trust, Educational Institution, Govt. Deptt., the application form shall be signed by an authorized person along with a relevant resolution/authority letter of the company/institution concerned. In case of a registered company all the Directors shall be jointly and severely liable. 
                          </li>
                      </ul>
                    </p>

                </div>
            </div>
            <p>
                <b>Note :</b><br />
                <ul>
                    <li>There is also a provision to reprint the submitted application. </li>
                    <%-- <li>An online application which is incomplete in any respect such as without photograph
                    uploaded will not be considered as valid. Please note that the above procedure is
                    the only valid procedure for applying. No other mode of application or incomplete
                    steps would be accepted and such applications would be rejected. </li>--%>
                    <li>Any information submitted by an applicant in his/her application shall be binding
                    on the candidate personally and he/she shall be liable for prosecution/civil consequences
                    in case the information/details furnished by him/her are found to be false at a
                    later stage. </li>
                </ul>
            </p>
            <%--<p style="color: Red;">
                Site Under Maintenance : The application is down for HTConnection maintenance.We're
                currently updating HTConnection approval process. All SDO, XEN, SE are requested
                , please do not process any HT Connection. We will come back very shortly. Sorry
                for the inconvenience!
            </p>--%>
        </div>
        <div style="margin-top: 4px;">
            <center>
                <input type="button" id="btnApply" tabindex="26" value="Apply For Connection" class="Apply" />
                <a href="Login.aspx" style="text-decoration: none; cursor: pointer;" class="Apply">Back
                to Login</a>
            </center>
        </div>
    </form>
    <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
    <script type="text/javascript">
        $('#btnApply').click(function () {
            window.location.hash = "no-back-button";
            window.location.hash = "Again-No-back-button"; //again because google chrome don't insert first hash into history
            window.onhashchange = function () { window.location.hash = "no-back-button"; }

            var location = 'OnlineApplyNewCon.aspx';  //ApplyForNewConnection.aspx
            window.location = location;
        });
    </script>
</body>
</html>
