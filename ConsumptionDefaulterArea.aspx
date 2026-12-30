<%@ Page Title="" Language="C#" MasterPageFile="~/ReportMaster.master" AutoEventWireup="true"
    CodeFile="ConsumptionDefaulterArea.aspx.cs" Inherits="ConsumptionDefaulterArea" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="Server">
    <link href="css/jqx.base.css" rel="stylesheet" type="text/css" />
    <style type="text/css">
        .UPloadButton
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#56C5EB, #4AB3C6) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            color: #FFFFFF;
            display: inline-block;
            font-family: Times New Roman,Sans-Serif,Verdana;
            font-size: 16px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
            width: 140px;
        }
        
        .UPloadButtonActive
        {
            /*background: linear-gradient(to bottom, #599BB3 5%, #408C99 100%) repeat scroll 0 0 #599BB3;*/
            background-image: linear-gradient(#87B87F, #87B87F) !important;
            background-repeat: repeat-x;
            border-radius: 5px 5px 5px 5px;
            color: #FFFFFF;
            display: inline-block;
            font-family: Times New Roman,Sans-Serif,Verdana;
            font-size: 15px;
            font-weight: bold;
            padding: 10px 15px;
            text-decoration: none;
            text-shadow: 0 1px 0 #3D768A;
            width: 140px;
            background-color: #87B87F;
        }
    </style>
    <div>
        <div style="text-align: left; padding-left: 14px; margin-bottom: 20px;" class="alert-block alert-Msg">
            <span id="lblTile">Consumption Area</span>
        </div>
        <div style="float: left;">
            <asp:LinkButton ID="lnkHome" runat="server" Visible="false" Style="font-size: 25px;"
                Text="Home" OnClick="lnkHome_Click"></asp:LinkButton>
            <span id="space" runat="server" visible="false">-></span>
            <asp:LinkButton ID="lnkCircle" runat="server" Visible="false" OnClick="lnkCircle_Click"></asp:LinkButton>
        </div>
    </div>
    <div style="clear: both;">
    </div>
    <hr />
    <div style="float: left; padding-bottom: 0.5%;">
        <a href="ExceptionArea.aspx" class="UPloadButton" id="ExceptionArea" style="margin-left: 5px;
            color: #fff;">Exception Area</a> <a id="ConsumptionDefaulterArea" href="ConsumptionDefaulterArea.aspx"
                class="UPloadButton" style="margin-left: 5px; color: #fff;">Consumption Area</a>
        <a id="PerformanceArea" href="PerformanceAreaPage.aspx" class="UPloadButton" style="margin-left: 5px;
            color: #fff;">Performance Area</a> <a href="PaymentArea.aspx" id="PaymentArea" class="UPloadButton"
                style="margin-left: 5px; color: #fff;">Payment Area</a> <a href="HTConnectionGraph.aspx"
                    id="HTConnecitonGraph" class="UPloadButton" style="margin-left: 5px; width: 160px;
                    color: #fff;">HTConnection Graph</a> <a href="DefaulterArea.aspx" class="UPloadButton"
                        id="DefaulterArea" style="margin-left: 5px; color: #fff;">Defaulter Area</a>
    </div>
    <div style="clear: both;">
    </div>
    <div>
        <div id="divConsumptionScroll" style="float: left; width: 100%">
            <%=ConsumptionDefaulterSummary %>
        </div>
        <div style="clear: both; padding-bottom: 0.5%;">
        </div>
        <div>
            <div style="float: left; width: 18%;">
                Category:
                <asp:DropDownList ID="ddlCategory" Width="120px" AutoPostBack="True" OnSelectedIndexChanged="ddlCategory_SelectedIndexChanged"
                    runat="server">
                </asp:DropDownList>
            </div>
            <div style="float: left; margin-left: 10px;">
                <span style="font-size: 16px; color: Green; font-weight: bold;">* C Represent Number
                    of Consumers</span>
            </div>
        </div>
        <div style="clear: both;">
        </div>
        <div style="width: 100%; overflow: auto;">
            <div id='jqxChart' style="width: 100%; float: left; height: 600px">
            </div>
        </div>
        <div id='eventText' style="width: 600px; height: 30px" />
        <input type="hidden" id="hdnCirclevalue" runat="server" value="0" />
        <input type="hidden" id="hdnSubdivision" runat="server" value="0" />
        <asp:DropDownList ID="ddlCircle" runat="server" Style="display: none;">
        </asp:DropDownList>
        <asp:DropDownList ID="ddlSubdivision" runat="server" Style="display: none;">
        </asp:DropDownList>
    </div>
    <script src="Scripts/jquery-1.10.2.min.js" type="text/javascript"></script>
    <script src="Scripts/jqx-all.js" type="text/javascript"></script>
    <script defer="defer" src="themes/js/jquery.slimscroll.min.js"></script>
    <script defer="defer" src="bootstrap/js/jquery-ui.js" type="text/javascript"></script>
    <script type="text/javascript">
        $(document).ready(function () {

               $("#ConsumptionDefaulterArea").removeClass("UPloadButton");
        $("#ConsumptionDefaulterArea").addClass("UPloadButtonActive");
         $('#dvDefaulterDetail').slimScroll({
                height: '155px'
            });

                      var sampleData= <%=strDefaulter %>;        
            var settings = {
                title: <%= CounsumptionAreaWithCategory %>,
                description: "(This Graph Represent Units Consumption in a Particular Area)",
                enableAnimations: true,
                showLegend: true,
                padding: { left: 5, top: 5, right: 5, bottom: 5 },
                titlePadding: { left: 90, top: 0, right: 0, bottom: 10 },
                source: sampleData,
                categoryAxis:
                    {
                        dataField: 'City',
                        valuesOnTicks: false,
                        textRotationAngle:45
                    },
                colorScheme: 'scheme02',
                showToolTips: true,
                seriesGroups:
                    [
                        {
                         type: 'column',
                            columnsGapPercent: 50,
                            seriesGapPercent: 0,
                           // type: 'bubble',
                            valueAxis:
                            {
                                displayValueAxis: true,
                             unitInterval: <%= unitinterval %>,
                                minValue: 0,
                                maxValue: <%=MaxValue %>,
                                description: <%= BillUnit %>
                            },

                            click: myEventHandler,
                            series: [
                                    { dataField: 'BillUnit', radiusDataField: 'Percenty', minRadius: 10, maxRadius: 50, displayText: 'Consumption Area' }

                                ]
                        }
                    ]
            };     
            function myEventHandler(e) {
                var eventData = '<div><b>Last Event: </b>' + e.event + '<b>, DataField: </b>' + e.serie.dataField + '<b>, Text: </b>' + e.serie.dataField + '<b>, Value: </b>' + e.elementValue + "</div>";
                 if(<%= CircleName %>!="SubDivision")
                {
                __doPostBack('Click', '' + e.elementIndex + '');
                }
            };

            $('#jqxChart').jqxChart(settings);

        });       

        // Toggle SideBar Menu
            function ToggleSlow(data) {
                //$(data).next().toggle('fast');
            }
    </script>
</asp:Content>
