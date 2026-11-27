% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer.MultipassWaypointPathRunnable
% import org.allbinary.logic.NullUtil
% import org.allbinary.thread.ARunnable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.media.graphics.geography.map.GeographicMapCellPosition
% import org.allbinary.media.graphics.geography.pathfinding.MultipassState
% import org.allbinary.media.graphics.geography.pathfinding.PathFindingInfo
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.game.layer.MultipassWaypointPathRunnable

-module('SecondRunnable').
-allbinary_package('org.allbinary.game.layer.MultipassWaypointPathRunnable').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ARunnable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ARunnable', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, jouter, undefined),
    allbinary_java:init_field(This, multipassWaypointPathRunnable, undefined),
    ok.


new(Jouter, MultipassWaypointPathRunnable) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Jouter, MultipassWaypointPathRunnable),
    This.

'$init'(This, Jouter, MultipassWaypointPathRunnable) ->
    'ARunnable':'$init'(This),
    init_fields(This),
        erlang:put({This, jouter}, Jouter),
        erlang:put({This, multipassWaypointPathRunnable}, MultipassWaypointPathRunnable).

run(This) ->
        (fun(Target_N66049) -> (erlang:get({Target_N66049, '$class'})):processSecondRunnable(Target_N66049) end)(erlang:get({This, multipassWaypointPathRunnable})).

