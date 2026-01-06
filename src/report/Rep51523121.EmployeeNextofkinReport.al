

report 51523121 "Employee Next of kin Report"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Employee Next of kin Report.rdlc';

    dataset
    {
        dataitem("HR Employee"; "HR Employee")
        {
            DataItemTableView = SORTING("No.");
            RequestFilterFields = "No.";
            column(FORMAT_TODAY_0_4_; FORMAT(TODAY, 0, 4))
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(USERID; USERID)
            {
            }
            column(namez; namez)
            {
            }
            column(HR_Employee_C__No__; "No.")
            {
            }
            column(Employee_Next_of_KinCaption; Employee_Next_of_KinCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(NamesCaption; NamesCaptionLbl)
            {
            }
            column(HR_Employee_C__No__Caption; FIELDCAPTION("No."))
            {
            }
            column(HR_Employee_Kin_RelationshipCaption; "Employee Kin".FIELDCAPTION(Relationship))
            {
            }
            column(Kin_NameCaption; Kin_NameCaptionLbl)
            {
            }
            column(HR_Employee_Kin__Office_Tel_No_Caption; "Employee Kin".FIELDCAPTION("Office Tel No"))
            {
            }
            column(HR_Employee_Kin__Home_Tel_No_Caption; "Employee Kin".FIELDCAPTION("Home Tel No"))
            {
            }
            dataitem("Employee Kin";  "Employee Kin")
            {
                DataItemLink = "Employee Code"=FIELD("No.");
                column(HR_Employee_Kin_Relationship; Relationship)
                {
                }
                column(HR_Employee_Kin__Office_Tel_No_; "Office Tel No")
                {
                }
                column(HR_Employee_Kin__Home_Tel_No_; "Home Tel No")
                {
                }
                column(KinNames; KinNames)
                {
                }
                column(HR_Employee_Kin_Employee_Code; "Employee Code")
                {
                }
                column(HR_Employee_Kin_SurName; SurName)
                {
                }
                column(HR_Employee_Kin_Other_Names; "Other Names")
                {
                }
                column(IDNoPassportNo_HREmployeeKin; "Employee Kin"."ID No/Passport No")
                {
                }
                column(DateOfBirth_HREmployeeKin; "Employee Kin"."Date Of Birth")
                {
                }

                trigger OnAfterGetRecord()
                begin

                    CLEAR(KinNames);
                    KinNames := "Employee Kin".SurName + '' + "Employee Kin"."Other Names";
                end;
            }

            trigger OnAfterGetRecord()
            begin

                CLEAR(namez);
                namez := "HR Employee"."First Name" + ' ' + "HR Employee"."Middle Name" + ' ' + "HR Employee"."Last Name";
            end;

            trigger OnPreDataItem()
            begin
                LastFieldNo := FIELDNO("No.");
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    var
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        namez: Code[250];
        KinNames: Code[250];
        Employee_Next_of_KinCaptionLbl: Label 'Employee Next of Kin';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        NamesCaptionLbl: Label 'Names';
        Kin_NameCaptionLbl: Label 'Kin Name';
}

