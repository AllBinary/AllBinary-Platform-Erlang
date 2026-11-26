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
% package org.allbinary.logic.communication.smtp.configuration.server

-module('EmailServerConfigurationData').
-allbinary_package('org.allbinary.logic.communication.smtp.configuration.server').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "EMAIL_SERVER_CONFIGURATION_NAME"),
    erlang:put({?MODULE, 'SERVER'}, "EMAIL_SERVER_CONFIGURATION_SERVER"),
    erlang:put({?MODULE, 'ACCOUNT'}, "EMAIL_SERVER_CONFIGURATION_ACCOUNT"),
    erlang:put({?MODULE, 'PASSWORD'}, "EMAIL_SERVER_CONFIGURATION_PASSWORD"),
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

