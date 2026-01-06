report 51523725 "Import Units From Excel"
{
    ProcessingOnly = true;

    dataset
    {
        dataitem(DataItem1000000000;Integer)
        {

            trigger OnAfterGetRecord()
            begin
                SETRANGE(Number,1);
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                group(Options)
                {
                    Caption = 'Options';
                    field(ImportOption;ImportOption)
                    {
                        Caption = 'Option';
                    }
                }
            }
        }

        actions
        {
        }

        trigger OnQueryClosePage(CloseAction: Action): Boolean
        begin
            IF CloseAction = ACTION::OK THEN BEGIN
              ServerFileName := FileMgt.UploadFile(Text006,ExcelExtensionTok);
              IF ServerFileName = '' THEN
                EXIT(FALSE);

              SheetName := ExcelBuf.SelectSheetsName(ServerFileName);
              IF SheetName = '' THEN
                EXIT(FALSE);
            END;
        end;
    }

    labels
    {
    }

    trigger OnPreReport()
    var
        X: Integer;
    begin
        IF ImportOption = ImportOption::"Replace entries" THEN
          CurrentUnit.DELETEALL;

        ExcelBuf.LOCKTABLE;
        ExcelBuf.OpenBook(ServerFileName,SheetName);
        ExcelBuf.ReadSheet;
        GetLastRowandColumn;

        FOR X := 2 TO TotalRows DO
          InsertData(X);

        ExcelBuf.DELETEALL;

        MESSAGE('Import Completed.');
    end;

    var
        ImportOption: Option "Add entries","Replace entries";
        Text005: Label 'Imported from Excel ';
        ServerFileName: Text;
        SheetName: Text[250];
        FileMgt: Codeunit "File Management";
        Text006: Label 'Import Excel File';
        ExcelExtensionTok: Label '.xlsx', Locked=true;
        ExcelBuf: Record "Excel Buffer";
        Text010: Label 'Add entries,Replace entries';
        Window: Dialog;
        Text001: Label 'Do you want to create %1 %2.';
        Text003: Label 'Are you sure you want to %1 for %2 %3.';
        TotalColumns: Integer;
        TotalRows: Integer;
        CurrentUnit: Record "Curriculum Unit";

    procedure GetLastRowandColumn()
    begin
        ExcelBuf.SETRANGE("Row No.",1);
        TotalColumns := ExcelBuf.COUNT;

        ExcelBuf.RESET;
        IF ExcelBuf.FINDLAST THEN
          TotalRows := ExcelBuf."Row No.";
    end;

    procedure InsertData(RowNo: Integer)
    var
        ItemNo: Code[20];
        RecItem: Record "27";
        LMonth: Integer;
    begin
        CurrentUnit.INIT;
        EVALUATE(CurrentUnit."Semester Code",GetValueAtCell(RowNo,1));
        EVALUATE(CurrentUnit."Programme Code",GetValueAtCell(RowNo,2));
        EVALUATE(CurrentUnit."Unit Code",GetValueAtCell(RowNo,3));
        CurrentUnit.VALIDATE("Unit Code");
        EVALUATE(CurrentUnit.Level,GetValueAtCell(RowNo,4));
        EVALUATE(CurrentUnit."Full Time",GetValueAtCell(RowNo,6));
        EVALUATE(CurrentUnit."Part Time",GetValueAtCell(RowNo,7));
        EVALUATE(CurrentUnit.Weekend,GetValueAtCell(RowNo,8));
        EVALUATE(CurrentUnit."Distance Learning",GetValueAtCell(RowNo,9));
        EVALUATE(CurrentUnit."Room Type",GetValueAtCell(RowNo,10));
        EVALUATE(CurrentUnit."Slot Period (Hrs)",GetValueAtCell(RowNo,11));
        CurrentUnit.INSERT(TRUE);
    end;

    procedure GetValueAtCell(RowNo: Integer;ColNo: Integer): Text
    var
        ExcelBuf1: Record "Excel Buffer";
    begin
        ExcelBuf1.GET(RowNo,ColNo);
        EXIT(ExcelBuf1."Cell Value as Text");
    end;
}

