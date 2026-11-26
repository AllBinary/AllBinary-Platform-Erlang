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
% package org.allbinary.logic.system.security.licensing
% import org.allbinary.string.CommonStrings

-module('LicenseTypeFactory').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'LicenseTypeFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'UNKNOWN'}, 'LicenseType':new(erlang:get({'CommonStrings':getInstance(), 'UNKNOWN'}))),
    erlang:put({This, 'DEMO'}, 'LicenseType':new("Demo")),
    erlang:put({This, 'NORMAL'}, 'LicenseType':new("Normal")),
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
        erlang:get(allbinary_java:static_key('LicenseTypeFactory', instance)).

getInstance(This, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case ((fun(Target_N65916) -> (erlang:get({Target_N65916, '$class'})):compareTo(Target_N65916, Name) end)((fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):getName(Target_N65923) end)(erlang:get({This, 'DEMO'}))) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'DEMO'})});
            false ->
            case ((fun(Target_N65966) -> (erlang:get({Target_N65966, '$class'})):compareTo(Target_N65966, Name) end)((fun(Target_N65973) -> (erlang:get({Target_N65973, '$class'})):getName(Target_N65973) end)(erlang:get({This, 'NORMAL'}))) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'NORMAL'})});
            false -> ok
        end
        end,
        erlang:get({This, 'UNKNOWN'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

