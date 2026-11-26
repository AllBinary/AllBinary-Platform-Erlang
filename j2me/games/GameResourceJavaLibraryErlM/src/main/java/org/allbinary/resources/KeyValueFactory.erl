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
% package org.allbinary.resources
% import org.allbinary.logic.StdUtil
% import org.allbinary.util.ABHashtable

-module('KeyValueFactory').
-allbinary_package('org.allbinary.resources').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'KeyValueFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MAP'}, (fun(Target_N65759) -> (erlang:get({Target_N65759, '$class'})):createHashtable(Target_N65759) end)('StdUtil':getInstance())),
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
        erlang:get(allbinary_java:static_key('KeyValueFactory', instance)).

get(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        try
        case (not (fun(Target_N65832) -> (erlang:get({Target_N65832, '$class'})):containsKey(Target_N65832, Key) end)(erlang:get({This, 'MAP'}))) of
            true ->
            throw({'$return', Key});
            false -> ok
        end,
        (fun(Target_N65905) -> (erlang:get({Target_N65905, '$class'})):get(Target_N65905, Key) end)(erlang:get({This, 'MAP'}))
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

