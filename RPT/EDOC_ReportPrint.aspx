<%@ Page Language="vb" AutoEventWireup="false" CodeBehind="EDOC_ReportPrint.aspx.vb" Inherits="vms.EDOC_ReportPrint" %>

<%@ Register Assembly="DevExpress.XtraReports.v24.1.Web.WebForms, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.XtraReports.Web" TagPrefix="dx" %>

<%@ Register Assembly="DevExpress.Web.v24.1, Version=24.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>

    <script type="text/html" id="custom-dx-GPNo">
        <div data-bind="dxContainerNoBox: { value: value, closeOnValueChange: true, type: 'string', disabled: disabled }, dxValidator: { validationRules: validationRules || [] }"></div>
    </script>
    <script type="text/javascript">
        function Viewer_CustomizeParameterEditors(s, e) {
            if (e.parameter.name == 'PrintGPNo') {
                e.info.editor = { header: 'custom-dx-GPNo' };
            }
        }
    </script>

</head>
<body>
    <form id="form1" runat="server">
        <div>
            <dx:ASPxLabel ID="lblErrMsg" runat="server" Text="" Theme="MetropolisBlue" ForeColor="Red" Visible="false"></dx:ASPxLabel>
            <dx:ASPxLabel ID="lblUserID" runat="server" Text="" Theme="MetropolisBlue" Visible="false"></dx:ASPxLabel>
        </div>

        <div>
            <dx:ASPxPanel ID="ASPxPanel1" runat="server" Width="300">
                <PanelCollection>
                    <dx:PanelContent>

                        <dx:ASPxFormLayout ID="ASPxFormLayout1" runat="server" EnableTheming="True" Theme="MetropolisBlue" ColCount="2" ColumnCount="2">
                            <Items>
                                <dx:LayoutGroup Caption="Report Info" ColSpan="1" GroupBoxDecoration="HeadingLine">
                                    <Items>

                                        <dx:LayoutItem Caption="Report Name" ColSpan="1">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtReportName" runat="server" Height="21px" Theme="Metropolis" Width="300" ReadOnly="true">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                        <dx:LayoutItem Caption="Report Nbr:" ColSpan="1">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtReportNbr" runat="server" Height="21px" Theme="Metropolis" Width="300" ReadOnly="true">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>

                                    </Items>
                                </dx:LayoutGroup>
                                <dx:LayoutGroup Caption="Parameter" ColCount="3" ColSpan="1" ColumnCount="3" GroupBoxDecoration="HeadingLine">
                                    <Items>
                                        <dx:LayoutItem Caption="Param1" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam1" runat="server" Height="21px" ReadOnly="True" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param2" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam2" runat="server" Height="21px" ReadOnly="True" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param3" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam3" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param4" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam4" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param5" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam5" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param6" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam6" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param7" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam7" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param8" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam8" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param9" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam9" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param10" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam10" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param11" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam11" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param12" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam12" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param13" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam13" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                        <dx:LayoutItem Caption="Param14" ColSpan="1" ShowCaption="False">
                                            <LayoutItemNestedControlCollection>
                                                <dx:LayoutItemNestedControlContainer runat="server">
                                                    <dx:ASPxTextBox ID="txtParam14" runat="server" Height="21px" ReadOnly="true" Theme="Metropolis" Width="100px" Visible="False">
                                                    </dx:ASPxTextBox>
                                                </dx:LayoutItemNestedControlContainer>
                                            </LayoutItemNestedControlCollection>
                                        </dx:LayoutItem>
                                    </Items>
                                </dx:LayoutGroup>
                            </Items>
                        </dx:ASPxFormLayout>

                    </dx:PanelContent>
                </PanelCollection>
            </dx:ASPxPanel>
        </div>

        <%--        <div>
            <dx:ASPxLoadingPanel ID="LoadingPanel" runat="server" ClientInstanceName="LoadingPanel" Modal="true">
            </dx:ASPxLoadingPanel>
            <dx:ASPxCallback ID="cb_Preprocess" runat="server" ClientInstanceName="cb_Preprocess" OnCallback="cb_Preprocess_Callback">
                <ClientSideEvents CallbackComplete="OnCallbackComplete" />
            </dx:ASPxCallback>
        </div>--%>

        <div>
            <dx:ASPxWebDocumentViewer ID="ASPxWebDocumentViewer1" runat="server">
                <ClientSideEvents CustomizeParameterEditors="Viewer_CustomizeParameterEditors" />
            </dx:ASPxWebDocumentViewer>
        </div>
    </form>
</body>
</html>
