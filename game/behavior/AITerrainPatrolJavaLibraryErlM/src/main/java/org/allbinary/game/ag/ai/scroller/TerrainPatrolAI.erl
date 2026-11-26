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
% package org.allbinary.game.ag.ai.scroller
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.terrain.BasicTerrainInfo
% import org.allbinary.game.terrain.TerrainEvent
% import org.allbinary.game.terrain.TerrainEventCircularStaticPool
% import org.allbinary.game.terrain.TerrainEventHandler
% import org.allbinary.game.terrain.TerrainEventListener
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.math.Angle
% import org.allbinary.math.AngleFactory
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList

-module('TerrainPatrolAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PacePatrolAI']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PacePatrolAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, terrainEventListener}, 'TerrainEventListener':new()),
    erlang:put({This, 'DOWN'}, erlang:get({'AngleFactory':getInstance(), 'DOWN'})),
    erlang:put({This, 'CLIFF'}, 'BasicTerrainInfo':new(erlang:get({This, 'DOWN'}))),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'PacePatrolAI':'$init'(This, Hashtable, OwnerLayerInterface, GameInput),
        init_fields(This),
        (fun(Target_N66120) -> (erlang:get({Target_N66120, '$class'})):addListener(Target_N66120, erlang:get({This, terrainEventListener})) end)('TerrainEventHandler':getInstance(OwnerLayerInterface)),
        (fun(Target_N66173) -> (erlang:get({Target_N66173, '$class'})):onTerrainEvent(Target_N66173, (fun(Target_N66193) -> (erlang:get({Target_N66193, '$class'})):getNext(Target_N66193, erlang:get({This, 'CLIFF'})) end)('TerrainEventCircularStaticPool':getInstance())) end)(erlang:get({This, terrainEventListener})).

update(This) ->
        'PacePatrolAI':update(This),
        (erlang:get({This, '$class'})):changeDirectionIfCliffReached(This).

changeDirectionIfCliffReached(This) ->
        List = (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):getList(Target_N66445) end)(erlang:get({This, terrainEventListener})),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            TerrainEvent = (erlang:get({List, '$class'})):removeAt(List, Index),
            BasicTerrainInfo = (erlang:get({TerrainEvent, '$class'})):getBasicTerrainInfo(TerrainEvent),
            Angle = (erlang:get({BasicTerrainInfo, '$class'})):getAngle(BasicTerrainInfo),
            case (Angle =:= erlang:get({This, 'DOWN'})) of
                true ->
                (erlang:get({This, '$class'})):nextDirection(This),
                case (not erlang:get({This, isFollowLimitedByTerrain})) of
                    true ->
                    (fun(Target_N66789) -> (erlang:get({Target_N66789, '$class'})):putF(Target_N66789, "Following Limited", This, "onTerrainEvent") end)(erlang:get({This, logUtil})),
                    erlang:put({This, isFollowLimitedByTerrain}, true);
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

