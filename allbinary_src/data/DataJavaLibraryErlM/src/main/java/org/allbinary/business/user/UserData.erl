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
% package org.allbinary.business.user

-module('UserData').
-allbinary_package('org.allbinary.business.user').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'MAXLEN'}, 250),
    erlang:put({?MODULE, 'NAME'}, "USER_NAME"),
    erlang:put({?MODULE, 'USERNAME'}, "CUSTOMER_USER_NAME"),
    erlang:put({?MODULE, 'PASSWORD'}, "CUSTOMER_PASSWORD"),
    erlang:put({?MODULE, 'PREFIXNAME'}, "CUSTOMER_PREFIX_NAME"),
    erlang:put({?MODULE, 'FIRSTNAME'}, "CUSTOMER_FIRST_NAME"),
    erlang:put({?MODULE, 'LASTNAME'}, "CUSTOMER_LAST_NAME"),
    erlang:put({?MODULE, 'MIDDLENAME'}, "CUSTOMER_MIDDLE_NAME"),
    erlang:put({?MODULE, 'SUFFIXNAME'}, "CUSTOMER_SUFFIX_NAME"),
    erlang:put({?MODULE, 'COMPANY'}, "CUSTOMER_COMPANY"),
    erlang:put({?MODULE, 'POSITIONATCOMPANY'}, "CUSTOMER_POSITION_AT_COMPANY"),
    erlang:put({?MODULE, 'MAINEMAIL'}, "CUSTOMER_MAIN_EMAIL"),
    erlang:put({?MODULE, 'SECONDARYEMAIL'}, "CUSTOMER_SECONDARY_EMAIL"),
    erlang:put({?MODULE, 'HOMEPHONE'}, "CUSTOMER_HOME_PHONE"),
    erlang:put({?MODULE, 'CELLPHONE'}, "CUSTOMER_CELL_PHONE"),
    erlang:put({?MODULE, 'WORKPHONE'}, "CUSTOMER_WORK_PHONE"),
    erlang:put({?MODULE, 'OTHERCONTACT'}, "CUSTOMER_OTHER_CONTACT"),
    erlang:put({?MODULE, 'ELECTRONICDEVICE'}, "CUSTOMER_ELECTRONIC_DEVICE"),
    erlang:put({?MODULE, 'FAX'}, "CUSTOMER_FAX"),
    erlang:put({?MODULE, 'SECRET'}, "CUSTOMER_SECRET"),
    erlang:put({?MODULE, 'PERMISSIONS'}, "CUSTOMER_PERMISSIONS"),
    erlang:put({?MODULE, 'CONFIGURATION'}, "CUSTOMER_CONFIGURATION"),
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
    init_fields(This),
        ok.

