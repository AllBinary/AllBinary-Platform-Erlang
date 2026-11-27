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
% package org.allbinary.game.ag.ai
% import javax.microedition.lcdui.MidpCanvas
% import org.allbinary.ai.ArtificialIntelligenceInterface
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.direction.DirectionalCompositeInterface
% import org.allbinary.direction.DirectionalInterface
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.game.combat.destroy.event.DestroyedEvent
% import org.allbinary.game.combat.destroy.event.DestroyedEventHandler
% import org.allbinary.game.combat.destroy.event.DestroyedEventListenerInterface
% import org.allbinary.game.identification.GameGroup
% import org.allbinary.game.input.GameInput
% import org.allbinary.game.physics.velocity.BasicVelocityProperties
% import org.allbinary.game.physics.velocity.VelocityInterfaceCompositeInterface
% import org.allbinary.game.tracking.TrackingEvent
% import org.allbinary.game.tracking.TrackingEventHandler
% import org.allbinary.game.tracking.TrackingEventListenerInterface
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.logic.communication.log.ForcedLogUtil
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.EventStrings
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.time.GameTickTimeDelayHelper
% import org.allbinary.time.GameTickTimeDelayHelperFactory
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('DiveAndDirectionalTrackingAI').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TrackingEventListenerInterface
% implements DestroyedEventListenerInterface
-allbinary_super(['BasicAI']).
-allbinary_implements(['TrackingEventListenerInterface', 'DestroyedEventListenerInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicAI', Function, Arguments).

init_fields(This) ->
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
    erlang:put({This, directionFactory}, 'DirectionFactory':getInstance()),
    erlang:put({This, gameTickTimeDelayHelper}, 'GameTickTimeDelayHelperFactory':getInstance()),
    erlang:put({This, timeDelayHelper}, 'TimeDelayHelper':new(500)),
    erlang:put({This, list}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, directionalInterface, undefined),
    allbinary_java:init_field(This, velocityInterface, undefined),
    erlang:put({This, directionToKeyMap}, array:from_list([erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT')), erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')), erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')), erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))])),
    allbinary_java:init_field(This, initialDropped, false),
    allbinary_java:init_field(This, diveP, false),
    erlang:put({This, directionOfTarget}, 'Direction':getInstance(0)),
    erlang:put({This, 'MIN_DISTANCE'}, 40),
    erlang:put({This, lastTrackingLayerInterface}, erlang:get(allbinary_java:static_key('AllBinaryLayer', 'NULL_ALLBINARY_LAYER'))),
    allbinary_java:init_field(This, artificialIntelligenceInterface, undefined),
    allbinary_java:init_field(This, aiVistor, undefined),
    erlang:put({This, lastDirection}, erlang:get({'DirectionFactory':getInstance(), 'NO_DIRECTION'})),
    ok.


new(OwnerLayerInterface, ArtificialIntelligenceInterface, GameInput, Visitor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, OwnerLayerInterface, ArtificialIntelligenceInterface, GameInput, Visitor),
    This.

'$init'(This, OwnerLayerInterface, ArtificialIntelligenceInterface, GameInput, Visitor) ->
        'BasicAI':'$init'(This, OwnerLayerInterface, GameInput),
        init_fields(This),
        erlang:put({This, aiVistor}, Visitor),
        erlang:put({This, artificialIntelligenceInterface}, ArtificialIntelligenceInterface),
        DirectionalCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, directionalInterface}, (erlang:get({DirectionalCompositeInterface, '$class'})):getDirectionalInterface(DirectionalCompositeInterface)),
        VelocityInterfaceCompositeInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        erlang:put({This, velocityInterface}, (erlang:get({VelocityInterfaceCompositeInterface, '$class'})):getVelocityProperties(VelocityInterfaceCompositeInterface)),
        (fun(Target_N67566) -> (erlang:get({Target_N67566, '$class'})):addListenerInterface(Target_N67566, This) end)('DestroyedEventHandler':getInstance()),
        (erlang:get({This, '$class'})):init(This).

% throws Exception
processAI(This, AllBinaryLayerManager) ->
        case (erlang:get({This, '$class'})):isBeyondTarget(This) of
            true ->
            (erlang:get({This, '$class'})):init(This),
            (fun(Target_N67742) -> (erlang:get({Target_N67742, '$class'})):zero(Target_N67742) end)(erlang:get({This, velocityInterface}));
            false -> ok
        end,
        case (not erlang:get({This, diveP})) of
            true ->
            (erlang:get({This, '$class'})):target(This, AllBinaryLayerManager);
            false ->
            (erlang:get({This, '$class'})):dive(This),
            (erlang:get({This, '$class'})):attack(This)
        end,
        (fun(Target_N67862) -> (erlang:get({Target_N67862, '$class'})):clear(Target_N67862) end)(erlang:get({This, list})).

init(This) ->
        erlang:put({This, diveP}, false),
        erlang:put({This, directionOfTarget}, erlang:get({'DirectionFactory':getInstance(), 'NOT_BORDERED_WITH'})),
        (fun(Target_N68024) -> (erlang:get({Target_N68024, '$class'})):addListenerInterface(Target_N68024, This) end)('TrackingEventHandler':getInstance()).

% throws Exception
target(This, AllBinaryLayerManager) ->
        try
        case ((fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):size(Target_N68087) end)(erlang:get({This, list})) =:= 0) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        LastTrackingEvent = (fun(Target_N68136) -> (erlang:get({Target_N68136, '$class'})):removeAt(Target_N68136, 0) end)(erlang:get({This, list})),
        erlang:put({This, lastTrackingLayerInterface}, (erlang:get({LastTrackingEvent, '$class'})):getLayerInterface(LastTrackingEvent)),
        LayerInterface = erlang:get({This, lastTrackingLayerInterface}),
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        GroupArray = (erlang:get({LayerInterface, '$class'})):getGroupInterface(LayerInterface),
        OwnerGroupArray = (erlang:get({OwnerLayerInterface, '$class'})):getGroupInterface(OwnerLayerInterface),
        case (GroupArray =:= OwnerGroupArray) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        X = (fun(Target_N68461) -> (erlang:get({Target_N68461, '$class'})):getXP(Target_N68461) end)(erlang:get({This, lastTrackingLayerInterface})),
        Y = (fun(Target_N68503) -> (erlang:get({Target_N68503, '$class'})):getYP(Target_N68503) end)(erlang:get({This, lastTrackingLayerInterface})),
        YDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) - Y) - (erlang:get({OwnerLayerInterface, '$class'})):getHeight(OwnerLayerInterface)),
        XDistance = (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) - X) - (erlang:get({OwnerLayerInterface, '$class'})):getWidth(OwnerLayerInterface)),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case ((fun(Target_N68745) -> (erlang:get({Target_N68745, '$class'})):abs(Target_N68745, YDistance) end)(erlang:get({This, mathUtil})) > (fun(Target_N68775) -> (erlang:get({Target_N68775, '$class'})):abs(Target_N68775, XDistance) end)(erlang:get({This, mathUtil}))) of
            true ->
            case (YDistance > erlang:get({This, 'MIN_DISTANCE'})) of
                true ->
                erlang:put({This, directionOfTarget}, erlang:get({DirectionFactory, 'UP'}));
                false ->
                case (YDistance < (-erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                erlang:put({This, directionOfTarget}, erlang:get({DirectionFactory, 'DOWN'}));
                false -> ok
            end
            end;
            false ->
            case (XDistance > erlang:get({This, 'MIN_DISTANCE'})) of
                true ->
                erlang:put({This, directionOfTarget}, erlang:get({DirectionFactory, 'LEFT'}));
                false ->
                case (XDistance < (-erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                erlang:put({This, directionOfTarget}, erlang:get({DirectionFactory, 'RIGHT'}));
                false -> ok
            end
            end
        end,
        case ((not erlang:get({This, initialDropped})) andalso (erlang:get({This, directionOfTarget}) =/= erlang:get({DirectionFactory, 'NOT_BORDERED_WITH'}))) of
            true ->
            (erlang:get({This, '$class'})):drop(This);
            false -> ok
        end,
        case erlang:get({This, initialDropped}) of
            true ->
            case ((erlang:get({This, directionOfTarget}) =:= erlang:get({DirectionFactory, 'UP'})) orelse (erlang:get({This, directionOfTarget}) =:= erlang:get({DirectionFactory, 'DOWN'}))) of
                true ->
                (erlang:get({This, '$class'})):verticalTargeting(This, X);
                false ->
                case ((erlang:get({This, directionOfTarget}) =:= erlang:get({DirectionFactory, 'LEFT'})) orelse (erlang:get({This, directionOfTarget}) =:= erlang:get({DirectionFactory, 'RIGHT'}))) of
                true ->
                (erlang:get({This, '$class'})):horizontalTargeting(This, Y);
                false ->
                (fun(Target_N69365) -> (erlang:get({Target_N69365, '$class'})):processAI(Target_N69365, AllBinaryLayerManager) end)(erlang:get({This, artificialIntelligenceInterface}))
            end
            end;
            false -> ok
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
verticalTargeting(This, X) when is_integer(X) ->
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        case ((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) < X) of
            true ->
            (erlang:get({This, '$class'})):moveRight(This);
            false -> ok
        end,
        case ((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) > X) of
            true ->
            (erlang:get({This, '$class'})):moveLeft(This);
            false -> ok
        end,
        case (((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) > (X - 3)) andalso ((erlang:get({OwnerLayerInterface, '$class'})):getXP(OwnerLayerInterface) < (X + 3))) of
            true ->
            (erlang:get({This, '$class'})):setDive(This);
            false -> ok
        end;
verticalTargeting(This, Argument1) ->
    'BasicAI':verticalTargeting(This, Argument1).

% throws Exception
horizontalTargeting(This, Y) when is_integer(Y) ->
        OwnerLayerInterface = (erlang:get({This, '$class'})):getOwnerLayerInterface(This),
        case ((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) < Y) of
            true ->
            (erlang:get({This, '$class'})):moveDown(This);
            false -> ok
        end,
        case ((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) > Y) of
            true ->
            (erlang:get({This, '$class'})):moveUp(This);
            false -> ok
        end,
        case (((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) > (Y - 3)) andalso ((erlang:get({OwnerLayerInterface, '$class'})):getYP(OwnerLayerInterface) < (Y + 3))) of
            true ->
            (erlang:get({This, '$class'})):setDive(This);
            false -> ok
        end;
horizontalTargeting(This, Argument1) ->
    'BasicAI':horizontalTargeting(This, Argument1).

setDive(This) ->
        erlang:put({This, diveP}, true),
        (fun(Target_N70170) -> (erlang:get({Target_N70170, '$class'})):zero(Target_N70170) end)(erlang:get({This, velocityInterface})),
        (fun(Target_N70197) -> (erlang:get({Target_N70197, '$class'})):removeListener(Target_N70197, This) end)('TrackingEventHandler':getInstance()).

% throws Exception
moveRight(This) ->
        (erlang:get({This, '$class'})):setLastDirection(This, erlang:get({erlang:get({This, directionFactory}), 'RIGHT'})),
        (fun(Target_N70293) -> (erlang:get({Target_N70293, '$class'})):setFrameByDirection(Target_N70293, erlang:get({This, lastDirection})) end)(erlang:get({This, directionalInterface})),
        (fun(Target_N70330) -> (erlang:get({Target_N70330, '$class'})):visit(Target_N70330, This) end)(erlang:get({This, aiVistor})).

% throws Exception
moveLeft(This) ->
        (erlang:get({This, '$class'})):setLastDirection(This, erlang:get({erlang:get({This, directionFactory}), 'LEFT'})),
        (fun(Target_N70432) -> (erlang:get({Target_N70432, '$class'})):setFrameByDirection(Target_N70432, erlang:get({This, lastDirection})) end)(erlang:get({This, directionalInterface})),
        (fun(Target_N70469) -> (erlang:get({Target_N70469, '$class'})):visit(Target_N70469, This) end)(erlang:get({This, aiVistor})).

% throws Exception
moveDown(This) ->
        (erlang:get({This, '$class'})):setLastDirection(This, erlang:get({erlang:get({This, directionFactory}), 'DOWN'})),
        (fun(Target_N70571) -> (erlang:get({Target_N70571, '$class'})):setFrameByDirection(Target_N70571, erlang:get({This, lastDirection})) end)(erlang:get({This, directionalInterface})),
        (fun(Target_N70608) -> (erlang:get({Target_N70608, '$class'})):visit(Target_N70608, This) end)(erlang:get({This, aiVistor})).

% throws Exception
moveUp(This) ->
        (erlang:get({This, '$class'})):setLastDirection(This, erlang:get({erlang:get({This, directionFactory}), 'UP'})),
        (fun(Target_N70710) -> (erlang:get({Target_N70710, '$class'})):setFrameByDirection(Target_N70710, erlang:get({This, lastDirection})) end)(erlang:get({This, directionalInterface})),
        (fun(Target_N70747) -> (erlang:get({Target_N70747, '$class'})):visit(Target_N70747, This) end)(erlang:get({This, aiVistor})).

% throws Exception
dive(This) ->
        (fun(Target_N70812) -> (erlang:get({Target_N70812, '$class'})):setFrameByDirection(Target_N70812, erlang:get({This, directionOfTarget})) end)(erlang:get({This, directionalInterface})),
        (fun(Target_N70849) -> (erlang:get({Target_N70849, '$class'})):visit(Target_N70849, This) end)(erlang:get({This, aiVistor})).

% throws Exception
attack(This) ->
        'BasicAI':processKeyAI(This, erlang:get(allbinary_java:static_key('MidpCanvas', 'KEY_NUM1'))).

% throws Exception
drop(This) ->
        case (fun(Target_N70985) -> (erlang:get({Target_N70985, '$class'})):isTime(Target_N70985, erlang:get({erlang:get({This, gameTickTimeDelayHelper}), startTime})) end)(erlang:get({This, timeDelayHelper})) of
            true ->
            erlang:put({This, initialDropped}, true),
            (fun(Target_N71058) -> (erlang:get({Target_N71058, '$class'})):visit(Target_N71058, This) end)(erlang:get({This, aiVistor}));
            false -> ok
        end.

isBeyondTarget(This) ->
        try
        case (erlang:get({This, directionOfTarget}) =:= erlang:get({erlang:get({This, directionFactory}), 'DOWN'})) of
            true ->
            case ((fun(Target_N71609) -> (erlang:get({Target_N71609, '$class'})):getYP(Target_N71609) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)) > ((fun(Target_N71632) -> (erlang:get({Target_N71632, '$class'})):getYP(Target_N71632) end)(erlang:get({This, lastTrackingLayerInterface})) + erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            case (erlang:get({This, directionOfTarget}) =:= erlang:get({erlang:get({This, directionFactory}), 'UP'})) of
            true ->
            case ((fun(Target_N71508) -> (erlang:get({Target_N71508, '$class'})):getYP(Target_N71508) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)) < ((fun(Target_N71531) -> (erlang:get({Target_N71531, '$class'})):getYP(Target_N71531) end)(erlang:get({This, lastTrackingLayerInterface})) + erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            case (erlang:get({This, directionOfTarget}) =:= erlang:get({erlang:get({This, directionFactory}), 'RIGHT'})) of
            true ->
            case ((fun(Target_N71407) -> (erlang:get({Target_N71407, '$class'})):getXP(Target_N71407) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)) > ((fun(Target_N71430) -> (erlang:get({Target_N71430, '$class'})):getXP(Target_N71430) end)(erlang:get({This, lastTrackingLayerInterface})) + erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            case (erlang:get({This, directionOfTarget}) =:= erlang:get({erlang:get({This, directionFactory}), 'LEFT'})) of
            true ->
            case ((fun(Target_N71306) -> (erlang:get({Target_N71306, '$class'})):getXP(Target_N71306) end)((erlang:get({This, '$class'})):getOwnerLayerInterface(This)) < ((fun(Target_N71329) -> (erlang:get({Target_N71329, '$class'})):getXP(Target_N71329) end)(erlang:get({This, lastTrackingLayerInterface})) + erlang:get({This, 'MIN_DISTANCE'}))) of
                true ->
                throw({'$return', true});
                false ->
                throw({'$return', false})
            end;
            false ->
            throw({'$return', false})
        end
        end
        end
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

onEvent(This, EventObject) ->
        'ForcedLogUtil':log(erlang:get({'EventStrings':getInstance(), 'PERFORMANCE_MESSAGE'}), This).

onMovement(This, TrackingEvent) ->
        (fun(Target_N71833) -> (erlang:get({Target_N71833, '$class'})):add(Target_N71833, TrackingEvent) end)(erlang:get({This, list})).

onDestroyed(This, DestroyedEvent) ->
        case ((erlang:get({This, '$class'})):getOwnerLayerInterface(This) =:= (erlang:get({DestroyedEvent, '$class'})):getLayerInterface(DestroyedEvent)) of
            true ->
            (fun(Target_N71963) -> (erlang:get({Target_N71963, '$class'})):removeListener(Target_N71963, This) end)('TrackingEventHandler':getInstance()),
            (fun(Target_N71997) -> (erlang:get({Target_N71997, '$class'})):removeListener(Target_N71997, This) end)('DestroyedEventHandler':getInstance());
            false -> ok
        end.

setLastDirection(This, LastDirection) ->
        erlang:put({This, lastDirection}, LastDirection),
        Value = (fun(Target_N72126) -> (erlang:get({Target_N72126, '$class'})):getValue(Target_N72126) end)((erlang:get({This, '$class'})):getLastDirection(This)),
        case (Value < 4) of
            true ->
            'BasicAI':setLastKey(This, array:get(Value, erlang:get({This, directionToKeyMap})));
            false -> ok
        end.

setLastKey(This, LastKey) when is_integer(LastKey) ->
        'BasicAI':setLastKey(This, LastKey),
        case ((erlang:get({This, '$class'})):getLastKey(This) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
            true ->
            erlang:put({This, lastDirection}, erlang:get({'DirectionFactory':getInstance(), 'LEFT'}));
            false ->
            case ((erlang:get({This, '$class'})):getLastKey(This) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN'))) of
            true ->
            erlang:put({This, lastDirection}, erlang:get({'DirectionFactory':getInstance(), 'DOWN'}));
            false ->
            case ((erlang:get({This, '$class'})):getLastKey(This) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))) of
            true ->
            erlang:put({This, lastDirection}, erlang:get({'DirectionFactory':getInstance(), 'UP'}));
            false ->
            case ((erlang:get({This, '$class'})):getLastKey(This) =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
            true ->
            erlang:put({This, lastDirection}, erlang:get({'DirectionFactory':getInstance(), 'RIGHT'}));
            false -> ok
        end
        end
        end
        end;
setLastKey(This, Argument1) ->
    'BasicAI':setLastKey(This, Argument1).

getLastDirection(This) ->
        erlang:get({This, lastDirection}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'BasicAI':toString(This)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " LastDirection: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N72870) -> (erlang:get({Target_N72870, '$class'})):toString(Target_N72870, (erlang:get({This, '$class'})):getLastDirection(This)) end)('StringUtil':getInstance())),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

