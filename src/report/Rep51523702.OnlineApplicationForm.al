
report 51523702 "Online Application Form"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Online Application Form.rdlc';

    dataset
    {
        dataitem("Application Form Header"; "Application Form Header")
        {
            RequestFilterFields = "Application No.";
            column(PageGroupNo; PageGroupNo)
            {
            }
            column(PageCaption; PageCaptionLbl)
            {
            }
            column(STRSUBSTNO_Text000_PeriodText_; STRSUBSTNO(Text000, PeriodText))
            {
            }
            column(CurrReport_PAGENO; CurrReport.PAGENO)
            {
            }
            column(COMPANYNAME; COMPANYNAME)
            {
            }
            column(USERID; USERID)
            {
            }
            column(CurrReport_PAGENOCaption; CurrReport_PAGENOCaptionLbl)
            {
            }
            column(AppNo; "Application Form Header"."Application No.")
            {
            }
            column(AppDate; "Application Form Header".Date)
            {
            }
            column(Surname; "Application Form Header".Surname)
            {
            }
            column(OtherNames; "Application Form Header"."Other Names")
            {
            }
            column(DateOfBirth; "Application Form Header"."Date Of Birth")
            {
            }
            column(IDNumber; "Application Form Header"."ID Number")
            {
            }
            column(Gender; "Application Form Header".Gender)
            {
            }
            column(CountryOfOrigin; "Application Form Header"."Country of Origin")
            {
            }
            column(Citizenship; "Application Form Header".Nationality)
            {
            }
            column(City; "Application Form Header".City)
            {
            }
            column(County; "Application Form Header".County)
            {
            }
            column(MaritalStatus; "Application Form Header"."Marital Status")
            {
            }
            column(DisabilityStatus; "Application Form Header"."Disability Status")
            {
            }
            column(PostCode; "Application Form Header"."Post Code")
            {
            }
            column(EmailAddress; "Application Form Header"."Email Address")
            {
            }
            column(GuardianName; "Application Form Header"."Gurdian Name")
            {
            }
            column(GuardianRelationship; "Application Form Header"."Gurdian Relationship")
            {
            }
            column(GuardianContacts; "Application Form Header"."Gurdian Contacts")
            {
            }
            column(FirstChoiceCourse; "Application Form Header"."First Choice Course")
            {
            }
            column(FirstChoiceName_; FirstChoiceName)
            {
            }
            column(SecondChoiceCourse; "Application Form Header"."Second Choice Stage")
            {
            }
            column(SecondChoiceName_; SecondChoiceName)
            {
            }
            column(IntakeCode; "Application Form Header".Cohort)
            {
            }
            column(ModeOfStudy; "Application Form Header"."Mode of Study")
            {
            }
            column(ContinuingStudent; "Application Form Header"."Continuing Student No.")
            {
            }
            column(ContinuingStudentNo; "Application Form Header"."Continuing Student No.")
            {
            }
            column(FormerSchool; "Application Form Header"."Former School Code")
            {
            }
            column(YearofExam; "Application Form Header"."Year of Examination")
            {
            }
            column(ExaminationBody; "Application Form Header"."Examination Body")
            {
            }
            column(Examingation; "Application Form Header".Examination)
            {
            }
            column(MeanGrade; "Application Form Header"."Mean Grade Acquired")
            {
            }
            column(PaymentBy_; "Application Form Header"."Payments By")
            {
            }
            column(Campus_; "Application Form Header".Campus)
            {
            }

            trigger OnAfterGetRecord()
            begin
                FirstChoiceName := '';
                IF Prog.GET("First Choice Course") THEN
                    FirstChoiceName := Prog.Description;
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

    trigger OnPreReport()
    begin
        PageGroupNo := 1;
    end;

    var
        PageCaptionLbl: Label 'Page';
        Text000: Label 'Period: %1';
        CurrReport_PAGENOCaptionLbl: Label 'Page';
        PageGroupNo: Integer;
        PeriodText: Text[30];
        FirstChoiceName: Text;
        SecondChoiceName: Text;
        Prog: Record Programme;
}

