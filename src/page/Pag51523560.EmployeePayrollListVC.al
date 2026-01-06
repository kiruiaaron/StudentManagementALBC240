

page 51523560 "Employee Payroll ListVC"
{
    CardPageID = "Employee Salary CardVC";
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = List;
    ApplicationArea = All;
    UsageCategory = Lists;
    SourceTable = "Employee Payroll";
    SourceTableView = WHERE("HR Status"=FILTER(Normal));

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("No."; Rec."No.")
                {
                    Visible = false;
                }
                field("First Name"; Rec."First Name")
                {
                    Visible = false;
                }
                field("Middle Name"; Rec."Middle Name")
                {
                    Editable = false;
                }
                field("Last Name"; Rec."Last Name")
                {
                }
                field("Job Title"; Rec."Job Title")
                {
                    Editable = false;
                }
                field(Status; Rec.Status)
                {
                    Editable = false;
                }
                field("Basic Pay";Rec."Basic Pay")
                {
                }
            }
        }
    }

    actions
    {
    }

    trigger OnAfterGetRecord()
    begin
        // IF NOT (USERID IN ['KCAU\MILDRED','KCAU\KEN.NGANGA','KCAU\KISATO','KCAU\VTHIONGO','KCAU\JENIFFER','KCAU\DEVELOPER','KCAU\NAVSERVICE']) THEN
        //  ERROR('You are not allowed to view this page');
    end;

    trigger OnOpenPage()
    begin
        // IF NOT (USERID IN ['KCAU\MILDRED','KCAU\KEN.NGANGA','KCAU\KISATO','KCAU\VTHIONGO','KCAU\JENIFFER','KCAU\DEVELOPER','KCAU\NAVSERVICE']) THEN
        //  ERROR('You are not allowed to view this page');
    end;
}

