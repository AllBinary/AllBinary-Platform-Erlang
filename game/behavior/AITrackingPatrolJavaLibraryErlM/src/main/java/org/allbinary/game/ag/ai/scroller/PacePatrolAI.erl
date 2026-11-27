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
% import javax.microedition.lcdui.MidpCanvas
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
        (fun(Target_N66224) -> (erlang:get({Target_N66224, '$class'})):addListenerInterface(Target_N66224, This) end)('TrackingEventHandler':getInstance()),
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
                'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')));
                false -> ok
            end,
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0),
            'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')));
            false ->
            case (Direction =:= erlang:get({DirectionFactory, 'RIGHT'})) of
            true ->
            case ((erlang:get({This, lastKeyDirection}) =/= erlang:get({This, keyDirection})) orelse (not erlang:get({This, isFollowLimitedByTerrain}))) of
                true ->
                'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')));
                false -> ok
            end,
            erlang:put({This, keyDirection}, erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))),
            erlang:put({This, lastKeyDirection}, erlang:get({This, keyDirection})),
            erlang:put({This, xTotalDistance}, 0),
            'BasePatrolAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1')));
            false ->
            'BasePatrolAI':processKeyAI(This, erlang:get({This, keyDirection}))
        end
        end.

setFiringDirectionForTargetIfInRange(This) ->
        DirectionFactory = 'DirectionFactory':getInstance(),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({local, ?MODULE, 'N67144', direction}, erlang:get({DirectionFactory, 'NOT_BORDERED_WITH'})),
        erlang:put({local, ?MODULE, 'N67144', lastTrackingEvent}, undefined),
        erlang:put({local, ?MODULE, 'N67144', lastTrackingLayerInterface}, undefined),
        erlang:put({local, ?MODULE, 'N67144', directionCompositeInterface}, undefined),
        Size = (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):size(Target_N67389) end)(erlang:get({This, trackingList})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67144', lastTrackingEvent}, (fun(Target_N67446) -> (erlang:get({Target_N67446, '$class'})):get(Target_N67446, 0) end)(erlang:get({This, trackingList}))),
            erlang:put({local, ?MODULE, 'N67144', lastTrackingLayerInterface}, (fun(Target_N67498) -> (erlang:get({Target_N67498, '$class'})):getLayerInterface(Target_N67498) end)(erlang:get({local, ?MODULE, 'N67144', lastTrackingEvent}))),
            X = (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):getXP(Target_N67527) end)(erlang:get({local, ?MODULE, 'N67144', lastTrackingLayerInterface})),
            Y = (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):getYP(Target_N67566) end)(erlang:get({local, ?MODULE, 'N67144', lastTrackingLayerInterface})),
            YDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) - Y) - (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)),
            XDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - X) - (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)),
            AbsXDistance = erlang:abs(XDistance),
            AbsYDistance = erlang:abs(YDistance),
            case (AbsYDistance =< 100) of
                true ->
                case (AbsXDistance < ((erlang:get({This, '$class'})):getFiringDistance(This) div 2)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67144', directionCompositeInterface}, (erlang:get({This, '$class'})):getOwnerLayerInterface(This)),
                    case ((XDistance < 0) andalso ((fun(Target_N67975) -> (erlang:get({Target_N67975, '$class'})):getDirection(Target_N67975) end)(erlang:get({local, ?MODULE, 'N67144', directionCompositeInterface})) =:= erlang:get({DirectionFactory, 'RIGHT'}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67144', direction}, erlang:get({DirectionFactory, 'RIGHT'}));
                        false ->
                        case ((XDistance > 0) andalso ((fun(Target_N68037) -> (erlang:get({Target_N68037, '$class'})):getDirection(Target_N68037) end)(erlang:get({local, ?MODULE, 'N67144', directionCompositeInterface})) =:= erlang:get({DirectionFactory, 'LEFT'}))) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67144', direction}, erlang:get({DirectionFactory, 'LEFT'}));
                        false -> ok
                    end
                    end;
                    false -> ok
                end;
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:get({local, ?MODULE, 'N67144', direction}).

disable(This) ->
        ok.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onMovement(This, TrackingEvent) ->
        (fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):clear(Target_N68427) end)(erlang:get({This, trackingList})),
        (fun(Target_N68450) -> (erlang:get({Target_N68450, '$class'})):add(Target_N68450, TrackingEvent) end)(erlang:get({This, trackingList})).

getFiringDistance(This) ->
        erlang:get({This, firingDistance}).

setFiringDistance(This, FiringDistance) when is_integer(FiringDistance) ->
        erlang:put({This, firingDistance}, FiringDistance);
setFiringDistance(This, Argument1) ->
    'BasePatrolAI':setFiringDistance(This, Argument1).

