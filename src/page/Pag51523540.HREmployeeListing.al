

page 51523540 "HR Employee Listing"
{
    DeleteAllowed = false;
    Editable = false;
    InsertAllowed = false;
    ModifyAllowed = false;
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
            }
        }
    }

    actions
    {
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

