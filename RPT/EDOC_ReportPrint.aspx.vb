Imports System.Data.SqlClient
Imports DevExpress.Web
Imports Microsoft.VisualBasic

Public Class EDOC_ReportPrint
    Inherits System.Web.UI.Page

    Private xc As New cls_vms
    Private rptpath As String = ConfigurationManager.AppSettings("RepxPath")

    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load

        lblUserID.Text = xc.GetLoginID
        txtReportNbr.Text = Session("ReportNbr")
        txtReportName.Text = Session("ReportName")

        txtParam1.Text = Session("ParamValue1")
        txtParam2.Text = Session("ParamValue2")
        txtParam3.Text = Session("ParamValue3")
        txtParam4.Text = Session("ParamValue4")
        txtParam5.Text = Session("ParamValue5")
        txtParam6.Text = Session("ParamValue6")
        txtParam7.Text = Session("ParamValue7")
        txtParam8.Text = Session("ParamValue8")
        txtParam9.Text = Session("ParamValue9")
        txtParam10.Text = Session("ParamValue10")
        txtParam11.Text = Session("ParamValue11")
        txtParam12.Text = Session("ParamValue12")
        txtParam13.Text = Session("ParamValue13")
        txtParam14.Text = Session("ParamValue14")

        txtParam1.Caption = Session("ParamName1")
        txtParam2.Caption = Session("ParamName2")
        txtParam3.Caption = Session("ParamName3")
        txtParam4.Caption = Session("ParamName4")
        txtParam5.Caption = Session("ParamName5")
        txtParam6.Caption = Session("ParamName6")
        txtParam7.Caption = Session("ParamName7")
        txtParam8.Caption = Session("ParamName8")
        txtParam9.Caption = Session("ParamName9")
        txtParam10.Caption = Session("ParamName10")
        txtParam11.Caption = Session("ParamName11")
        txtParam12.Caption = Session("ParamName12")
        txtParam13.Caption = Session("ParamName13")
        txtParam14.Caption = Session("ParamName14")

        If IsPostBack = False Then
            lblErrMsg.Text = ""
        End If

        If Trim(lblErrMsg.Text) = "" Then
            lblErrMsg.Visible = False
        Else
            lblErrMsg.Visible = True
        End If

        If Trim(txtParam1.Text) = "" Then
            txtParam1.Visible = False
        End If

        If Trim(txtParam2.Text) = "" Then
            txtParam2.Visible = False
        End If

        If Trim(txtParam3.Text) = "" Then
            txtParam3.Visible = False
        End If

        If Trim(txtParam4.Text) = "" Then
            txtParam4.Visible = False
        End If

        If Trim(txtParam5.Text) = "" Then
            txtParam5.Visible = False
        End If

        If Trim(txtParam6.Text) = "" Then
            txtParam6.Visible = False
        End If

        If Trim(txtParam7.Text) = "" Then
            txtParam7.Visible = False
        End If

        If Trim(txtParam8.Text) = "" Then
            txtParam8.Visible = False
        End If

        If Trim(txtParam9.Text) = "" Then
            txtParam9.Visible = False
        End If

        If Trim(txtParam10.Text) = "" Then
            txtParam10.Visible = False
        End If

        If Trim(txtParam11.Text) = "" Then
            txtParam11.Visible = False
        End If

        If Trim(txtParam12.Text) = "" Then
            txtParam12.Visible = False
        End If

        If Trim(txtParam13.Text) = "" Then
            txtParam13.Visible = False
        End If

        If Trim(txtParam14.Text) = "" Then
            txtParam14.Visible = False
        End If

        If Trim(txtReportNbr.Text) = "" Then
            xc.PromptMessage("Report number not found!")
            Exit Sub
        End If

        'Dim reportFilePath As String = cls_vms.GLB_xtraReportPath & txtReportNbr.Text & ".repx"
        Dim reportFilePath As String = rptpath & txtReportNbr.Text & ".repx"
        LoadReport(reportFilePath)
    End Sub

    Protected Sub LoadReport(p_path As String)
        Dim report As New XtraReport1

        If System.IO.File.Exists(p_path) Then
            report.LoadLayoutFromXml(p_path)

            If Trim(txtParam1.Text) <> "" Then
                report.Parameters(txtParam1.Caption).Value = txtParam1.Text
                report.Parameters(txtParam1.Caption).Visible = False
            End If

            If Trim(txtParam2.Text) <> "" Then
                report.Parameters(txtParam2.Caption).Value = txtParam2.Text
                report.Parameters(txtParam2.Caption).Visible = False
            End If

            If Trim(txtParam3.Text) <> "" Then
                report.Parameters(txtParam3.Caption).Value = txtParam3.Text
                report.Parameters(txtParam3.Caption).Visible = False
            End If

            If Trim(txtParam4.Text) <> "" Then
                report.Parameters(txtParam4.Caption).Value = txtParam4.Text
                report.Parameters(txtParam4.Caption).Visible = False
            End If

            If Trim(txtParam5.Text) <> "" Then
                report.Parameters(txtParam5.Caption).Value = txtParam5.Text
                report.Parameters(txtParam5.Caption).Visible = False
            End If

            If Trim(txtParam6.Text) <> "" Then
                report.Parameters(txtParam6.Caption).Value = txtParam6.Text
                report.Parameters(txtParam6.Caption).Visible = False
            End If

            If Trim(txtParam7.Text) <> "" Then
                report.Parameters(txtParam7.Caption).Value = txtParam7.Text
                report.Parameters(txtParam7.Caption).Visible = False
            End If

            If Trim(txtParam8.Text) <> "" Then
                report.Parameters(txtParam8.Caption).Value = txtParam8.Text
                report.Parameters(txtParam8.Caption).Visible = False
            End If

            If Trim(txtParam9.Text) <> "" Then
                report.Parameters(txtParam9.Caption).Value = txtParam9.Text
                report.Parameters(txtParam9.Caption).Visible = False
            End If

            If Trim(txtParam10.Text) <> "" Then
                report.Parameters(txtParam10.Caption).Value = txtParam10.Text
                report.Parameters(txtParam10.Caption).Visible = False
            End If

            If Trim(txtParam11.Text) <> "" Then
                report.Parameters(txtParam11.Caption).Value = txtParam11.Text
                report.Parameters(txtParam11.Caption).Visible = False
            End If

            If Trim(txtParam12.Text) <> "" Then
                report.Parameters(txtParam12.Caption).Value = txtParam12.Text
                report.Parameters(txtParam12.Caption).Visible = False
            End If

            If Trim(txtParam13.Text) <> "" Then
                report.Parameters(txtParam13.Caption).Value = txtParam13.Text
                report.Parameters(txtParam13.Caption).Visible = False
            End If

            If Trim(txtParam14.Text) <> "" Then
                report.Parameters(txtParam14.Caption).Value = txtParam14.Text
                report.Parameters(txtParam14.Caption).Visible = False
            End If

            ASPxWebDocumentViewer1.OpenReport(report)
        Else
            xc.PromptMessage("Report format not found in the below location.\n" & p_path)
        End If

    End Sub
End Class