
page 51523209 Employee
{
    Caption = 'Employee Card';
    DelayedInsert = false;
    PageType = Document;
    RefreshOnActivate = true;
    SaveValues = true;
    ApplicationArea = All;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            group(" ")
            {
                field("Employee Act. Qty"; Rec."Employee Act. Qty")
                {
                    Editable = false;
                }
                field("Employee Arc. Qty"; Rec."Employee Arc. Qty")
                {
                    Editable = false;
                }
                field("Employee Qty"; Rec."Employee Qty")
                {
                    Editable = false;
                }
            }
            group("General Information")
            {
                Caption = 'General Information';
                field("No."; Rec."No.")
                {
                    AssistEdit = true;
                    Caption = 'Employee No.';
                    Editable = true;

                    trigger OnAssistEdit()
                    begin
                        IF Rec.AssistEdit(xRec) THEN
                            CurrPage.UPDATE;
                    end;
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field(Initials; Rec.Initials)
                {
                    Caption = 'Initials';
                }
                field("ID Number"; Rec."ID Number")
                {
                }
                field("Passport Number"; Rec."Passport Number")
                {
                }
                field("Job Grade"; Rec."Job Grade")
                {
                }
                field("Job Specification"; Rec."Job Specification")
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = true;
                }
                field("Library Category"; Rec."Library Category")
                {
                }
                field(Lecturer; Rec.Lecturer)
                {
                }
                field("Grounds for Term. Code"; Rec."Grounds for Term. Code")
                {
                    Caption = 'Status Reason';
                }
                field(Status; Rec.Status)
                {
                    Caption = 'Payroll Status';
                    OptionCaption = 'Normal,,,,,Disabled';
                }
                field("User ID"; Rec."User ID")
                {
                }
                field("Employee Supervisor ID"; Rec."Employee Supervisor ID")
                {
                }
                field(Picture; Rec.Picture)
                {
                }
                field(Title; Rec.Title)
                {
                }
                field(Citizenship; Rec.Citizenship)
                {
                }
                field("Postal Address"; Rec."Postal Address")
                {
                }
                field("Postal Address2"; Rec."Postal Address2")
                {
                }
                field("Post Code2"; Rec."Post Code2")
                {
                    Caption = 'Post Code';
                    LookupPageID = "Post Codes";
                }
                field("Leave Balance"; Rec."Leave Balance")
                {
                    Editable = true;
                    Enabled = true;
                }
                field("Last Date Modified"; Rec."Last Date Modified")
                {
                }
                field("Portal Password"; Rec."Portal Password")
                {
                    ExtendedDatatype = Masked;
                }
                field("Hr Password"; Rec."Hr Password")
                {
                    ExtendedDatatype = Masked;
                }
                field("Contract Type"; Rec."Contract Type")
                {
                }
                field("Is HOD"; Rec."Is HOD")
                {
                }
            }
            group("Personal Details")
            {
                Caption = 'Personal Details';
                field(Gender; Rec.Gender)
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Religion; Rec.Religion)
                {
                }
                field(Tribe; Rec.Tribe)
                {
                }
                field("First Language (R/W/S)"; Rec."First Language (R/W/S)")
                {
                }
                field("Second Language (R/W/S)"; Rec."Second Language (R/W/S)")
                {
                }
                field("Additional Language"; Rec."Additional Language")
                {
                }
                field("Vehicle Registration Number"; Rec."Vehicle Registration Number")
                {
                    Caption = 'Vehicle Reg Number';
                    Visible = false;
                }
                field(Disabled; Rec.Disabled)
                {

                    trigger OnValidate()
                    begin
                        /* IF Rec.Disabled = REC.Disabled::No THEN BEGIN
                            Rec."Disabling DetailsEditable" := FALSE;
                            REC."Disability GradeEditable" := FALSE;
                        END
                        ELSE
                            REC."Disabling DetailsEditable" := TRUE;
                        REC."Disability GradeEditable" := TRUE; *///todo
                    end;
                }
                field("Disabling Details"; REC."Disabling Details")
                {
                    Editable = "Disabling DetailsEditable";
                }
                field("Disability Grade"; Rec."Disability Grade")
                {
                    Editable = "Disability GradeEditable";
                }
                field("Health Assesment?"; Rec."Health Assesment?")
                {
                    Caption = 'Health Assessment?';
                }
                field("Medical Scheme No."; Rec."Medical Scheme No.")
                {
                }
                field("Medical Scheme Head Member"; Rec."Medical Scheme Head Member")
                {
                }
                field("Number Of Dependants"; Rec."Number Of Dependants")
                {
                }
                field("Medical Scheme Name"; Rec."Medical Scheme Name")
                {
                }
                field("Medical Scheme Name #2"; Rec."Medical Scheme Name #2")
                {
                }
                field("Cause of Inactivity Code"; Rec."Cause of Inactivity Code")
                {
                }
                field("Health Assesment Date"; REC."Health Assesment Date")
                {
                    Caption = 'Health Assessment Date';
                }
                group("  R      W     S")
                {
                    Caption = '  R      W     S';
                    Visible = false;
                }
                field("First Language Write"; Rec."First Language Write")
                {
                }
                field("First Language Speak"; Rec."First Language Speak")
                {
                }
                field("Second Language Write"; Rec."Second Language Write")
                {
                }
                field("Second Language Speak"; Rec."Second Language Speak")
                {
                }
            }
            group("Important Dates")
            {
                Caption = 'Important Dates';
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                // field(DAge; Rec.DAge)
                // {
                //     Caption = 'Age';
                //     Editable = false;
                // }//todo
                field("Date Of Join"; Rec."Date Of Join")
                {
                    Caption = 'Date Of Joining The Company';
                }
                // field(DService; Rec.DService)
                // {
                //     Caption = 'Length of Service';
                //     Editable = false;
                // }//TODO
                field("End Of Probation Date"; Rec."End Of Probation Date")
                {
                }
                field("Date Of Leaving"; Rec."Date Of Leaving")
                {
                }
                field("Pension Scheme Join"; Rec."Pension Scheme Join")
                {
                    Caption = 'Pension Scheme Join Date';
                }
                // field(DPension; Rec.DPension)
                // {
                //     Caption = 'Time On Pension Scheme';
                //     Editable = false;
                // }//TODO
                field("Medical Scheme Join"; REC."Medical Scheme Join")
                {
                    Caption = 'Medical Aid Scheme Join Date';
                }
                field("Contract End Date"; rec."Contract End Date")
                {
                }
            }
            group("Contact Numbers")
            {
                Caption = 'Contact Numbers';
                field("Home Phone Number"; Rec."Home Phone Number")
                {
                }
                field("Cellular Phone Number"; Rec."Cellular Phone Number")
                {
                }
                field("Fax Number"; Rec."Fax Number")
                {
                }
                field("Work Phone Number"; Rec."Work Phone Number")
                {
                }
                field("Ext."; Rec."Ext.")
                {
                }
                field("Post Office No"; Rec."Post Office No")
                {
                }
                field("E-Mail"; Rec."E-Mail")
                {
                }
                field("Company E-Mail"; Rec."Company E-Mail")
                {
                }
            }
            group("Payment Information")
            {
                Caption = 'Payment Information';
                field(Campus; Rec.Campus)
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field("Cost Center Code"; Rec."Cost Center Code")
                {
                }
                field("Payroll Departments"; Rec."Payroll Departments")
                {
                }
                field("PIN Number"; Rec."PIN Number")
                {
                }
                field("NSSF No."; Rec."NSSF No.")
                {
                }
                field("NHIF No."; Rec."NHIF No.")
                {
                }
                field("HELB No"; Rec."HELB No")
                {
                }
                field("Co-Operative No"; Rec."Co-Operative No")
                {
                }
                field("Posting Group"; Rec."Posting Group")
                {
                    Caption = 'HR Posting Group';
                }
                field("Payroll Posting Group"; Rec."Payroll Posting Group")
                {
                }
            }
            group("Misc.")
            {
                Caption = 'Misc.';
            }
        }
        area(factboxes)
        {
            part("Employee Signature"; "Employee Signature")
            {
                SubPageLink = "No." = FIELD("No.");
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("&Print")
            {
                Caption = '&Print';
                action("Change History")
                {
                    Image = History;

                    trigger OnAction()
                    begin
                        /*HRChange.RESET;
                        HRChange.SETRANGE(HRChange."employee No", Rec."No.");
                        IF HRChange.FIND('-') THEN
                        REPORT.RUN(39006061,TRUE,TRUE,HRChange);*/

                    end;
                }
                action("Staff ID Card Kabu")
                {
                    Image = PrintCover;
                    Promoted = true;
                    Visible = false;

                    trigger OnAction()
                    begin

                        HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", REC."No.");
                        IF HREmp.FIND('-') THEN
                            REPORT.RUN(39005479, TRUE, TRUE, HREmp);
                    end;
                }
                action("Staff ID Card KabuE")
                {
                    Image = PrintCover;
                    Promoted = true;
                    Visible = false;

                    trigger OnAction()
                    begin
                        HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", REC."No.");
                        IF HREmp.FIND('-') THEN
                            REPORT.RUN(39006274, TRUE, TRUE, HREmp);
                    end;
                }
                action("Personal Information File")
                {
                    Caption = 'Personal Information File';
                    Image = PrintReport;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", Rec."No.");
                        IF HREmp.FIND('-') THEN
                        REPORT.RUN(39005489,TRUE,TRUE,HREmp);
                          */

                    end;
                }
                action("Misc. Article Info")
                {
                    Caption = 'Misc. Article Info';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*Misc.RESET;
                        Misc.SETRANGE(Misc."Employee No.", Rec."No.");
                        IF Misc.FIND('-') THEN
                        REPORT.RUN(5202,TRUE,TRUE,Misc);*/

                    end;
                }
                action("Confidential Info")
                {
                    Caption = 'Confidential Info';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*Conf.RESET;
                        Conf.SETRANGE(Conf."Employee No.", Rec."No.");
                        IF Conf.FIND('-') THEN
                        REPORT.RUN(5203,TRUE,TRUE,Conf);
                        */

                    end;
                }
                action(Label)
                {
                    Caption = 'Label';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", Rec."No.");
                        IF HREmp.FIND('-') THEN
                        REPORT.RUN(5200,TRUE,TRUE,HREmp);
                        */

                    end;
                }
                action(Addresses)
                {
                    Caption = 'Addresses';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", Rec."No.");
                        IF HREmp.FIND('-') THEN
                        REPORT.RUN(5207,TRUE,TRUE,HREmp);
                                    */

                    end;
                }
                action("Alt. Addresses")
                {
                    Caption = 'Alt. Addresses';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", Rec."No.");
                        IF HREmp.FIND('-') THEN
                        REPORT.RUN(5213,TRUE,TRUE,HREmp);  */

                    end;
                }
                action("Phone Nos")
                {
                    Caption = 'Phone Nos';
                    Image = PrintReport;
                    Promoted = false;
                    //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                    //PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HREmp.RESET;
                        HREmp.SETRANGE(HREmp."No.", Rec."No.");
                        IF HREmp.FIND('-') THEN
                        REPORT.RUN(5210,TRUE,TRUE,HREmp); */

                    end;
                }
                action("Value Change Report")
                {
                    Caption = 'Value Change Report';
                    Image = PrintReport;
                    Promoted = true;
                    PromotedCategory = Category4;

                    trigger OnAction()
                    begin
                        /*HRValueChange.RESET;
                        HRValueChange.SETRANGE(HRValueChange."employee No", Rec."No.");
                        IF HRValueChange.FIND('-') THEN
                        
                        REPORT.RUN(39003910,TRUE,TRUE,HRValueChange)
                        ELSE
                        ERROR('No value changes have been recorded for this employee');*/

                    end;
                }
                action(Gratuity)
                {
                    Image = Accounts;
                    //RunObject = Page 52018838;
                    //TODO  RunPageLink = Field1 = FIELD("No.");
                }
            }
            group("&Employee")
            {
                Caption = '&Employee';
                /* group("&Employee")
                {
                    Caption = '&Employee';
                    action("Next of Kin")
                    {
                        Caption = 'Next of Kin';
                        Image = Relatives;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "HR Employees Kin";
                        RunPageLink = "Employee Code" = FIELD("No.");
                    }
                    action(Beneficiaries)
                    {
                        Caption = 'Beneficiaries';
                        Image = Opportunity;
                        Promoted = true;
                        PromotedCategory = Category6;
                    }
                    action(Dependants)
                    {
                        Caption = 'Dependants';
                        Image = Relatives;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "HR Employees Dependants";
                        RunPageLink = "Employee Code" = FIELD("No.");
                    }
                    action(Qualifications)
                    {
                        Caption = 'Qualifications';
                        Image = QualificationOverview;
                        Promoted = true;
                        PromotedCategory = Category6;
                    }
                    action("Employment History")
                    {
                        Caption = 'Employment History';
                        Image = History;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "Employment History";
                        RunPageLink = "Employee No. Filter" = FIELD("No.");
                    }
                    action("Proffessional Membership")
                    {
                        Caption = 'Proffessional Membership';
                        Image = Group;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page 51523309;
                        RunPageLink = "Employee No." = FIELD("No.");
                    }
                    action("Training History")
                    {
                        Caption = 'Training History';
                        Image = Certificate;
                        Promoted = true;
                        PromotedCategory = Category6;
                        PromotedIsBig = false;
                        //RunObject = Page 52017794;
                        //TODO RunPageLink = Field1 = FIELD("No.");
                    }
                    action("Employee Responsibilities")
                    {
                        Caption = 'Employee Responsibilities';
                        Image = ResourcePlanning;
                        Promoted = true;
                        PromotedCategory = Category6;
                        PromotedIsBig = false;
                    }
                    action("Assign Clearance Items")
                    {
                        Caption = 'Assign Clearance Items';
                        Image = ExternalDocument;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page 5219;
                        RunPageLink = "Employee No." = FIELD("No.");
                    }
                    action("View Clearance Details")
                    {
                        Caption = 'View Clearance Details';
                        Image = ExternalDocument;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "HR Asset Return Form";
                        RunPageLink = "Employee No." = FIELD("No.");
                    }
                    action("Misc. Articles Overview")
                    {
                        Caption = 'Misc. Articles Overview';
                        Image = ViewSourceDocumentLine;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page 5228;
                    }
                    action("&Confidential Information")
                    {
                        Caption = '&Confidential Information';
                        Image = SNInfo;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Category6;
                        RunObject = Page 5221;
                        RunPageLink = "Employee No." = FIELD("No.");
                    }
                    action("Co&nfidential Info. Overview")
                    {
                        Caption = 'Co&nfidential Info. Overview';
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Category6;
                        RunObject = Page 5229;
                    }
                    action("A&bsences")
                    {
                        Caption = 'A&bsences';
                        Image = AbsenceCalendar;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Category6;
                        RunObject = Page 5211;
                        RunPageLink = "Employee No." = FIELD("No.");
                    }
                    action(Dimensions)
                    {
                        Caption = 'Dimensions';
                        Image = Dimensions;
                        Promoted = false;
                        //The property 'PromotedCategory' can only be set if the property 'Promoted' is set to 'true'
                        //PromotedCategory = Category6;
                       // RunObject = Page 540;
                      //TODO  RunPageLink = "Table ID" = CONST(5200),      "No." = FIELD("No.");
                    }
                    action("Employee Picture")
                    {
                        Caption = 'Employee Picture';
                        Image = Picture;
                        RunObject = Page "Hr Employee Picture";
                    }
                    action("Hiring Details")
                    {
                        Caption = 'Hiring Details';
                        Image = Answers;
                        Promoted = true;
                        PromotedCategory = "Report";
                     //   RunObject = Page 52017787;
                        Visible = false;
                    }
                    action("Employee Disciplinary Cases")
                    {
                        Caption = 'Employee Disciplinary Cases';
                        Image = Components;
                        Promoted = true;
                        PromotedCategory = Category6;
                    }
                    action("Committe Membership")
                    {
                        Caption = 'Committe Membership';
                        Image = Calls;
                        Promoted = true;
                        PromotedCategory = Category6;
                    }
                    action("Disability Details")
                    {
                        Caption = 'Disability Details';
                        Image = AddAction;
                        Promoted = true;
                        PromotedCategory = Category4;

                        trigger OnAction()
                        begin
                            GenSetUp.GET;

                            DisabilityInfo.RESET;
                            DisabilityInfo.SETRANGE("No.", Rec."No.");
                            IF NOT DisabilityInfo.FIND('-') THEN BEGIN

                                DisabilityInfo.INIT;
                                DisabilityInfo.Code := NoSeriesMngt.GetNextNo(GenSetUp."Medical Condition Nos", TODAY, TRUE);
                                DisabilityInfo."No." := rec."No.";
                                DisabilityInfo.Type := DisabilityInfo.Type::Staff;
                                IF NOT DisabilityInfo.GET(DisabilityInfo.Code) THEN
                                    DisabilityInfo.INSERT(TRUE);

                            END;

                            DisabilityInfo.RESET;
                            DisabilityInfo.SETRANGE("No.", Rec."No.");
                            IF DisabilityInfo.FIND('-') THEN BEGIN
                                DisabilityInfoPage.SETTABLEVIEW(DisabilityInfo);
                                DisabilityInfoPage.SETRECORD(DisabilityInfo);
                                DisabilityInfoPage.RUN
                            END;
                        end;
                    } 
                }*///todo
            }
        }
    }

    trigger OnAfterGetRecord()
    begin

        Rec.SETRANGE("No.");
        DAge := '';
        DService := '';
        DPension := '';
        DMedical := '';

        //Recalculate Important Dates
        IF (Rec."Date Of Leaving" = 0D) THEN BEGIN
            IF (Rec."Date Of Birth" <> 0D) THEN
                DAge := Dates.DetermineAge(Rec."Date Of Birth", TODAY);
            IF (Rec."Date Of Join" <> 0D) THEN
                DService := Dates.DetermineAge(Rec."Date Of Join", TODAY);
            IF (Rec."Pension Scheme Join" <> 0D) THEN
                DPension := Dates.DetermineAge(Rec."Pension Scheme Join", TODAY);
            IF (REC."Medical Scheme Join" <> 0D) THEN
                DMedical := Dates.DetermineAge(Rec."Medical Scheme Join", TODAY);
            //MODIFY;
        END ELSE BEGIN
            IF (Rec."Date Of Birth" <> 0D) THEN
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Rec."Date Of Leaving");
            IF (Rec."Date Of Join" <> 0D) THEN
                DService := Dates.DetermineAge(Rec."Date Of Join", REC."Date Of Leaving");
            IF (Rec."Pension Scheme Join" <> 0D) THEN
                DPension := Dates.DetermineAge(rEC."Pension Scheme Join", Rec."Date Of Leaving");
            IF (Rec."Medical Scheme Join" <> 0D) THEN
                DMedical := Dates.DetermineAge(Rec."Medical Scheme Join", Rec."Date Of Leaving");
            //MODIFY;
        END;
    end;

    trigger OnInit()
    begin
        "Disability GradeEditable" := TRUE;
        "Disabling DetailsEditable" := TRUE;
    end;

    trigger OnNewRecord(BelowxRec: Boolean)
    begin

        //RESET;
        "gOpt Active" := "gOpt Active"::All;
        //MESSAGE('All employee information must be completed.')
    end;

    trigger OnOpenPage()
    begin

        "gOpt Active" := "gOpt Active"::Active;
        //SETCURRENTKEY("Termination Category");
        //"Filter Employees"(0);
        DAge := '';
        DService := '';
        DPension := '';
        DMedical := '';

        //Recalculate Important Dates
        IF (Rec."Date Of Leaving" = 0D) THEN BEGIN
            IF (Rec."Date Of Birth" <> 0D) THEN
                DAge := Dates.DetermineAge(Rec."Date Of Birth", TODAY);
            IF (Rec."Date Of Join" <> 0D) THEN
                DService := Dates.DetermineAge(Rec."Date Of Join", TODAY);
            IF (Rec."Pension Scheme Join" <> 0D) THEN
                DPension := Dates.DetermineAge(Rec."Pension Scheme Join", TODAY);
            IF (Rec."Medical Scheme Join" <> 0D) THEN
                DMedical := Dates.DetermineAge(rEC."Medical Scheme Join", TODAY);
            //MODIFY;
        END ELSE BEGIN
            IF (Rec."Date Of Birth" <> 0D) THEN
                DAge := Dates.DetermineAge(Rec."Date Of Birth", Rec."Date Of Leaving");
            IF (Rec."Date Of Join" <> 0D) THEN
                DService := Dates.DetermineAge(Rec."Date Of Join", Rec."Date Of Leaving");
            IF (Rec."Pension Scheme Join" <> 0D) THEN
                DPension := Dates.DetermineAge(rEC."Pension Scheme Join", Rec."Date Of Leaving");
            IF (Rec."Medical Scheme Join" <> 0D) THEN
                DMedical := Dates.DetermineAge(Rec."Medical Scheme Join", Rec."Date Of Leaving");
            //MODIFY;
        END;
    end;

    var
        Mail: Codeunit 397;
        PictureExists: Boolean;
        CheckList: Codeunit "HR CheckList";
        ACheckListTable: Record "HR Appointment Checklist";
        SICNumbersList: Codeunit "HR SIC Numbers";
        Dates: Codeunit "HR Dates";
        "gOpt Active": Option Active,Archive,All;
        D: Date;
        DAge: Text[100];
        DService: Text[100];
        Text19004462: Label 'Union Worker?';
        Text19012299: Label 'Per Week';
        DPension: Text[100];
        DMedical: Text[100];
        
        "Disabling DetailsEditable": Boolean;
        
        "Disability GradeEditable": Boolean;
        HREmp: Record "HR Employee";
        GenSetUp: Record "General Set-Up";
        DisabilityInfo: Record "Disability Information";
        DisabilityInfoPage: Page "Disability Information";
        NoSeriesMngt: Codeunit "No. Series";

    procedure "Filter Employees"(Type: Option Active,Archive,All)
    begin
        IF Type = Type::Active THEN BEGIN
            Rec.RESET;
            Rec.SETFILTER("Termination Category", '=%1', Rec."Termination Category"::" ");
        END
        ELSE
            IF Type = Type::Archive THEN BEGIN
                Rec.RESET;
                Rec.SETFILTER("Termination Category", '>%1', Rec."Termination Category"::" ");
            END
            ELSE
                IF Type = Type::All THEN
                    Rec.RESET;

        CurrPage.UPDATE(FALSE);
        Rec.FILTERGROUP(20);
    end;

    local procedure ActivegOptActiveOnPush()
    begin
        "Filter Employees"(0); //Active Employees
    end;

    local procedure ArchivegOptActiveOnPush()
    begin
        "Filter Employees"(1); //Archived Employees
    end;

    local procedure AllgOptActiveOnPush()
    begin
        "Filter Employees"(2); //  Show All Employees
    end;

    local procedure ActivegOptActiveOnValidate()
    begin
        ActivegOptActiveOnPush;
    end;

    local procedure ArchivegOptActiveOnValidate()
    begin
        ArchivegOptActiveOnPush;
    end;

    local procedure AllgOptActiveOnValidate()
    begin
        AllgOptActiveOnPush;
    end;
}

