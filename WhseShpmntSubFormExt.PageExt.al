pageextension 50147 WhseShpmntSubFormExt extends "Whse. Shipment Subform"
{
    actions
    {
        addafter("&Line")
        {
            group(Labels)
            {
                action(Print_Label)
                {
                    Caption = 'Print Label';
                    //Promoted = true;
                    //PromotedOnly = true;
                    ApplicationArea = all;

                    trigger OnAction()
                    begin
                        /*if (Rec."Lot No." > '') and (Rec."Qty. to Handle" > 0) then begin*/
                        //Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                        WhseShpmntSubformRec."Source Type":=Rec."Source Type";
                        WhseShpmntSubformRec."No.":=Rec."No.";
                        WhseShpmntSubformRec."Line No.":=Rec."Line No.";
                        WhseShpmntSubformRec.SetRecFilter();
                        Report.Run(50144, true, false, WhseShpmntSubformRec);
                    //end
                    //else begin
                    //    Message('We cannot print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
                    //end;
                    end;
                }
            }
        }
    }
    //  trigger OnAfterGetCurrRecord()
    //begin
    //    if (Rec."Lot No." > '') and (Rec."Qty. to Handle" > 0)
    //    then
    //        Message('We can print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0))
    //    else
    //        Message('We cannot print a label - Lot No. ' + Rec."Lot No." + ', Qty. to Handle ' + Format(Rec."Qty. to Handle", 0, 0));
    //end;
    var WhseShpmntSubformRec: Record "Warehouse Shipment Line" temporary;
    JustPrintedThis: Text[1024];
    PrintThis: Text[1024];
    MyPrint: Boolean;
}
