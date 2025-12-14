function [val_signed val_unsigned] = bin_2_val(st,nfl,fl)
    %%nfl = non-fraction-length
    %%fl = fraction-length
    if((nfl+fl)~= length(st))
        disp('error');
        val_signed = 0;
        val_unsigned = 0;
        return;
    end

    disp(['For the given number:  ', st, ' in FXP (', num2str(nfl,32), ',', num2str(fl,32),    ')  ------->' ])
    disp(['resolution is:  ', num2str(2^-fl,32) ]);

    qs=quantizer('fixed', [(nfl+fl) fl]);
    [as,bs]=range(qs);
    val_signed = bin2num(qs,st);
    disp(['signed range is:  ', num2str(as,32), ' to  ', num2str(bs,32) ]);
    disp(['signed value is:  ', num2str(val_signed,32)]);
    
    qu=quantizer('ufixed', [(nfl+fl) fl]); 
    [au,bu]=range(qu);
    val_unsigned = bin2num(qu,st);
    disp(['unsigned range is:  ', num2str(au,32), ' to  ', num2str(bu,32) ]);
    disp(['unsigned value is:  ', num2str(val_unsigned,32)]);
    disp('-------------------------------------------------------------');
    return
return