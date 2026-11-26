%
% AllBinary Open License Version 1
% Copyright (c) 2011 AllBinary
% 
% By agreeing to this license you and any business entity you represent are
% legally bound to the AllBinary Open License Version 1 legal agreement.
% 
% You may obtain the AllBinary Open License Version 1 legal agreement from
% AllBinary or the root directory of AllBinary's AllBinary Platform repository.
% 
% Created By: Travis Berthelot
%  
% Generated Code Do Not Modify
% package org.allbinary.business.user.commerce.money.payment.gateway.transaction

-module('PaymentTransactionKeysFactory').
-allbinary_package('org.allbinary.business.user.commerce.money.payment.gateway.transaction').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PaymentTransactionKeysFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'TRXTYPE'}, 'PaymentTransactionKeys':new("TRXTYPE")),
    erlang:put({This, 'TENDER'}, 'PaymentTransactionKeys':new("TENDER")),
    erlang:put({This, 'ACCT'}, 'PaymentTransactionKeys':new("ACCT")),
    erlang:put({This, 'EXPDATE'}, 'PaymentTransactionKeys':new("EXPDATE")),
    erlang:put({This, 'AMT'}, 'PaymentTransactionKeys':new("AMT")),
    erlang:put({This, 'AUTHCODE'}, 'PaymentTransactionKeys':new("AUTHCODE")),
    erlang:put({This, 'MICR'}, 'PaymentTransactionKeys':new("MICR")),
    erlang:put({This, 'CHECKNUM'}, 'PaymentTransactionKeys':new("CHECKNUM")),
    erlang:put({This, 'NAME'}, 'PaymentTransactionKeys':new("NAME")),
    erlang:put({This, 'STREET'}, 'PaymentTransactionKeys':new("STREET")),
    erlang:put({This, 'CITY'}, 'PaymentTransactionKeys':new("CITY")),
    erlang:put({This, 'STATE'}, 'PaymentTransactionKeys':new("STATE")),
    erlang:put({This, 'ZIP'}, 'PaymentTransactionKeys':new("ZIP")),
    erlang:put({This, 'DL'}, 'PaymentTransactionKeys':new("DL")),
    erlang:put({This, 'EMAIL'}, 'PaymentTransactionKeys':new("EMAIL")),
    erlang:put({This, 'COMMENT1'}, 'PaymentTransactionKeys':new("COMMENT1")),
    erlang:put({This, 'COMMENT2'}, 'PaymentTransactionKeys':new("COMMENT2")),
    erlang:put({This, 'ORIGID'}, 'PaymentTransactionKeys':new("ORIGID")),
    erlang:put({This, 'PONUM'}, 'PaymentTransactionKeys':new("PONUM")),
    erlang:put({This, 'DESC'}, 'PaymentTransactionKeys':new("PaymentTransactionDESC")),
    erlang:put({This, 'DESC1TO4'}, 'PaymentTransactionKeys':new("DESC1TO4")),
    erlang:put({This, 'INVNUM'}, 'PaymentTransactionKeys':new("INVNUM")),
    erlang:put({This, 'SHIPTOZIP'}, 'PaymentTransactionKeys':new("SHIPTOZIP")),
    erlang:put({This, 'SWIPE'}, 'PaymentTransactionKeys':new("SWIPE")),
    erlang:put({This, 'TAXAMT'}, 'PaymentTransactionKeys':new("TAXAMT")),
    erlang:put({This, 'COMMCARD'}, 'PaymentTransactionKeys':new("COMMCARD")),
    erlang:put({This, 'DUTYAMT'}, 'PaymentTransactionKeys':new("DUTYAMT")),
    erlang:put({This, 'FRIEGHTAMT'}, 'PaymentTransactionKeys':new("FRIEGHTAMT")),
    erlang:put({This, 'ORDERDATE'}, 'PaymentTransactionKeys':new("ORDERDATE")),
    erlang:put({This, 'TAXEXEMPT'}, 'PaymentTransactionKeys':new("TAXEXEMPT")),
    erlang:put({This, 'COUNTRYCODE'}, 'PaymentTransactionKeys':new("COUNTRYCODE")),
    erlang:put({This, 'CUSTCODE'}, 'PaymentTransactionKeys':new("CUSTCODE")),
    erlang:put({This, 'CVV2'}, 'PaymentTransactionKeys':new("CVV2")),
    erlang:put({This, 'ABA'}, 'PaymentTransactionKeys':new("ABA")),
    erlang:put({This, 'ACCTTYPE'}, 'PaymentTransactionKeys':new("ACCTTYPE")),
    erlang:put({This, 'DISCOUNT'}, 'PaymentTransactionKeys':new("DISCOUNT")),
    erlang:put({This, 'FIRSTNAME'}, 'PaymentTransactionKeys':new("FIRSTNAME")),
    erlang:put({This, 'LASTNAME'}, 'PaymentTransactionKeys':new("LASNAME")),
    erlang:put({This, 'SHIPFROMZIP'}, 'PaymentTransactionKeys':new("SHIPFROMZIP")),
    erlang:put({This, 'PRENOTE'}, 'PaymentTransactionKeys':new("PRENOTE")),
    erlang:put({This, 'CHKTYPE'}, 'PaymentTransactionKeys':new("CHKTYPE")),
    erlang:put({This, 'DOB'}, 'PaymentTransactionKeys':new("DOB")),
    erlang:put({This, 'PHONENUM'}, 'PaymentTransactionKeys':new("PHONENUM")),
    erlang:put({This, 'SS'}, 'PaymentTransactionKeys':new("SS")),
    erlang:put({This, 'COMPANYNAME'}, 'PaymentTransactionKeys':new("COMPANYNAME")),
    erlang:put({This, 'COUNTRY'}, 'PaymentTransactionKeys':new("COUNTRY")),
    erlang:put({This, 'FREIGHTAMT'}, 'PaymentTransactionKeys':new("FREIGHTAMT")),
    erlang:put({This, 'SHIPTOCITY'}, 'PaymentTransactionKeys':new("SHIPTOCITY")),
    erlang:put({This, 'SHIPTOFIRSTNAME'}, 'PaymentTransactionKeys':new("SHIPTOFIRSTNAME")),
    erlang:put({This, 'SHIPTOLASTNAME'}, 'PaymentTransactionKeys':new("SHIPTOLASTNAME")),
    erlang:put({This, 'SHIPTOSTATE'}, 'PaymentTransactionKeys':new("SHIPTOSTATE")),
    erlang:put({This, 'SHIPTOSTREET'}, 'PaymentTransactionKeys':new("SHIPTOSTREET")),
    erlang:put({This, 'SPECIAL1'}, 'PaymentTransactionKeys':new("SPECIAL1")),
    erlang:put({This, 'SPECIAL2'}, 'PaymentTransactionKeys':new("SPECIAL2")),
    erlang:put({This, 'SPECIAL3'}, 'PaymentTransactionKeys':new("SPECIAL3")),
    erlang:put({This, 'PARTNER'}, 'PaymentTransactionKeys':new("PARTNER")),
    erlang:put({This, 'VENDOR'}, 'PaymentTransactionKeys':new("VENDOR")),
    erlang:put({This, 'USER'}, 'PaymentTransactionKeys':new("USER")),
    erlang:put({This, 'PWD'}, 'PaymentTransactionKeys':new("PWD")),
    erlang:put({This, 'CHKNUM'}, 'PaymentTransactionKeys':new("CHKNUM")),
    erlang:put({This, 'AVSADDR'}, 'PaymentTransactionKeys':new("AVSADDR")),
    erlang:put({This, 'AVSZIP'}, 'PaymentTransactionKeys':new("AVSZIP")),
    erlang:put({This, 'PNREF'}, 'PaymentTransactionKeys':new("PNREF")),
    erlang:put({This, 'RESPMSG'}, 'PaymentTransactionKeys':new("RESPMSG")),
    erlang:put({This, 'RESULT'}, 'PaymentTransactionKeys':new("RESULT")),
    erlang:put({This, 'ORIGRESULT'}, 'PaymentTransactionKeys':new("ORIGRESULT")),
    erlang:put({This, 'STATUS'}, 'PaymentTransactionKeys':new("STATUS")),
    erlang:put({This, 'FRAUDCODE'}, 'PaymentTransactionKeys':new("FRAUDCODE")),
    erlang:put({This, 'FRAUDMSG'}, 'PaymentTransactionKeys':new("FRAUDMSG")),
    erlang:put({This, 'ERRCODE'}, 'PaymentTransactionKeys':new("ERRCODE")),
    erlang:put({This, 'SCORE'}, 'PaymentTransactionKeys':new("SCORE")),
    erlang:put({This, 'REASON1'}, 'PaymentTransactionKeys':new("REASON1")),
    erlang:put({This, 'REASON2'}, 'PaymentTransactionKeys':new("REASON2")),
    erlang:put({This, 'REASON3'}, 'PaymentTransactionKeys':new("REASON3")),
    erlang:put({This, 'EXCEPTION1'}, 'PaymentTransactionKeys':new("EXCEPTION1")),
    erlang:put({This, 'EXCEPTION2'}, 'PaymentTransactionKeys':new("EXCEPTION2")),
    erlang:put({This, 'EXCEPTION3'}, 'PaymentTransactionKeys':new("EXCEPTION3")),
    erlang:put({This, 'EXCEPTION4'}, 'PaymentTransactionKeys':new("EXCEPTION4")),
    erlang:put({This, 'EXCEPTION5'}, 'PaymentTransactionKeys':new("EXCEPTION5")),
    erlang:put({This, 'EXCEPTION6'}, 'PaymentTransactionKeys':new("EXCEPTION6")),
    erlang:put({This, 'EXCEPTION7'}, 'PaymentTransactionKeys':new("EXCEPTION7")),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('PaymentTransactionKeysFactory', instance)).

