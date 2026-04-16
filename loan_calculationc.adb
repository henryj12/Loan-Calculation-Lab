with Ada.Text_IO; use Ada.Text_IO;
with Ada.Float_Text_IO; use Ada.Float_Text_IO;
with Ada.Numerics.Elementary_Functions; use Ada.Numerics.Elementary_Functions;
procedure loan_calculationc is
   package IntIO is new Ada.Text_IO.Integer_IO(integer);
   use IntIO;

      initial_balance: Float;
      current_balance: Float;
      payment_length: Float;
      month: Integer;
      Towards_Loan: Float;
      new_balance: Float;
      interest: Float;
      interest_rate: Float;
      interest_month: Float;
      payment: Float;
      N: Float;
      tot_int:Float:=0.0;
      payment2: Integer;
begin
  --takes the input
   get(initial_balance);
   New_Line;
   get(payment_length);
   New_Line;
   get(interest_rate);
   New_Line;
   current_balance:= initial_balance;
   N:=Float(payment_length)*12.0;
   interest_month := (interest_rate/100.0)/12.0;
   current_balance := initial_balance;
   month:=1;
   --header
   put("       ");put(" Month |"); Put("Balance |");put("     payment |");put("Interest |");put("Towards Loan |");put("New Balance |"); New_Line;
   while Integer(current_balance) >0 loop

      --the payment calculation
      payment:=((interest_month*(1.0+interest_month)**N/(((1.0+interest_month)**N)-1.0))*(current_balance));

      interest:=current_balance*interest_month;
      payment2:=Integer(payment);
      put(month);
      put(Integer(current_balance)); put("  ");Put(payment2);

      tot_int:=tot_int+interest;
      Towards_Loan:= payment-interest;
      new_balance:=current_balance-Towards_Loan;

      --outputs
      put(Integer(interest));
      put(Integer(Towards_Loan));
      put(integer(new_balance));New_Line;
      month:=month+1;
      N:=N-1.0;
      current_balance:= new_balance;

  end loop;
     put("Total Interest: "); put("$"); Put(tot_int, Aft => 2, Exp =>0);

  end loan_calculationc;

