page 51523448 "Job Application Card"
{
    PageType = Card;
    SourceTable = "HR Job Applications";

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Application No";Rec."Application No")
                {
                    Editable = false;
                }
                field("Job Advert No.";Rec."Job Advert No.")
                {
                }
                field("Employee Requisition No";Rec."Employee Requisition No")
                {
                }
                field("Job Applied For";Rec."Job Applied For")
                {
                    Caption = 'Job ID';
                }
                field("Job Applied for Description";Rec."Job Applied for Description")
                {
                    Caption = 'Job Title';
                    Editable = false;
                }
                field("Date Applied";Rec."Date Applied")
                {
                }
                field(Shortlist;Rec.Shortlist)
                {
                }
                field(Qualified;Rec.Qualified)
                {
                }
                field("Applicant Type";Rec."Applicant Type")
                {
                }
                field("User Name";Rec."User Name")
                {
                }
                field("Current Salary";Rec."Current Salary")
                {
                }
                field("Expected Salary";Rec."Expected Salary")
                {
                }
                field(Status;Rec.Status)
                {
                }
            }
            group("Personal Information")
            {
                Caption = 'Personal Information';
                field("First Name";Rec."First Name")
                {
                }
                field("Middle Name";Rec."Middle Name")
                {
                }
                field("Last Name";Rec."Last Name")
                {
                }
                field(Initials;Rec.Initials)
                {
                }
                field(Gender;Rec.Gender)
                {
                }
                field("Marital Status";Rec."Marital Status")
                {
                }
                field("Ethnic Code";Rec."Ethnic Code")
                {
                }
                field("Date Of Birth";Rec."Date Of Birth")
                {

                    trigger OnValidate()
                    begin
                        //todo Age:=GetAge("Date Of Birth");
                    end;
                }
                field(Age;Rec.Age)
                {
                    Editable = false;
                }
                field(Citizenship;Rec.Citizenship)
                {
                }
                field("ID Number";Rec."ID Number")
                {
                }
                field("PIN Number";Rec."PIN Number")
                {
                }
                field("Passport Number";Rec."Passport Number")
                {
                }
                field("Driving Licence";Rec."Driving Licence")
                {
                }
                field(Disabled;Rec.Disabled)
                {
                }
                field("Disability Code";Rec."Disability Code")
                {
                }
                field("Disabling Details";Rec."Disabling Details")
                {
                }
                field("Disability Grade";Rec."Disability Grade")
                {
                }
                field("Citizenship Details";Rec."Citizenship Details")
                {
                }
                field(Region;Rec.Region)
                {
                }
            }
            group(Communication)
            {
                Caption = 'Communication';
                field("Postal Address";Rec."Postal Address")
                {
                }
                field("Residential Address";Rec."Residential Address")
                {
                }
                field(City;Rec.City)
                {
                }
                field("Post Code";Rec."Post Code")
                {
                }
                field(County;Rec.County)
                {
                }
                field("Country Code";Rec."Country Code")
                {
                }
                field("Home Phone Number";Rec."Home Phone Number")
                {
                }
                field("Cell Phone Number";Rec."Cell Phone Number")
                {
                }
                field("Work Phone Number";Rec."Work Phone Number")
                {
                }
                field("Ext.";Rec."Ext.")
                {
                }
                field("E-Mail";Rec."E-Mail")
                {
                }
            }
            group("Interview Details")
            {
                Caption = 'Interview Details';
                field("Interview Invitation Sent";Rec."Interview Invitation Sent")
                {
                }
                field("Interview Type";Rec."Interview Type")
                {
                }
                field(Venue;Rec.Venue)
                {
                }
                field("Date of Interview";Rec."Date of Interview")
                {
                }
                field("From Time";Rec."From Time")
                {
                }
                field("To Time";Rec."To Time")
                {
                }
                field("Marked For Interview(Stage1)";Rec."Marked For Interview(Stage1)")
                {
                }
                field("Marked For Interview(Stage2)";Rec."Marked For Interview(Stage2)")
                {
                }
            }
        }
        area(factboxes)
        {
            //TODO systempart(;51523458)
            // {
            //     SubPageLink = "Application No"=FIELD("Application No");
            //     Visible = false;
            // }
            //TODO systempart(Qualifications;51523455)
            // {
            //     Caption = 'Qualifications';
            //     SubPageLink = "Application No."=FIELD("Application No");
            // }
            //TODO part("Work Experiences";51523456)
            // {
            //     Caption = 'Work Experiences';
            //     SubPageLink = "Application No."=FIELD("Application No");
            // }
            //TODO part(Referees;51523457)
            // {
            //     Caption = 'Referees';
            //     SubPageLink = No=FIELD("Application No");
            // }
        }
    }

    actions
    {
        area(processing)
        {
            action(Shortlist)
            {
                Caption = 'Shortlist For Interview';
                Image = ShowSelected;
                Promoted = true;
                PromotedCategory = Process;
                Visible = false;

                trigger OnAction()
                begin
                    IF CONFIRM('Do you want to shortlist this applicant?') THEN
                      BEGIN
                        Rec.Shortlist:=TRUE;
                        Rec.MODIFY;
                        MESSAGE('Shortlist successfully');
                        CurrPage.CLOSE;
                        END;
                end;
            }
            action("Employee Applicant")
            {
                Caption = 'Employee Applicant';
                Image = EmployeeAgreement;
                Promoted = true;
                PromotedCategory = Process;
                PromotedIsBig = true;

                trigger OnAction()
                begin
                    IF CONFIRM('Transfer applicant details to Employee details')=TRUE THEN BEGIN
                    IF Rec."Employee No" <> '' THEN
                      ERROR('Employee No. '+Rec."Employee No"+ 'already exists');
                    EmployeeApplicant(Rec);
                    END;
                end;
            }
            action(Send)
            {
                Caption = 'Send Interview Invite';
                Image = SendEmailPDF;
                Promoted = true;
                Visible = false;

                trigger OnAction()
                var
                    //todo AdmissionLetterRpt: Report "Student Units";
                    AdmissionFormHeaderRec: Record "Admission Form Header";
                    SMTP: Record "Email Account";
                    FileName: Text;
                    Body: Text;
                    FilePath: Text;
                    Subject: Text;
                    SMTPMail: Codeunit "Email Message";
                    SendEmail: Codeunit "Email";
                begin

                    Rec.TESTFIELD("E-Mail");
                    Rec.TESTFIELD("Interview Invitation Sent",FALSE);


                    Subject:='INTERVIEW INVITATION';
                    SMTP.GET;
                    

                    Body := 'Dear'+' '+Rec."Last Name"+',';
                    Body += '<br><br>';
                    Body += 'You have been successfully shortlisted for the position of  '+' '+Rec."Job Applied for Description"+' '
                      +'. You are therefore invited to atted interview on  '+FORMAT(Rec."Date of Interview")+','+FORMAT(Rec."From Time");
                    Body += '<br><br>';
                    Body +=  'Thank you.';
                    Body += '<br><br>';
                    Body +=  'Regards,';
                    Body +=  '<br><br>';
                    Body += 'Human Resource Department';
                    Body += '<br><br>';
                    Body += '<br><br>';
                    Body += 'This is a system generated mail. Please do not reply to this Email';
                    SMTPMail.Create(Rec."E-Mail",Subject,Body,TRUE);
                    Rec."Interview Invitation Sent":=TRUE;
                    Rec.MODIFY;

                    MESSAGE('Interview Invitation notification successfully sent');
                end;
            }
            action("Download Attachments")
            {
                Promoted = true;
                PromotedCategory = Category4;
                PromotedIsBig = true;
                PromotedOnly = true;

                trigger OnAction()
                var
                    RecruitmentPortal: Codeunit "Recruitment Portal";
                begin
                    RecruitmentPortal.DownloadAllAttachments(Rec);
                end;
            }
        }
        area(navigation)
        {
            action(Qualifications)
            {
                Caption = 'Qualifications';
                Image = QualificationOverview;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page 51523455;
              //todo  RunPageLink = "Application No."=FIELD("Application No");
            }
            action("Work  Experience")
            {
                Caption = 'Work  Experience';
                Image = History;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page 51523456;
              //TODO  RunPageLink = "Application No."=FIELD("Application No");
            }
            action("Application Referees")
            {
                Caption = 'Application Referees';
                Image = Relatives;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page 51523457;
                RunPageLink = No=FIELD("Application No");
            }
            action("Application Comment/Views")
            {
                Caption = 'Application Comment/Views';
                Image = Comment;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page 51523459;
                RunPageLink = "Application No"=FIELD("Application No");
            }
            action(" Document Attachments")
            {
                Caption = ' Document Attachments';
                Image = Documents;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Job Application Document Link";
                //TODO RunPageLink = "Application No"=FIELD("Application No");
                Visible = false;
            }
        }
    }

    var
        DocumentNo: Code[30];
        NoSeriesMgt: Codeunit NoSeriesManagement;
        HRSetup: Record "Human Resources Setup";

    procedure GetAge(var StartDate: Date) AgeText: Text[200]
    var
        HrDates: Codeunit "HR Dates";
    begin
        /*This function gets the age of the applicant and returns the resultant age to the calling client*/
        AgeText:='';
        IF StartDate=0D THEN BEGIN StartDate:=TODAY END;
        AgeText := HrDates.DetermineAge(StartDate,TODAY);

    end;

    procedure EmployeeApplicant(var JobApp: Record "HR Job Applications")
    var
        HREmp: Record "HR Employee";
    begin
        WITH JobApp DO BEGIN
        HREmp.INIT;

        HRSetup.GET;
        HRSetup.TESTFIELD("Interview Invitation Nos.");
        NoSeriesMgt.InitSeries(HRSetup."Employee Nos.",HRSetup."Employee Nos.",0D,DocumentNo,HRSetup."Employee Nos.");
        HREmp."No.":=DocumentNo;
        HREmp."First Name":=JobApp."First Name";
        HREmp."Middle Name":=JobApp."Middle Name";
        HREmp."Last Name":=JobApp."Last Name";
        HREmp.Initials:=JobApp.Initials;
        HREmp."Postal Address":=JobApp."Postal Address";
        HREmp."Residential Address":=JobApp."Residential Address";
        HREmp.City:=JobApp.City;
        HREmp."Post Code":=JobApp."Post Code";
        HREmp.County:=JobApp.County;
        HREmp."Home Phone Number":=JobApp."Home Phone Number";
        HREmp."Cellular Phone Number":=JobApp."Cell Phone Number";
        HREmp."E-Mail":=JobApp."E-Mail";
        HREmp.Picture:=JobApp.Picture;
        HREmp."ID Number":=JobApp."ID Number";
        HREmp."Passport Number":=JobApp."Passport Number";
        HREmp.Gender:=JobApp.Gender;
        HREmp."Country Code":=JobApp."Country Code";
        HREmp.Status:=HREmp.Status::Normal;
        //HREmp.Position:=JobApp."Job Applied for Description";
        HREmp."Marital Status":=JobApp."Marital Status";
        HREmp."Ethnic Origin":=JobApp."Ethnic Origin";
        HREmp."Date Of Birth":=JobApp."Date Of Birth";
        HREmp.Age:=JobApp.Age;
        HREmp."Date Of Join":=WORKDATE;
        HREmp."Job Specification":= JobApp."Job Applied for Description";
        HREmp."Job Title":=JobApp."Job Applied for Description";
        HREmp."PIN Number":=JobApp."PIN Number";
        HREmp."Disabling Details":=JobApp."Disabling Details";
        HREmp."Disability Grade":=JobApp."Disability Grade";
        HREmp.Disabled:=JobApp.Disabled;

        JobApp."Employee No":=DocumentNo;
        JobApp.MODIFY;

        HREmp.INSERT;
        MESSAGE('Employee No. %1 has been created',DocumentNo);

        END;
    end;
}

