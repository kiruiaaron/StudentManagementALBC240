

page 51523454 "Shortlisted Job Appln Card"
{
    Caption = 'Shortlisted Job Application Card';
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "HR Job Applications";
    SourceTableView = WHERE(Shortlist = CONST(true));

    layout
    {
        area(content)
        {
            group(Group)
            {
                field("Application No"; Rec."Application No")
                {
                    Editable = false;
                }
                field("Employee Requisition No"; Rec."Employee Requisition No")
                {
                }
                field("Applicant No."; Rec."Applicant No.")
                {
                }
                field("Date Applied"; Rec."Date Applied")
                {
                }
                field("Interview Invitation Sent"; Rec."Interview Invitation Sent")
                {
                }
                field("Qualified To Hire"; Rec."Qualified To Hire")
                {
                }
                field("Total Score"; Rec."Total Score")
                {
                }
                field(Shortlist; Rec.Shortlist)
                {
                }
                field(Qualified; Rec.Qualified)
                {
                }
                field(Stage; Rec.Stage)
                {
                }
                field("Applicant Type"; Rec."Applicant Type")
                {
                }
            }
            group("Applicant Information")
            {
                Caption = 'Applicant Information';
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field(Initials; Rec.Initials)
                {
                }
                field("Search Name"; Rec."Search Name")
                {
                }
                field(Picture; Rec.Picture)
                {
                }
                field("ID Number"; Rec."ID Number")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Country Code"; Rec."Country Code")
                {
                }
                field(Status; Rec.Status)
                {
                }
                field(Comment; Rec.Comment)
                {
                }
                field("Fax Number"; Rec."Fax Number")
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field("Ethnic Origin"; Rec."Ethnic Origin")
                {
                }
                field("First Language (R/W/S)"; Rec."First Language (R/W/S)")
                {
                }
                field("Driving Licence"; Rec."Driving Licence")
                {
                }
                field(Disabled; Rec.Disabled)
                {
                }
                field("Health Assesment?"; Rec."Health Assesment?")
                {
                }
                field("Health Assesment Date"; Rec."Health Assesment Date")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Age; Rec.Age)
                {
                }
                field("Second Language (R/W/S)"; Rec."Second Language (R/W/S)")
                {
                }
                field("Additional Language"; Rec."Additional Language")
                {
                }
                field("Primary Skills Category"; Rec."Primary Skills Category")
                {
                }
                field(Level; Rec.Level)
                {
                }
                field("Termination Category"; Rec."Termination Category")
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                field("Disabling Details"; Rec."Disabling Details")
                {
                }
                field("Disability Grade"; Rec."Disability Grade")
                {
                }
                field("Passport Number"; Rec."Passport Number")
                {
                }
                field("2nd Skills Category"; Rec."2nd Skills Category")
                {
                }
                field("3rd Skills Category"; Rec."3rd Skills Category")
                {
                }
                field(Region; Rec.Region)
                {
                }
                field("PIN Number"; Rec."PIN Number")
                {
                }
                field("Job Applied For"; Rec."Job Applied For")
                {
                }
                field("Citizenship Details"; Rec."Citizenship Details")
                {
                }
                field("Job Applied for Description"; Rec."Job Applied for Description")
                {
                }
                field("Room No"; Rec."Room No")
                {
                }
                field(Floor; Rec.Floor)
                {
                }
                field("User Name"; Rec."User Name")
                {
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field("Residential Address"; Rec."Residential Address")
                {
                }
                field(City; Rec.City)
                {
                }
                field("Post Code"; Rec."Post Code")
                {
                }
                field(County; Rec.County)
                {
                }
                field("Home Phone Number"; Rec."Home Phone Number")
                {
                }
                field("Cell Phone Number"; Rec."Cell Phone Number")
                {
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                }
                field("Ext."; Rec."Ext.")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Postal Address2"; Rec."Postal Address2")
                {
                }
                field("Postal Address3"; Rec."Postal Address3")
                {
                }
                field("Residential Address2"; Rec."Residential Address2")
                {
                }
                field("Residential Address3"; Rec."Residential Address3")
                {
                }
                field("Post Code2"; Rec."Post Code2")
                {
                }
                field("First Language Read"; Rec."First Language Read")
                {
                }
                field("First Language Write"; Rec."First Language Write")
                {
                }
                field("First Language Speak"; Rec."First Language Speak")
                {
                }
                field("Second Language Read"; Rec."Second Language Read")
                {
                }
                field("Second Language Write"; Rec."Second Language Write")
                {
                }
                field("Second Language Speak"; Rec."Second Language Speak")
                {
                }
            }
            group("Interview Details")
            {
                Caption = 'Interview Details';
                field("Interview Type"; Rec."Interview Type")
                {
                }
                field(Venue; Rec.Venue)
                {
                }
                field("Date of Interview"; Rec."Date of Interview")
                {
                }
                field("From Time"; Rec."From Time")
                {
                }
                field("To Time"; Rec."To Time")
                {
                }
                field("Marked For Interview(Stage1)"; Rec."Marked For Interview(Stage1)")
                {
                }
                field("Marked For Interview(Stage2)"; Rec."Marked For Interview(Stage2)")
                {
                }
            }
        }
        area(factboxes)
        {
            systempart(Notes; Notes)
            {
            }
        }
    }

    actions
    {
        area(processing)
        {
            action("Employ Applicant")
            {
                Caption = 'Employ Applicant';
                Image = Confirm;
                Promoted = true;
                PromotedCategory = Process;

                trigger OnAction()
                begin
                    Rec.TESTFIELD(Employed, FALSE);
                    Rec.TESTFIELD("Applicant No.");
                    /*
                    RequiredDocs.RESET;
                    //RequiredDocs.SETRANGE(RequiredDocs."Recruitment Req. No","Need Code");
                    IF RequiredDocs.FIND('-') THEN BEGIN
                    REPEAT
                     AppDocuments.RESET;
                     AppDocuments.SETRANGE(AppDocuments."Applicant No", Rec."No.");
                     AppDocuments.SETRANGE(AppDocuments."Document Description",RequiredDocs."Document Description");
                     AppDocuments.SETRANGE(AppDocuments.Attached,TRUE);
                     IF NOT AppDocuments.FIND() THEN
                       ERROR('Required document %2 has not been attached for applicant %1', Rec."No.",RequiredDocs."Document Description");
                    UNTIL RequiredDocs.NEXT=0;
                    END;
                     */

                    /*
                    RNeeds.RESET;
                    RNeeds.SETFILTER(RNeeds."No.","Need Code");
                    IF RNeeds.FIND('-') THEN BEGIN
                    
                    IF RNeeds.Positions = 1 THEN BEGIN
                    RNeeds."End Date":=TODAY;
                    RNeeds.MODIFY;
                    IF RNeeds."Start Date" <> 0D THEN BEGIN
                    RNeeds."Turn Around Time":=RNeeds."End Date"-RNeeds."Start Date";
                    RNeeds.MODIFY;
                    END;
                    END;
                    IF RNeeds.Positions > 0 THEN BEGIN
                    RNeeds.Positions:=RNeeds.Positions-1;
                    RNeeds.MODIFY;
                    END;
                    END;
                    */
                    //Date:=TODAY;


                    Applicants.RESET;
                    Applicants.SETRANGE(Applicants."No.", Rec."Applicant No.");
                    IF Applicants.FIND('-') THEN
                        IF Applicants."Applicant Type" = Applicants."Applicant Type"::External THEN BEGIN
                            Employee.INIT;
                            Employee."No." := '';
                            Employee."First Name" := Applicants."First Name";
                            Employee."Middle Name" := Applicants."Middle Name";
                            Employee."Last Name" := Applicants."Last Name";
                            Employee.Initials := Applicants.Initials;
                            Employee."Search Name" := Applicants."Search Name";
                            Employee."Postal Address" := Applicants."Postal Address";
                            Employee."Residential Address" := Applicants."Residential Address";
                            Employee.City := Applicants.City;
                            Employee."Post Code" := Applicants."Post Code";
                            Employee.County := Applicants.County;
                            //Employee."Home Phone No":=Applicants."Home Phone Number";
                            Employee."Cellular Phone Number" := Applicants."Cellular Phone Number";
                            Employee."Work Phone Number" := Applicants."Work Phone Number";
                            Employee."Ext." := Applicants."Ext.";
                            Employee."E-Mail" := Applicants."E-Mail";
                            Employee."ID Number" := Applicants."ID Number";
                            Employee.Gender := Applicants.Gender;
                            Employee."Country Code" := Applicants."Country Code";
                            Employee."Fax Number" := Applicants."Fax Number";
                            Employee."Marital Status" := Applicants."Marital Status";
                            //Employee."Ethnic Origin":=Applicants."Ethnic Origin";
                            //Employee."First Language (R/W/S)":=Applicants."First Language (R/W/S)";
                            Employee."Driving Licence" := Applicants."Driving Licence";
                            Employee.Disabled := Applicants.Disabled;
                            Employee."Health Assesment?" := Applicants."Health Assesment?";
                            Employee."Health Assesment Date" := Applicants."Health Assesment Date";
                            Employee."Date Of Birth" := Applicants."Date Of Birth";
                            Employee.Age := Applicants.Age;
                            //Employee."Second Language (R/W/S)":=Applicants."Second Language (R/W/S)";
                            //Employee."Additional Language":=Applicants."Additional Language";

                            Employee."Postal Address2" := Applicants."Postal Address2";
                            Employee."Postal Address3" := Applicants."Postal Address3";
                            Employee."Residential Address2" := Applicants."Residential Address2";
                            Employee."Residential Address3" := Applicants."Residential Address3";
                            Employee."Post Code2" := Applicants."Post Code2";

                            Employee.Citizenship := Applicants.Citizenship;
                            Employee."Passport Number" := Applicants."Passport Number";


                            //Employee."First Language Read":=Applicants."First Language Read";
                            //Employee."First Language Write":=Applicants."First Language Write";
                            //Employee."First Language Speak":=Applicants."First Language Speak";
                            //Employee."Second Language Read":=Applicants."Second Language Read";
                            //Employee."Second Language Write":=Applicants."Second Language Write";
                            //Employee."Second Language Speak":=Applicants."Second Language Speak";

                            Employee."PIN Number" := Applicants."PIN Number";
                            Employee.Position := Rec."Job Applied For";
                            Employee."Country Code" := Applicants."Country Code";
                            Employee.INSERT(TRUE);

                            MESSAGE('Employee No %1 created Successfully', Employee."No.");
                            Applicants.Employ := TRUE;
                            Applicants."Employee No" := Employee."No.";
                            Applicants.MODIFY;
                            Rec.Employed := TRUE;
                            Rec.MODIFY;
                            AppQualifications.RESET;
                            AppQualifications.SETRANGE(AppQualifications."Applicant No.", Rec."Applicant No.");
                            IF AppQualifications.FIND('-') THEN BEGIN
                                REPEAT
                                    EmpQualifications.INIT;
                                    EmpQualifications."Employee No." := Employee."No.";
                                    EmpQualifications."Line No." := EmpQualifications."Line No." + 10000;
                                    //todo   EmpQualifications."Qualification Type" := AppQualifications."Qualification Type";
                                    EmpQualifications."Qualification Code" := AppQualifications."Qualification Code";
                                    EmpQualifications."From Date" := AppQualifications."From Date";
                                    EmpQualifications."To Date" := AppQualifications."To Date";
                                    EmpQualifications.Type := AppQualifications.Type;
                                    EmpQualifications.Description := AppQualifications.Description;
                                    EmpQualifications."Institution/Company" := AppQualifications."Institution/Company";
                                    //EmpQualifications.CourseType:=AppQualifications.Qualification;
                                    //todo  EmpQualifications."Score ID" := AppQualifications."Score ID";
                                    EmpQualifications.Comment := AppQualifications.Comment;
                                    EmpQualifications.VALIDATE(EmpQualifications."Qualification Code");
                                    EmpQualifications.INSERT;
                                UNTIL AppQualifications.NEXT = 0
                            END
                        END;

                    ApplicantHistory.RESET;
                    ApplicantHistory.SETRANGE(ApplicantHistory."Applicant No.", Rec."Applicant No.");
                    IF ApplicantHistory.FIND('-') THEN BEGIN
                        REPEAT
                            EmployeeHistory.INIT;
                            EmployeeHistory."Employee No." := Employee."No.";
                            EmployeeHistory."Company Name" := ApplicantHistory."Institution/Company";
                            EmployeeHistory."Job Title" := ApplicantHistory.Position;
                            EmployeeHistory.FromDate := ApplicantHistory."From Date";
                            EmployeeHistory.ToDate := ApplicantHistory."To Date";
                            EmployeeHistory.INSERT;
                        UNTIL ApplicantHistory.NEXT = 0;
                    END;
                    CurrPage.CLOSE;
                    /*
                    ELSE BEGIN
                    Employee.RESET;
                    Employee.SETRANGE(Employee."No.",Applicants."Employee No");
                    IF Employee.FIND('-') THEN BEGIN
                    Employee.Position:=Applicants."Job Applied For";
                    Employee.MODIFY;
                    END
                    END
                    */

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
                RunObject = Page "Job Application Qualifications";
               //todo RunPageLink = "Application No." = FIELD("Application No");
            }
            action("Work  Experience")
            {
                Caption = 'Work  Experience';
                Image = History;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Job Application W. Experience";
              //todo  RunPageLink = "Application No."=FIELD("Application No");
            }
            action("Application Referees")
            {
                Caption = 'Application Referees';
                Image = Relatives;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Job Application Referees";
                RunPageLink = No = FIELD("Application No");
            }
            action("Application Comment/Views")
            {
                Caption = 'Application Comment/Views';
                Image = Comment;
                Promoted = true;
                PromotedCategory = Category4;
                RunObject = Page "Job Application Comment/Views";
                RunPageLink = "Application No" = FIELD("Application No");
            }
        }
    }

    var
        Employee: Record "HR Employee";
        Applicants: Record Applicants;
        EmpQualifications: Record "Employee Qualification";
        AppQualifications: Record "Applicants Qualification";
      //todo  RNeeds: Record "Recruitment Needs";
        AppDocuments: Record "Applicants Document Link";
        RequiredDocs: Record "Required Documents";
        EmployeeHistory: Record "Employment History";
        ApplicantHistory: Record "Applicant Experience";
        DisabilityDetailsVisible: Boolean;
}

