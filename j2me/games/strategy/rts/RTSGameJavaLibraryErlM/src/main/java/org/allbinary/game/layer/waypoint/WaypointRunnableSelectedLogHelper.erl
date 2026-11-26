% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.layer.waypoint
% import org.allbinary.game.layer.PathFindingLayerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.string.StringMaker

-module('WaypointRunnableSelectedLogHelper').
-allbinary_package('org.allbinary.game.layer.waypoint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['WaypointRunnableLogHelper']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('WaypointRunnableLogHelper', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instanceC}, 'WaypointRunnableSelectedLogHelper':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'WaypointRunnableLogHelper':'$init'(This),
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('WaypointRunnableSelectedLogHelper', instanceC)).

start(This, PathFindingLayerInterface) ->
        (fun(Target_N65942) -> (erlang:get({Target_N65942, '$class'})):putF(Target_N65942, (fun(Target_N65962) -> (erlang:get({Target_N65962, '$class'})):toString(Target_N65962) end)((fun(Target_N65969) -> (erlang:get({Target_N65969, '$class'})):append(Target_N65969, erlang:get({erlang:get({This, commonStrings}), 'START_RUNNABLE'})) end)((fun(Target_N65976) -> (erlang:get({Target_N65976, '$class'})):append(Target_N65976, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

'end'(This, PathFindingLayerInterface) ->
        (fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):putF(Target_N66130, (fun(Target_N66150) -> (erlang:get({Target_N66150, '$class'})):toString(Target_N66150) end)((fun(Target_N66157) -> (erlang:get({Target_N66157, '$class'})):append(Target_N66157, erlang:get({erlang:get({This, commonStrings}), 'END_RUNNABLE'})) end)((fun(Target_N66164) -> (erlang:get({Target_N66164, '$class'})):append(Target_N66164, (erlang:get({PathFindingLayerInterface, '$class'})):getName(PathFindingLayerInterface)) end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})).

