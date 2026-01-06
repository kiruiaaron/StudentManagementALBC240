
page 51523294 "Stage Shortlist"
{
    PageType = ListPart;
    SourceTable = "Stage Shortlist";
    SourceTableView = SORTING("Stage Score")
                      ORDER(Descending);

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field(Applicant; Rec.Applicant)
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
                field("ID No"; Rec."ID No")
                {
                }
                field(Gender; Rec.Gender)
                {
                }
                field("Stage Score"; Rec."Stage Score")
                {
                }
                field("Marital Status"; Rec."Marital Status")
                {
                }
                field(Qualified; Rec.Qualified)
                {

                    trigger OnValidate()
                    begin
                        Rec."Manual Change" := TRUE;
                        Rec.MODIFY;
                    end;
                }
                field("Manual Change"; Rec."Manual Change")
                {
                }
                field(Position; Rec.Position)
                {
                }
                field(Employ; Rec.Employ)
                {
                }
                field("Reporting Date"; Rec."Reporting Date")
                {
                }
            }
        }
    }

    actions
    {
    }

    var
        MyCount: Integer;

    procedure GetApplicantNo() AppicantNo: Code[20]
    begin
        AppicantNo := Rec.Applicant;
    end;
}

