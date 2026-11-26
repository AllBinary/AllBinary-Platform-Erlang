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
% package org.allbinary.game.identification
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('CompositeGroup').
-allbinary_package('org.allbinary.game.identification').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, groupInterface, undefined),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    ok.


new(GroupInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GroupInterface),
    This.

'$init'(This, GroupInterface) ->
    init_fields(This),
        erlang:put({This, groupInterface}, GroupInterface).

clear(This) ->
        (fun(Target_N65973) -> (erlang:get({Target_N65973, '$class'})):clear(Target_N65973) end)(erlang:get({This, list})).

add(This, GroupInterface) ->
        CommonStrings = 'CommonStrings':getInstance(),
        GroupCommonFactory = 'GroupCommonFactory':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({GroupCommonFactory, 'ADDING_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({GroupInterface, '$class'})):toString(GroupInterface)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({GroupCommonFactory, 'TO_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):toString(Target_N66301, erlang:get({This, groupInterface})) end)('StringUtil':getInstance())),
        (fun(Target_N66345) -> (erlang:get({Target_N66345, '$class'})):putF(Target_N66345, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({CommonStrings, 'ADD'})) end)(erlang:get({This, logUtil})),
        (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):add(Target_N66406, GroupInterface) end)(erlang:get({This, list})).

isInGroup(This, GroupInterface) ->
        try
        case (fun(Target_N66493) -> (erlang:get({Target_N66493, '$class'})):contains(Target_N66493, GroupInterface) end)(erlang:get({This, list})) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getGroup(This) ->
        erlang:get({This, groupInterface}).

