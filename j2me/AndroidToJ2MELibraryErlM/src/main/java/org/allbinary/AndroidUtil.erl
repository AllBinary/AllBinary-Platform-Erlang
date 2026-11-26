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
% package org.allbinary
% import android.app.Activity
% import android.os.Build

-module('AndroidUtil').
-allbinary_package('org.allbinary').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'NULL_ACTIVITY'}, 'Activity':new()),
    erlang:put({?MODULE, version}, list_to_integer(erlang:get({erlang:get(allbinary_java:static_key('Build', 'VERSION')), 'SDK'}))),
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


isMemoryRestrictive() ->
        try
        case (erlang:get(allbinary_java:static_key('AndroidUtil', version)) < 30) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isAndroid() ->
        true.

