

codeunit 51523012 "QualitativeGoals-Indent"
{

    trigger OnRun()
    begin
        IF NOT
           CONFIRM(
             Text000 +
             Text001 +
             Text002 +
             Text003, TRUE)
        THEN
            EXIT;

        Indent;
    end;

    var
        Text000: Label 'This function updates the indentation of all the Qualitative Goals. ';
        Text001: Label 'All qualitative goals between a Begin-Total and the matching End-Total are indented one level. ';
        Text002: Label 'The Totaling for each End-total is also updated.';
        Text003: Label '\\Do you want to indent the qualitative goals?';
        Text004: Label 'Indenting the Qualitative Goals #1##########';
        Text005: Label 'End-Total %1 is missing a matching Begin-Total.';
        QualitativeGoals: Record "Qualitative Goals Setup";
        Window: Dialog;
        AccNo: array[10] of Code[20];
        i: Integer;

    procedure Indent()
    begin
        Window.OPEN(Text004);

        WITH QualitativeGoals DO
            IF FIND('-') THEN
                REPEAT
                    Window.UPDATE(1, Description);

                    IF "Heading Type" = "Heading Type"::"End-Total" THEN BEGIN
                        IF i < 1 THEN
                            ERROR(
                              Text005,
                              Code);
                        Totaling := AccNo[i] + '..' + Code;
                        i := i - 1;
                    END;

                    Indentation := i;
                    MODIFY;

                    IF "Heading Type" = "Heading Type"::"Begin-Total" THEN BEGIN
                        i := i + 1;
                        AccNo[i] := Code;
                    END;
                UNTIL NEXT = 0;

        Window.CLOSE;
    end;
}

