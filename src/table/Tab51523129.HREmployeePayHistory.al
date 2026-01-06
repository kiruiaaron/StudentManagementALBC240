
table 51523129 "HR Employee Pay History"
{

    fields
    {
        field(1; "Employee No."; Code[20])
        {
            TableRelation = "HR Employee"."No.";

            trigger OnValidate()
            begin
                OK := Employee.GET("Employee No.");
                IF OK THEN BEGIN
                    "Job Title" := Employee.Position;
                    Department := Employee."Department Code";
                    "Employee First Name" := Employee."Known As";
                    "Employee Last Name" := Employee."Last Name";
                END;
            end;
        }
        field(2; "From Date"; Date)
        {
        }
        field(3; Pay; Decimal)
        {

            trigger OnValidate()
            begin
                IF (Pay <> xRec.Pay) THEN BEGIN
                    CareerEvent.SetMessage('Payment Amount Changed');
                    CareerEvent.RUNMODAL;
                    OK := CareerEvent.ReturnResult;
                    IF OK THEN BEGIN
                        CareerHistory.INIT;
                        CareerHistory."Employee No." := "Employee No.";
                        CareerHistory."Date Of Event" := "From Date";
                        CareerHistory."Career Event" := 'Payment Amount Changed';
                        CareerHistory.Pay := Pay;
                        CareerHistory."Pay Period" := "Pay Period";
                        CareerHistory.INSERT;
                    END;
                END;
            end;
        }
        field(4; Currency; Code[10])
        {
            TableRelation = "Currency Exchange Rate"."Currency Code";

            trigger OnValidate()
            begin
                CurrencyExchangeRates.GET(Currency, WORKDATE);
                IF (CurrencyExchangeRates."Exchange Rate Amount" = 0) THEN
                    MESSAGE('Division By 0. Enter values into the Currency Exchange Rate Table (Setup).');
                "Foreign Currency - Pay" := Pay / CurrencyExchangeRates."Exchange Rate Amount";
            end;
        }
        field(5; "Pay Basis"; Option)
        {
            OptionMembers = "Per Annum","Per Month","Per Week","Per Day","Per Hour","Per Shift";
        }
        field(6; "Pay Period"; Option)
        {
            OptionMembers = Weekly,"2 Weekly","4 Weekly",Monthly;
        }
        field(7; "Contracted Hours"; Decimal)
        {
        }
        field(8; Bonus; Decimal)
        {
        }
        field(9; "Reason For Bonus"; Text[60])
        {
        }
        field(10; "Allow Overtime"; Option)
        {
            OptionMembers = Yes,No;
        }
        field(11; "Annual Pay"; Decimal)
        {
        }
        field(12; "Pay Per Period"; Decimal)
        {
        }
        field(13; "Hourly Rate"; Decimal)
        {
        }
        field(14; "Time and a Half"; Decimal)
        {
        }
        field(15; "Double Time"; Decimal)
        {
        }
        field(16; "Foreign Currency - Pay"; Decimal)
        {
        }
        field(17; "Job Title"; Text[30])
        {
        }
        field(18; Department; Code[10])
        {
        }
        field(19; "Employee First Name"; Text[80])
        {
            CalcFormula = Lookup("HR Employee"."Known As" WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(20; "Employee Last Name"; Text[30])
        {
            CalcFormula = Lookup("HR Employee"."Last Name" WHERE("No." = FIELD("Employee No.")));
            FieldClass = FlowField;
        }
        field(21; EndDate; Text[8])
        {
        }
        field(22; Comment; Boolean)
        {
            CalcFormula = Exist("HR Human Resource Comments" WHERE("Table Name" = CONST("Pay History"),
                                                                    "No." = FIELD("Employee No."),
                                                                    "Key Date" = FIELD("From Date")));
            Editable = false;
            FieldClass = FlowField;
        }
    }

    keys
    {
        key(Key1; "Employee No.", "From Date")
        {
        }
    }

    fieldgroups
    {
    }

    trigger OnInsert()
    begin

        OK := Employee.GET("Employee No.");
        IF OK THEN BEGIN
            "Employee First Name" := Employee."Known As";
            "Employee Last Name" := Employee."Last Name";
        END;
    end;

    var
        CompanyPayPeriods: Record "HR Company Pay Periods";
        Number: Integer;
        PayPeriod: Integer;
        CurrencyExchangeRates: Record 330;
        CareerEvent: Page "HR Career Event Option Box";
        CareerHistory: Record "HR Career History";
        OK: Boolean;
        Employee: Record "HR Employee";

    procedure AnnualPay()
    begin
        CompanyPayPeriods.FIND('-');
        Number := "Pay Basis";
        CASE Number OF
            0:
                "Annual Pay" := Pay;
            1:
                "Annual Pay" := Pay * 12;
            2:
                "Annual Pay" := Pay * CompanyPayPeriods.Weekly;
            3:
                "Annual Pay" := Pay * CompanyPayPeriods."Working Days Per Year";
            4:
                "Annual Pay" := Pay * "Contracted Hours" * CompanyPayPeriods.Weekly;
            5:
                "Annual Pay" := Pay;
            ELSE
                "Annual Pay" := 0;
        END;
    end;

    procedure PayPerPeriod()
    begin
        CompanyPayPeriods.FIND('-');
        Number := "Pay Basis";
        PayPeriod := "Pay Period";
        IF Number = 0 THEN BEGIN
            IF ((CompanyPayPeriods.Weekly = 0) OR (CompanyPayPeriods."2 Weekly" = 0) OR (CompanyPayPeriods."4 Weekly" = 0)) THEN
                MESSAGE('Division By 0. Enter values into the Company Pay Period Table (Setup).');
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := "Annual Pay" / CompanyPayPeriods.Weekly;
                1:
                    "Pay Per Period" := "Annual Pay" / CompanyPayPeriods."2 Weekly";
                2:
                    "Pay Per Period" := "Annual Pay" / CompanyPayPeriods."4 Weekly";
                3:
                    "Pay Per Period" := "Annual Pay" / 12;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE IF Number = 1 THEN BEGIN
            IF (CompanyPayPeriods.Weekly = 0) THEN
                MESSAGE('Division By 0. Enter values into the Company Pay Period Table (Setup).');
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := (Pay * 12) / CompanyPayPeriods.Weekly;
                1:
                    "Pay Per Period" := (Pay * 24) / CompanyPayPeriods.Weekly;
                2:
                    "Pay Per Period" := (Pay * 48) / CompanyPayPeriods.Weekly;
                3:
                    "Pay Per Period" := Pay;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE IF Number = 2 THEN BEGIN
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := Pay;
                1:
                    "Pay Per Period" := Pay * 2;
                2:
                    "Pay Per Period" := Pay * 4;
                3:
                    "Pay Per Period" := (Pay * CompanyPayPeriods.Weekly) / 12;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE IF Number = 3 THEN BEGIN
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := Pay * 5;
                1:
                    "Pay Per Period" := Pay * 10;
                2:
                    "Pay Per Period" := Pay * 20;
                3:
                    "Pay Per Period" := ((Pay * 5) * CompanyPayPeriods.Weekly) / 12;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE IF Number = 4 THEN BEGIN
            HourlyRate();
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := "Hourly Rate" * "Contracted Hours";
                1:
                    "Pay Per Period" := "Hourly Rate" * "Contracted Hours" * 2;
                2:
                    "Pay Per Period" := "Hourly Rate" * "Contracted Hours" * 4;
                3:
                    "Pay Per Period" := (("Hourly Rate" * "Contracted Hours") * CompanyPayPeriods.Weekly) / 12;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE IF Number = 5 THEN BEGIN
            CASE PayPeriod OF
                0:
                    "Pay Per Period" := Pay;
                1:
                    "Pay Per Period" := Pay;
                2:
                    "Pay Per Period" := Pay;
                3:
                    "Pay Per Period" := Pay;
                ELSE
                    "Pay Per Period" := 0;
            END;
        END ELSE
            "Pay Period" := 0;
    end;

    procedure HourlyRate()
    begin
        CompanyPayPeriods.FIND('-');
        Number := "Pay Basis";
        IF (CompanyPayPeriods."Working Days Per Year" = 0) THEN
            MESSAGE('Division By 0. Enter values into the Company Pay Period Table (Setup).');
        IF ("Contracted Hours" = 0) THEN
            MESSAGE('Division By 0. Enter the amount of contracted hours!');
        CASE Number OF
            0:
                "Hourly Rate" := ("Annual Pay" / CompanyPayPeriods."Working Days Per Year") / ("Contracted Hours" / 5);
            1:
                "Hourly Rate" := (Pay * 12 / CompanyPayPeriods.Weekly) / "Contracted Hours";
            2:
                "Hourly Rate" := Pay / "Contracted Hours";
            3:
                "Hourly Rate" := Pay / CompanyPayPeriods."Working Hours Per Day";
            4:
                "Hourly Rate" := Pay;
            5:
                "Hourly Rate" := Pay / CompanyPayPeriods."Working Hours Per Day";
            ELSE
                "Hourly Rate" := 0;
        END;

        "Time and a Half" := "Hourly Rate" * 1.5;
        "Double Time" := "Hourly Rate" * 2;
        CurrentPayDetails;
    end;

    procedure CurrentPayDetails()
    begin
        Employee.SETFILTER("No.", "Employee No.");
        OK := Employee.FIND('-');
        IF OK THEN BEGIN
            Employee."Pay Period" := "Pay Period";
            Employee."Pay Per Period" := "Pay Per Period";
            Employee."Contracted Hours" := "Contracted Hours";
            Employee."Per Annum" := "Annual Pay";
            Employee."Allow Overtime" := "Allow Overtime";
            Employee.MODIFY;
        END;
    end;
}

