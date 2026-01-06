page 51523344 "KUCCPS Data-Archived"
{
    DeleteAllowed = false;
    InsertAllowed = false;
    ModifyAllowed = false;
    PageType = Card;
    ApplicationArea = All;
    SourceTable = "KUCCPS Data";
    SourceTableView = WHERE(Archive = FILTER(true));

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code)
                {
                }
                field(Desciption; Rec.Desciption)
                {
                    MultiLine = true;
                }
                field(Date; Rec.Date)
                {
                }
                field("User ID"; Rec."User ID")
                {
                }
                field(Archive; Rec.Archive)
                {
                }
            }
            part("KUCCPS Data Lines"; "KUCCPS Data Lines")
            {
                SubPageLink = Code = FIELD(Code);
            }
        }
    }

    actions
    {
    }

    var
        //todo   ImportKUCCPSData: XMLport "51523014";
        AppFormHeader: Record "Application Form Header";
        AppAdmHeader: Record "Admission Form Header";
        KUCCPSDataLines: Record "KUCCPS Data Lines";
        GenSetup: Record "General Set-Up";
        AppSetup: Record "Application Setup";
        NoSeriesMngt: Codeunit "No. Series";
}

