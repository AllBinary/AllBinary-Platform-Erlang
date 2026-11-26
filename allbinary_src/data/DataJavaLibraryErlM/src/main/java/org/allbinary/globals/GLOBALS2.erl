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
% package org.allbinary.globals

-module('GLOBALS2').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'GETCURRENTLOCATION'}, "Get Current Location"),
    erlang:put({?MODULE, 'GETCURRENTHOMELOCATION'}, "Get Current Home Location"),
    erlang:put({?MODULE, 'GENERATEALLSTORES'}, "Generate All Stores"),
    erlang:put({?MODULE, 'LICENSEAGREEMENT'}, "License Agreement"),
    erlang:put({?MODULE, 'CREATEDATABASES'}, "Create Databases"),
    erlang:put({?MODULE, 'VIEWNAME'}, "VIEW_NAME"),
    erlang:put({?MODULE, 'SETSHIPPINGTYPE'}, "Set Shipping Type"),
    erlang:put({?MODULE, 'VIEWSUMMARY'}, "View Summary"),
    erlang:put({?MODULE, 'SET'}, "Set"),
    erlang:put({?MODULE, 'SELECT'}, "Select"),
    erlang:put({?MODULE, 'SELECTNEW'}, "Select New"),
    erlang:put({?MODULE, 'SELECTEXISTING'}, "Select Existing"),
    erlang:put({?MODULE, 'PROCESS'}, "Process"),
    erlang:put({?MODULE, 'LOGINSUCCESS'}, "Login Successful"),
    erlang:put({?MODULE, 'LOGINFAILED'}, "Login Failed"),
    erlang:put({?MODULE, 'NONE'}, "None"),
    erlang:put({?MODULE, 'TOP'}, "Top"),
    erlang:put({?MODULE, 'LEFT'}, "Left"),
    erlang:put({?MODULE, 'RIGHT'}, "Right"),
    erlang:put({?MODULE, 'BACK'}, "Back"),
    erlang:put({?MODULE, 'BOTTOM'}, "Bottom"),
    erlang:put({?MODULE, 'FRONT'}, "Front"),
    erlang:put({?MODULE, 'AUTHORIZE'}, "Authorize"),
    erlang:put({?MODULE, 'AUTHORIZEANDEVALBODY'}, "Authorize AND EVAL BODY"),
    erlang:put({?MODULE, 'AUTHORIZEANDEVALBODYONERROR'}, "Authorize AND EVAL BODY On Error"),
    erlang:put({?MODULE, 'AUTHORIZEORDEREVALBODYONERROR'}, "Authorize Order Eval On Error"),
    erlang:put({?MODULE, 'AUTHORIZEFORMEVALBODYONERROR'}, "Authorize Form Eval On Error"),
    erlang:put({?MODULE, 'AUTHORIZEORDERANDSKIPBODY'}, "Authorize Order Skip"),
    erlang:put({?MODULE, 'AUTHORIZEORDERANDEVALBODY'}, "Authorize Order Eval"),
    erlang:put({?MODULE, 'EDITPRICING'}, "Edit Pricing"),
    erlang:put({?MODULE, 'UPDATEPRICING'}, "Update Pricing"),
    erlang:put({?MODULE, 'SETPAYMENTMETHOD'}, "Set Payment Method"),
    erlang:put({?MODULE, 'BACKUP'}, "Backup"),
    erlang:put({?MODULE, 'RESTORE'}, "Restore"),
    erlang:put({?MODULE, 'SUMMARY'}, "Summary"),
    erlang:put({?MODULE, 'DESCRIPTION'}, "Description"),
    erlang:put({?MODULE, 'IMG'}, "img"),
    erlang:put({?MODULE, 'HREF'}, "href"),
    erlang:put({?MODULE, 'KEYWORD'}, "keyword"),
    erlang:put({?MODULE, 'TYPE'}, "TYPE"),
    erlang:put({?MODULE, 'DATA'}, "DATA"),
    erlang:put({?MODULE, 'NUM'}, "NUM"),
    erlang:put({?MODULE, 'PRICE'}, "PRICE"),
    erlang:put({?MODULE, 'REGISTER'}, "Register"),
    erlang:put({?MODULE, 'CHECKOUT'}, "Checkout"),
    erlang:put({?MODULE, 'ADMINCOMMAND'}, "AdminCommand"),
    erlang:put({?MODULE, 'PROCESSBODYIFNOTAUTHENTICATED'}, "Not Authenticated"),
    erlang:put({?MODULE, 'PROCESSBODYIFAUTHENTICATED'}, "Authenticated"),
    erlang:put({?MODULE, 'PROCESSTRANSACTION'}, "Process Transaction"),
    erlang:put({?MODULE, 'NEWPASSWORD'}, "New Password"),
    erlang:put({?MODULE, 'CHANGEPASSWORD'}, "Change Password"),
    erlang:put({?MODULE, 'JDBCDRIVER'}, "Jdbc Driver"),
    erlang:put({?MODULE, 'WEBAPPPATH'}, "Webapp Path"),
    erlang:put({?MODULE, 'AMOUNTVALUE'}, "Amount Value"),
    erlang:put({?MODULE, 'GETORDERIDFROMSESSION'}, "Get Order Id From Session"),
    erlang:put({?MODULE, 'SETUPPAYMENTMETHODS'}, "Setup Payment Methods"),
    erlang:put({?MODULE, 'CANCELSTOREFRONT'}, "Cancel Store Front"),
    erlang:put({?MODULE, 'ADJUST'}, "Adjust"),
    erlang:put({?MODULE, 'ISASUBSET'}, "Is a Subset"),
    erlang:put({?MODULE, 'NOTASUBSET'}, "Not a Subset"),
    erlang:put({?MODULE, 'GENERATE'}, "Generate"),
    erlang:put({?MODULE, 'VIEW'}, "View"),
    erlang:put({?MODULE, 'EDIT'}, "Edit"),
    erlang:put({?MODULE, 'NEW'}, "New"),
    erlang:put({?MODULE, 'SEARCH'}, "Search"),
    ok.

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


