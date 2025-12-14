function [st_signed st_unsigned] = val_2_bin(val,nfl,fl)
    %%nfl = non-fraction-length
    %%fl = fraction-length
    
    disp(['For the given number:  ', num2str(val), ' in FXP (', num2str(nfl,32), ',', num2str(fl,32),    ')  ------->' ])
    disp(['resolution is:  ', num2str(2^-fl,32) ]);
    
    
    qs=quantizer('fixed', [(nfl+fl) fl]); 
    [as,bs]=range(qs);
    st_signed = num2bin(qs,val);
    disp(['signed range is:  ', num2str(as,32), ' to  ', num2str(bs,32) ]);
    disp(['signed binary string is:  ', st_signed]);
    disp('--------------------------')

    if(val<0)
        st_unsigned = 'NOT_VALID';
        disp(['unsigned binary string is:  ', st_unsigned]);
    end
    
    if(val>=0)
    qu=quantizer('ufixed', [(nfl+fl) fl]); 
    [au,bu]=range(qu);
    st_unsigned = num2bin(qu,val);
    disp(['unsigned range is:  ', num2str(au,32), ' to  ', num2str(bu,32) ]);
    disp(['unsigned binary string is:  ', st_unsigned]);
    end
    disp('-------------------------------------------------------------')
 return