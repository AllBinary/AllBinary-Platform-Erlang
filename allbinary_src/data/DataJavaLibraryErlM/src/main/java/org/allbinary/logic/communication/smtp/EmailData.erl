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
% package org.allbinary.logic.communication.smtp

-module('EmailData').
-allbinary_package('org.allbinary.logic.communication.smtp').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'SERVER'}, "EMAIL_SERVER"),
    erlang:put({?MODULE, 'NAME'}, "EMAIL_NAME"),
    erlang:put({?MODULE, 'FROM'}, "EMAIL_FROM"),
    erlang:put({?MODULE, 'TO'}, "EMAIL_TO"),
    erlang:put({?MODULE, 'CC'}, "EMAIL_CC"),
    erlang:put({?MODULE, 'BCC'}, "EMAIL_BCC"),
    erlang:put({?MODULE, 'SUBJECT'}, "EMAIL_SUBJECT"),
    erlang:put({?MODULE, 'CONTENT'}, "EMAIL_CONTENT"),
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

