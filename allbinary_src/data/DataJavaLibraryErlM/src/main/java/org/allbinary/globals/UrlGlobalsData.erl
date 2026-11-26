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

-module('UrlGlobalsData').
-allbinary_package('org.allbinary.globals').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "URLGLOBALS_NAME"),
    erlang:put({?MODULE, 'WEBAPPPATH'}, "URLGLOBALS_WEBAPPPATH"),
    erlang:put({?MODULE, 'TESTINGMODE'}, "URLGLOBALS_TESTINGMODE"),
    erlang:put({?MODULE, 'TESTINGHTMLPATH'}, "URLGLOBALS_TESTINGHTMLPATH"),
    erlang:put({?MODULE, 'MAINPATH'}, "URLGLOBALS_MAINPATH"),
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

