

report 51523141 "Admission Update"
{
    DefaultLayout = RDLC;
    RDLCLayout = './src/reportLayouts/Admission Update.rdlc';

    dataset
    {
        dataitem("Course Registration"; "Course Registration")
        {
            RequestFilterFields = Semester, "Intake Code";
            column(ProgCode; "Course Registration".Programme)
            {
            }
            column(ProgDesc; ProgDesc)
            {
            }
            column(ProgTotalApplied; ProgTotalApplied)
            {
            }
            column(ProgTotalAdmitted; ProgTotalAdmitted)
            {
            }
            column(ProgGAppVsBudg; GAppVsBudg)
            {
            }
            column(ProgGAdmVsBudg; GAdmVsBudg)
            {
            }
            column(ProgGMatriculated; GMatriculated)
            {
            }
            column(ProgPT; ProgPT)
            {
            }
            column(ProgFT; ProgFT)
            {
            }
            column(ProgWK; ProgWK)
            {
            }
            column(ProgDL; ProgDL)
            {
            }
            column(ProgGSB; GSB)
            {
            }
            column(ProgMale; ProgMale)
            {
            }
            column(ProgFemale; ProgFemale)
            {
            }
            column(GCampus_; "Course Registration".Campus)
            {
            }

            trigger OnAfterGetRecord()
            begin
                //IF Programmes.GET("Course Registration".Programme) THEN BEGIN
                ProgFT := 0;
                ProgPT := 0;
                ProgFemale := 0;
                ProgMale := 0;
                ProgWK := 0;
                ProgDL := 0;
                ProgTotalApplied := 0;
                ProgTotalAdmitted := 0;

                IF GFilterByGovt THEN BEGIN
                    IF GCust.GET("Course Registration"."Student No.") THEN;
                    /* IF NOT GCust."Government Sponsered?" THEN
                        CurrReport.SKIP; *///TODO
                END;

                IF GFilterByRegular THEN BEGIN
                    IF GCust.GET("Course Registration"."Student No.") THEN;
                    /*  IF GCust."Government Sponsered?" THEN
                         CurrReport.SKIP; *///TODO
                END;


                Programmes.RESET;
                Programmes.SETRANGE(Code, "Course Registration".Programme);
                Programmes.SETFILTER("Intake Filter", "Course Registration".GETFILTER("Intake Code"));
                Programmes.SETFILTER("Campus Filter", "Course Registration".Campus);
                Programmes.SETFILTER("Semester Filter", "Course Registration".Semester);
                IF Programmes.FIND('-') THEN BEGIN
                    Programmes.CALCFIELDS("Registered Full Time", "Registered Part Time", "Female Applicants", "Male Applicants", "Registered Weekend", "Registered DL", "Total Applied", "Total Admitted");
                    //,"Total Applied","Total Admitted");

                    //ProgCode:=Programmes.Code;
                    ProgDesc := Programmes.Description;
                    ProgFT := Programmes."Registered Full Time";
                    ProgPT := Programmes."Registered Part Time";
                    ProgFemale := Programmes."Female Applicants";
                    ProgMale := Programmes."Male Applicants";
                    ProgWK := Programmes."Registered Weekend";
                    ProgDL := Programmes."Registered DL";
                    ProgTotalApplied := Programmes."Total Applied";
                    ProgTotalAdmitted := Programmes."Total Admitted";
                END;
            end;

            trigger OnPreDataItem()
            begin
                IF (GFilterByGovt AND GFilterByRegular) THEN
                    ERROR('Both Filters can not be applied at same time.');
            end;
        }
    }

    requestpage
    {

        layout
        {
            area(content)
            {
                field("Government Sponsored ?"; GFilterByGovt)
                {
                }
                field(Regular; GFilterByRegular)
                {
                }
            }
        }

        actions
        {
        }
    }

    labels
    {
    }

    trigger OnInitReport()
    begin
        GFilterByGovt := FALSE;
        GFilterByRegular := FALSE;
    end;

    var
        GAppVsBudg: Decimal;
        GAdmVsBudg: Decimal;
        GMatriculated: Decimal;
        GCampus: Code[30];
        GSB: Integer;
        GDimenision: Record "Dimension Value";
        GGSetup: Record 98;
        Programmes: Record Programme;
        ProgCode: Code[30];
        ProgDesc: Text;
        ProgTotalApplied: Integer;
        ProgTotalAdmitted: Integer;
        ProgPT: Integer;
        ProgFT: Integer;
        ProgWK: Integer;
        ProgFemale: Integer;
        ProgMale: Integer;
        ProgDL: Integer;
        GCust: Record Customer;
        GFilterByGovt: Boolean;
        GFilterByRegular: Boolean;
}

