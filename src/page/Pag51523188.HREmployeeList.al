page 51523188 "HR Employee List"
{
    CardPageID = Employee;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "HR Employee";

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                }
                field("First Name"; Rec."First Name")
                {
                }
                field("Middle Name"; Rec."Middle Name")
                {
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("Job Grade"; Rec."Job Grade")
                {
                }
                field(Initials; Rec.Initials)
                {
                }
                field("ID Number"; Rec."ID Number")
                {
                }
                field("Date Of Birth"; Rec."Date Of Birth")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                }
                field("Department Code"; Rec."Department Code")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field("Contract Type"; Rec."Contract Type")
                {
                }
                field("Date Of Join"; Rec."Date Of Join")
                {
                }
                field(Lecturer; Rec.Lecturer)
                {
                }
                field("Can Assign Project Marks"; Rec."Can Assign Project Marks")
                {
                }
                field(Campus; Rec.Campus)
                {
                }
                field("Employee Supervisor ID"; Rec."Employee Supervisor ID")
                {
                }
            }
        }
    }

    actions
    {
        area(navigation)
        {
            group("Employee Info")
            {
                Caption = 'Employee Info';
                group("&Print")
                {
                    Caption = '&Print';
                    Image = AnalysisView;
                    action("ID No")
                    {
                        Caption = 'ID No';
                        Image = PrintReport;
                        Promoted = true;
                        PromotedCategory = Category4;
                    }
                }
                group("&Employee")
                {
                    Caption = '&Employee';
                    Image = HumanResources;
                    action("Employee List (All Employees)")
                    {
                    }
                    action("Next of Kin")
                    {
                        Caption = 'Next of Kin';
                        Image = Relatives;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "HR Employees Kin";
                        RunPageLink = "Employee Code" = FIELD("No.");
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
                    action("Employment History")
                    {
                        Caption = 'Employment History';
                        Image = History;
                        Promoted = true;
                        PromotedCategory = Category6;
                        RunObject = Page "Employment History";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    // separator()
                    // {
                    // }//todo
                    action(Qualifications)
                    {
                        Caption = 'Qualifications';
                        Image = QualificationOverview;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "Emp Qualification";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action(Responsibilities)
                    {
                        Caption = 'Responsibilities';
                        Image = ResourceSkills;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "Employee Responsibilities";
                        RunPageLink = "No." = FIELD("No.");
                    }
                    action("Appointment Checklist")
                    {
                        Caption = 'Appointment Checklist';
                        Image = CheckList;
                        Promoted = true;
                        PromotedCategory = Process;
                        RunObject = Page "Employee Appointment Checklist";
                    }
                    // separator()
                    // {
                    // }//todo
                    action("Employment Equity")
                    {
                        Caption = 'Employment Equity';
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
                        RunObject = Page 540;
                        RunPageLink = "Table ID" = CONST(5200), "No." = FIELD("No.");
                    }
                    action("Employee Picture")
                    {
                        Caption = 'Employee Picture';
                        Image = Picture;
                        RunObject = Page "Hr Employee Picture";
                    }
                    // separator()
                    // {
                    // }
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
                                DisabilityInfo."No." := Rec."No.";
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
                }
            }
        }
    }

    var
        Mail: Codeunit 397;
        PictureExists: Boolean;
        CheckList: Codeunit "HR CheckList";
        ACheckListTable: Record "HR Appointment Checklist";
        SICNumbersList: Codeunit "HR SIC Numbers";
        DepCode: Code[10];
        OfficeCode: Code[10];
        Text19004462: Label 'Union Worker?';
        Text19012299: Label 'Per Week';
        HREmp: Record "HR Employee";
        GenSetUp: Record "General Set-Up";
        DisabilityInfo: Record "Disability Information";
        DisabilityInfoPage: Page "Disability Information";
        NoSeriesMngt: Codeunit "No. Series";

    local procedure SetNewFilter()
    begin
    end;
}

