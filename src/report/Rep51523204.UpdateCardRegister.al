
report 51523204 "Update Card Register"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Update Card Register.rdlc';

    dataset
    {
        dataitem("Card Register"; "Card Register")
        {

            trigger OnAfterGetRecord()
            begin

                /*
                CourseRegistrationRec.SETRANGE("Student No.","Card Register"."Account Number");
                IF CourseRegistrationRec.FINDFIRST THEN
                "Card Register"."Account Sub code":=CourseRegistrationRec.Programme;
                
                ProgrammeRec.RESET;
                ProgrammeRec.SETRANGE(Code,"Account Sub code");
                IF ProgrammeRec.FINDFIRST THEN BEGIN
                  "Card Register"."Account sub Name":=ProgrammeRec.Description;
                  "Department Code":=ProgrammeRec."Exam Department";
                  DimensionValueRec.RESET;
                  DimensionValueRec.SETRANGE(Code,"Department Code");
                  IF DimensionValueRec.FINDFIRST THEN
                    "Card Register"."Department Name":=DimensionValueRec.Name;
                    //exam category
                    ExamCategoryRec.RESET;
                    ExamCategoryRec.SETRANGE(Code,ProgrammeRec."Exam Category");
                    IF ExamCategoryRec.FINDFIRST THEN BEGIN
                      ExamCategoryRec.TESTFIELD("Programe Duration");
                      CustomerRec.RESET;
                      CustomerRec.SETRANGE("No.","Card Register"."Account Number");
                      CustomerRec.SETFILTER("Date Registered",'<>%1',0D);
                      IF CustomerRec.FINDFIRST THEN BEGIN;
                        "Card Expiry Date":=CALCDATE(ExamCategoryRec."Programe Duration",CustomerRec."Date Registered");
                        Phone:= DELCHR(COPYSTR(CustomerRec."Phone No.",1,10),'=','-');
                
                        END;
                      END;
                    END;
                    */
                CustomerRec.SETRANGE("No.", "Card Register"."Account Number");
                IF CustomerRec.FINDFIRST THEN BEGIN
                    ;
                    Phone := DELCHR(COPYSTR(CustomerRec."Phone No.", 1, 10), '=', ',');
                END;

                "Card Register"."Trans Date" := TODAY;
                //"Card Register".Sync:=TRUE;
                "Card Register".MODIFY;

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

    var
        CardRegisterRec: Record "Card Register";
        CourseRegistrationRec: Record "Course Registration";
        ProgrammeRec: Record Programme;
        ExamCategoryRec: Record "Exam Category";
        DimensionValueRec: Record "Dimension Value";
        CustomerRec: Record Customer;
}

