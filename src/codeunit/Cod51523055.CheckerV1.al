

codeunit 51523055 "Checker V1"
{
    // //


    trigger OnRun()
    begin
    end;

    var
        ImprestHeaderRec: Record "Imprest Header";

    procedure UpdateImprestHeaderRec(var ImprestSurrenderHeaderR: Record 51523017)
    begin
        WITH ImprestSurrenderHeaderR DO BEGIN
            ImprestHeaderRec.RESET;
            ImprestHeaderRec.SETRANGE("No.", "Imprest Issue Doc. No");
            IF ImprestHeaderRec.FINDFIRST THEN BEGIN
                ImprestHeaderRec."Surrender Status" := ImprestHeaderRec."Surrender Status"::PendingPost;
                ImprestHeaderRec.MODIFY();
            END;

        END;
    end;
}

