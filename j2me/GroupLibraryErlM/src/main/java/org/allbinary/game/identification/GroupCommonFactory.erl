% 
% AllBinary Open License Version 1 
% Copyright (c) 2025 AllBinary 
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
% package org.allbinary.game.identification
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.math.SmallIntegerSingletonFactory

-module('GroupCommonFactory').
-allbinary_package('org.allbinary.game.identification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'ID'}, (fun(Target_N65878) -> (erlang:get({Target_N65878, '$class'})):getAt(Target_N65878, 10) end)('SmallIntegerSingletonFactory':getInstance())),
    erlang:put({This, 'GROUP_NAME_LABEL'}, "Group Name: "),
    erlang:put({This, 'ID_LABEL'}, " Id: "),
    erlang:put({This, 'ADDING_LABEL'}, "Adding: "),
    erlang:put({This, 'TO_LABEL'}, " to: "),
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
        case (erlang:get(allbinary_java:static_key('GroupCommonFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('GroupCommonFactory', instance), 'GroupCommonFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('GroupCommonFactory', instance)).

