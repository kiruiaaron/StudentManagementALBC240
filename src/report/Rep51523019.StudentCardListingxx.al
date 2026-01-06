
report 51523019 "Student Card Listingxx"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student Card Listingxx.rdlc';

    dataset
    {
        dataitem(Programme; Programme)
        {
            DataItemTableView = SORTING(Code);
            RequestFilterFields = "Code", "Semester Filter", "Date Filter", "Stage Filter", "Campus Filter";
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
            column(TIME; TIME)
            {
            }
            column(Description_Programme; Programme.Description)
            {
            }
            column(SemFilter; SemFilter)
            {
            }
            column(Programme__Date_Filter_; "Date Filter")
            {
            }
            column(Programme_Registered; Registered)
            {
            }
            column(Students_Course_Enrollment_and__PaymentsCaption; Students_Course_Enrollment_and__PaymentsCaptionLbl)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(Semester_FilterCaption; Semester_FilterCaptionLbl)
            {
            }
            column(Programme__Date_Filter_Caption; FIELDCAPTION("Date Filter"))
            {
            }
            column(DepartmentCaption; DepartmentCaptionLbl)
            {
            }
            column(PROGRAMME_Caption; PROGRAMME_CaptionLbl)
            {
            }
            column(Total_RegisteredCaption; Total_RegisteredCaptionLbl)
            {
            }
            column(Programme_Code; Code)
            {
            }
            dataitem("Programme Stages"; "Programme Stages")
            {
                DataItemLink = "Programme Code" = FIELD(Code);
                column(Programme_Stages_Description; Description)
                {
                }
                column(Programme_Stages_Paid; Paid)
                {
                }
                column(Programme_Stages__Paid_Part_Time_; "Paid Part Time")
                {
                }
                column(Programme_Stages__Paid_Full_Time_; "Paid Full Time")
                {
                }
                column(TotalReg; TotalReg)
                {
                }
                column(STAGE_Caption; STAGE_CaptionLbl)
                {
                }
                column(Total_PaidCaption; Total_PaidCaptionLbl)
                {
                }
                column(Programme_Stages__Paid_Part_Time_Caption; FIELDCAPTION("Paid Part Time"))
                {
                }
                column(Programme_Stages__Paid_Full_Time_Caption; FIELDCAPTION("Paid Full Time"))
                {
                }
                column(Total_Students_RegisteredCaption; Total_Students_RegisteredCaptionLbl)
                {
                }
                column(Programme_Stages_Programme_Code; "Programme Code")
                {
                }
                column(Programme_Stages_Code; Code)
                {
                }
                dataitem("Course Registration"; "Course Registration")
                {
                    DataItemLink = Programme = FIELD("Programme Code"),
                                   Stage = FIELD(Code),
                                   Semester = FIELD("Semester Filter"),
                                   Stage = FIELD("Stage Filter");
                    DataItemTableView = SORTING("Student Type", "Student No.")
                                        WHERE("Total Paid" = FILTER(>= 1700));
                    RequestFilterFields = "Student Type";
                    column(Course_Registration__Student_Type_; "Student Type")
                    {
                    }
                    column(Course_Registration__Student_No__; "Student No.")
                    {
                    }
                    column(SName; SName)
                    {
                    }
                    column(Course_Registration__Student_Type_Caption; FIELDCAPTION("Student Type"))
                    {
                    }
                    column(Course_Registration__Student_No__Caption; FIELDCAPTION("Student No."))
                    {
                    }
                    column(NameCaption; NameCaptionLbl)
                    {
                    }
                    column(Course_Registration_Reg__Transacton_ID; "Reg. Transacton ID")
                    {
                    }
                    column(Course_Registration_Programme; Programme)
                    {
                    }
                    column(Course_Registration_Semester; Semester)
                    {
                    }
                    column(Course_Registration_Register_for; "Register for")
                    {
                    }
                    column(Course_Registration_Stage; Stage)
                    {
                    }
                    column(Course_Registration_Unit; Unit)
                    {
                    }

                    trigger OnAfterGetRecord()
                    begin

                        IF Cust.GET("Course Registration"."Student No.") THEN
                            SName := Cust.Name
                        ELSE
                            SName := '';
                        TotPaid := TotPaid + "Course Registration"."Total Paid";
                        TotIncome := TotIncome + "Course Registration"."Total Billed";
                        TTotPaid := TTotPaid + "Course Registration"."Total Paid";
                        TTotIncome := TTotIncome + "Course Registration"."Total Billed";
                    end;

                    trigger OnPreDataItem()
                    begin

                        LastFieldNo := FIELDNO("Student Type");

                        "Course Registration".SETFILTER("Course Registration".Semester, "Programme Stages".GETFILTER("Programme Stages"."Semester Filter"))
                        ;
                        "Course Registration".SETFILTER("Course Registration"."Registration Date",
                        "Programme Stages".GETFILTER("Programme Stages"."Date Filter"));
                        "Course Registration".SETFILTER("Course Registration".Status, "Programme Stages".GETFILTER("Programme Stages".Status));
                        "Course Registration".SETFILTER("Course Registration".Reversed, 'no');
                    end;
                }

                trigger OnAfterGetRecord()
                begin


                    "Programme Stages".CALCFIELDS("Programme Stages"."Total Income1");
                    TotalIncome := TotalIncome + "Programme Stages"."Total Income1";
                    TotalReg := TotalReg + "Programme Stages"."Student Registered";
                end;

                trigger OnPreDataItem()
                begin

                    "Programme Stages".SETFILTER("Programme Stages"."Semester Filter", Programme.GETFILTER(Programme."Semester Filter"));
                    "Programme Stages".SETFILTER("Programme Stages"."Date Filter", Programme.GETFILTER(Programme."Date Filter"));
                    "Programme Stages".SETFILTER("Programme Stages".Status, Programme.GETFILTER(Programme.Status));
                end;
            }

            trigger OnAfterGetRecord()
            begin


                TotalIncome := 0;
                TotalReg := 0;
                SemFilter := Programme.GETFILTER(Programme."Semester Filter");
                TotPaid := 0;
                TotIncome := 0;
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
        TotalIncome: Decimal;
        TotalReg: Integer;
        Cust: Record Customer;
        SName: Text[200];
        LastFieldNo: Integer;
        FooterPrinted: Boolean;
        SemFilter: Text[150];
        TotPaid: Decimal;
        TotIncome: Decimal;
        TTotPaid: Decimal;
        TTotIncome: Decimal;
        StudentCharges: Record "Student Charges";
        Charge: Record Charge;
        ChargeId: Code[20];
        semfilters: Text[30];
        Students_Course_Enrollment_and__PaymentsCaptionLbl: Label 'Students Course Enrollment and  Payments';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        Semester_FilterCaptionLbl: Label 'Semester Filter';
        DepartmentCaptionLbl: Label 'Department';
        PROGRAMME_CaptionLbl: Label 'PROGRAMME:';
        Total_RegisteredCaptionLbl: Label 'Total Registered';
        STAGE_CaptionLbl: Label 'STAGE:';
        Total_PaidCaptionLbl: Label 'Total Paid';
        Total_Students_RegisteredCaptionLbl: Label 'Total Students Registered';
        NameCaptionLbl: Label 'Name';
}

