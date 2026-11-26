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
% import javax.microedition.lcdui.Canvas
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionCompositeInterface
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.game.tracking.TrackingEventListenerInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.LayerInterface
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.util.ABHashtable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('PacePatrolAI').
-allbinary_package('org.allbinary.game.ag.ai.scroller').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TrackingEventListenerInterface
-allbinary_super(['BasePatrolAI']).
-allbinary_implements(['TrackingEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasePatrolAI', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, trackingList, undefined),
    allbinary_java:init_field(This, firingDistance, 0),
    erlang:put({This, isFollowLimitedByTerrain}, false),
    ok.


new(Hashtable, OwnerLayerInterface, GameInput) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Hashtable, OwnerLayerInterface, GameInput),
    This.

'$init'(This, Hashtable, OwnerLayerInterface, GameInput) ->
        'BasePatrolAI':'$init'(This, Hashtable, OwnerLayerInterface, GameInput),
        init_fields(This),
        (fun(Target_N66223) -> (erlang:get({Target_N66223, '$class'})):addListenerInterface(Target_N66223, This) end)('TrackingEventHandler':getInstance()),
        erlang:put({This, trackingList}, 'BasicArrayListD':new()).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        (erlang:get({This, '$class'})):update(This),
        Direction = (erlang:get({This, '$class'})):setFiringDirectionForTargetIfInRange(This),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (Direction =:= erlang:get({DirectionFactory, 'LEFT'})) of
            true ->
            case ((erlang:get({This, lastKeyDirection}) =/= erlang:get({This, keyDirection})) orelse (not erlang:get({This, isFollowLimitedByTerrain}))) of
                true ->
                'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'LEFT')));
                false -> ok
            end,
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'LEFT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0),
            'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')));
            false ->
            case (Direction =:= erlang:get({DirectionFactory, 'RIGHT'})) of
            true ->
            case ((erlang:get({This, lastKeyDirection}) =/= erlang:get({This, keyDirection})) orelse (not erlang:get({This, isFollowLimitedByTerrain}))) of
                true ->
                'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')));
                false -> ok
            end,
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('Canvas', 'RIGHT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0),
            'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('Canvas', 'KEY_NUM1')));
            false ->
            'BasePatrolAI':processKeyAI(This, erlang:get({This, keyDirection}))
        end
        end.

setFiringDirectionForTargetIfInRange(This) ->
        DirectionFactory = 'DirectionFactory':getInstance(),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({local, ?MODULE, 'N67137', direction}, erlang:get({DirectionFactory, 'NOT_BORDERED_WITH'})),
        erlang:put({local, ?MODULE, 'N67137', lastTrackingEvent}, undefined),
        erlang:put({local, ?MODULE, 'N67137', lastTrackingLayerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67137', directionCompositeInterface}, undefined),
        Size = (fun(Target_N67382) -> (erlang:get({Target_N67382, '$class'})):size(Target_N67382) end)(erlang:get({This, trackingList})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67137', lastTrackingEvent}, (fun(Target_N67439) -> (erlang:get({Target_N67439, '$class'})):get(Target_N67439, 0) end)(erlang:get({This, trackingList}))),
            erlang:put({local, ?MODULE, 'N67137', lastTrackingLayerInterface}, (fun(Target_N67491) -> (erlang:get({Target_N67491, '$class'})):getLayerInterface(Target_N67491) end)(erlang:get({local, ?MODULE, 'N67137', lastTrackingEvent}))),
            X = (fun(Target_N67520) -> (erlang:get({Target_N67520, '$class'})):getXP(Target_N67520) end)(erlang:get({local, ?MODULE, 'N67137', lastTrackingLayerInterface})),
            Y = (fun(Target_N67559) -> (erlang:get({Target_N67559, '$class'})):getYP(Target_N67559) end)(erlang:get({local, ?MODULE, 'N67137', lastTrackingLayerInterface})),
            YDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) - Y) - (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)),
            XDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - X) - (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)),
            AbsXDistance = erlang:abs(XDistance),
            AbsYDistance = erlang:abs(YDistance),
            case (AbsYDistance =< 100) of
                true ->
                case (AbsXDistance < ((erlang:get({This, '$class'})):getFiringDistance(This) div 2)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67137', directionCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
                    case ((XDistance < 0) andalso ((fun(Target_N67968) -> (erlang:get({Target_N67968, '$class'})):getDirection(Target_N67968) end)(erlang:get({local, ?MODULE, 'N67137', directionCompositeInterface})) =:= erlang:get({DirectionFactory, 'RIGHT'}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67137', direction}, erlang:get({DirectionFactory, 'RIGHT'}));
                        false ->
                        case ((XDistance > 0) andalso ((fun(Target_N68030) -> (erlang:get({Target_N68030, '$class'})):getDirection(Target_N68030) end)(erlang:get({local, ?MODULE, 'N67137', directionCompositeInterface})) =:= erlang:get({DirectionFactory, 'LEFT'}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67137', direction}, erlang:get({DirectionFactory, 'LEFT'}));
                        false -> ok
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67137', direction}).

disable(This) ->
        ok.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onMovement(This, TrackingEvent) ->
        (fun(Target_N68420) -> (erlang:get({Target_N68420, '$class'})):clear(Target_N68420) end)(erlang:get({This, trackingList})),
        (fun(Target_N68443) -> (erlang:get({Target_N68443, '$class'})):add(Target_N68443, TrackingEvent) end)(erlang:get({This, trackingList})).

getFiringDistance(This) ->
        erlang:get({This, firingDistance}).

setFiringDistance(This, FiringDistance) when is_integer(FiringDistance) ->
        erlang:put({This, firingDistance}, FiringDistance);
setFiringDistance(This, Argument1) ->
    'BasePatrolAI':setFiringDistance(This, Argument1).

