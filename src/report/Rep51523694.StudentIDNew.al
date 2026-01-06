
report 51523694 "Student ID_New"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Student ID_New.rdlc';

    dataset
    {
        dataitem(Customer; Customer)
        {
            DataItemTableView = WHERE("Customer Type" = FILTER(Student));
            column(studNo; Customer."No.")
            {
            }
            column(StudName; Customer.Name)
            {
            }
            column(cardExpiry; Customer."Phone No.")
            {
            }
            // column(Cust_ID; Cust."ID No")
            // {
            // }//TODO
            // column(Genders; FORMAT(Customer.Gender))
            // {
            // }//TODO
            // column(Cust_Picture; Customer.Picture)
            // {
            // }//TODO
            column(CompInfo_Picture; CompInfo.Picture)
            {
            }
            column(progdesc; Prog.Description)
            {
            }
            column(ProvostSignature; Customer.Image)
            {
            }
            column(Logo; Customer."Bar Code")
            {
            }
            column(Contacts1; CompInfo.Address + '-' + CompInfo."Post Code" + ', ' + CompInfo.City + '. Tel: ' + CompInfo."Phone No.")
            {
            }
            column(RegDate; Customer."Date Registered")
            {
            }
            column(BarcodeNo; Customer."Application No")
            {
            }
            column(StudentSignature; UPPERCASE(Customer.Name))
            {
            }
            column(BarcodePic; Customer."Bar Code")
            {
            }
            column(InstName; InstName)
            {
            }
            column(GlobalDimension2Code_Customer; Customer."Global Dimension 2 Code")
            {
            }
            // column(IDNo_Customer; Customer."ID No")
            // {
            // }//TODO
            column(SchoolName; SchoolName)
            {
            }

            trigger OnAfterGetRecord()
            begin

                // cduBarcodeMgt.EncodeCode128('12345545',1,FALSE,recTempBlob);
                //TODO cduBarcodeMgt.EncodeCode128(Customer."No.", 1, FALSE, recTempBlob);
                // cduBarcodeMgt.EncodeCode39(Customer."No.",1,FALSE,FALSE,recTempBlob);
                // cduBarcodeMgt.EncodeEAN13(Customer."No.",1,FALSE,recTempBlob);
                //cduBarcodeMgt.EncodeEAN8(Customer."No.",1,FALSE,recTempBlob);
                //TODO Customer."Bar Code" := recTempBlob.Blob;
                Customer.MODIFY;



                //CardExpiry:=Cust."ID Card Expiry Year";
                CALCFIELDS(Customer."Bar Code");

                courseReg.RESET;
                courseReg.SETRANGE(courseReg."Student No.", Customer."No.");
                courseReg.SETFILTER(courseReg.Programme, '<>%1', '');
                IF courseReg.FIND('+') THEN BEGIN
                    Prog.RESET;
                    Prog.SETRANGE(Prog.Code, courseReg.Programme);
                    IF Prog.FIND('-') THEN BEGIN
                    END;
                END ELSE BEGIN
                    Prog.GET(courseReg.Programme);
                END;
            end;
        }
    }

    requestpage
    {

        layout
        {
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnPreReport()
    begin
        CompInfo.GET;
        CompInfo.CALCFIELDS(CompInfo.Picture);
        CompInfo.CALCFIELDS(Picture);
    end;

    var
        Cust: Record Customer;
        Prog: Record Programme;
        Stages: Record "Programme Stages";
        RFound: Boolean;
        UDesc: Text[200];
        Units: Record "Units/Subjects.";
        CompInfo: Record 79;
        LevelCaptionLbl: Label 'Level';
        ProgrammeCaptionLbl: Label 'Programme';
        NamesCaptionLbl: Label 'Names';
        Signature_CaptionLbl: Label 'Signature:';
        STUDENT_ID_CARDCaptionLbl: Label 'STUDENT ID CARD';
        CardExpiry: Integer;
        No: Code[20];
        courseReg: Record "Course Registration";
        genset: Record "General Set-Up";
        //TODO recTempBlob: Record 99008535 temporary;
        cduBarcodeMgt: Codeunit 51523057;
        InstName: Text[50];
        DimVal: Record "Dimension Value";
        DimRec: Record "Dimension Value";
        SchoolName: Text[100];
}

