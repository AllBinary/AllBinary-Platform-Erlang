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
% package org.allbinary.logic.system.os

-module('OperatingSystems').
-allbinary_package('org.allbinary.logic.system.os').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'OperatingSystems':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'LINUX'}, "Linux"),
    erlang:put({This, 'WINDOWS'}, "Windows"),
    erlang:put({This, 'SOLARIS'}, "Solaris"),
    erlang:put({This, 'WINDOWS2000'}, "Windows 2000"),
    erlang:put({This, 'WINDOWS_NT'}, "Windows NT"),
    erlang:put({This, 'WINDOWS_10'}, "Windows 10"),
    erlang:put({This, 'WINDOWS_11'}, "Windows 11"),
    erlang:put({This, 'WINDOWS_VISTA'}, "Windows Vista"),
    erlang:put({This, 'WINDOWS_XP'}, "Windows XP"),
    erlang:put({This, 'ANDROID'}, erlang:get({This, 'LINUX'})),
    erlang:put({This, 'HARMONY'}, "HarmonyOS"),
    erlang:put({This, unknownSpecificOSAllowed}, true),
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

isUnknownSpecificOSAllowed(This) ->
        erlang:get({This, unknownSpecificOSAllowed}).

setUnknownSpecificOSAllowed(This, AUnknownSpecificOSAllowed) when is_boolean(AUnknownSpecificOSAllowed) ->
        erlang:put({This, unknownSpecificOSAllowed}, AUnknownSpecificOSAllowed).

getInstance() ->
        erlang:get(allbinary_java:static_key('OperatingSystems', instance)).

