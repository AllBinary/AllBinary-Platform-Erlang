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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.Canvas
% import javax.microedition.lcdui.Command
% import org.allbinary.game.commands.GameCommandsFactory
% import org.allbinary.game.configuration.feature.Features
% import org.allbinary.game.configuration.feature.InputFeatureFactory
% import org.allbinary.game.input.event.GameKeyEvent
% import org.allbinary.game.input.event.GameKeyEventFactory
% import org.allbinary.game.layer.SWTUtil
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.graphics.form.CommandCurrentSelectionForm
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.opengles.OpenGLFeatureFactory
% import org.allbinary.input.motion.gesture.MotionGestureInput
% import org.allbinary.input.motion.gesture.TouchMotionGestureFactory
% import org.allbinary.input.motion.gesture.observer.MotionGestureEvent
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.media.audio.PrimaryPlayerQueueFactory
% import org.allbinary.media.audio.SelectSound
% import org.allbinary.thread.PrimaryThreadPool
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList

-module('CommandFormInputProcessor').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicMenuInputProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicMenuInputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'MOTION_GESTURE_SOURCE_ID'}, erlang:get({'GameKeyEventFactory':getInstance(), 'MOTION_GESTURE_SOURCE_ID'})),
    erlang:put({This, 'CLICK_DELAY'}, 150),
    erlang:put({This, clickTimeHelper}, 'TimeDelayHelper':new(erlang:get({This, 'CLICK_DELAY'}))),
    erlang:put({This, 'DOUBLE_CLICK_DELAY'}, 1200),
    erlang:put({This, doubleClickTimeHelper}, 'TimeDelayHelper':new(erlang:get({This, 'DOUBLE_CLICK_DELAY'}))),
    erlang:put({This, isSingleKeyProcessing}, (fun(Target_N66534) -> (erlang:get({Target_N66534, '$class'})):isSingleKeyProcessing(Target_N66534) end)('InputFeatureFactory':getInstance())),
    allbinary_java:init_field(This, form, undefined),
    erlang:put({This, hasPressed}, false),
    erlang:put({This, 'PROCESS_COMMAND'}, "processCommand"),
    erlang:put({This, 'NAME_LABEL'}, " ScrollSelectionForm: "),
    ok.


new(GameKeyEventList, PlayerInputId, GameCanvas, Form) when is_integer(PlayerInputId) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameKeyEventList, PlayerInputId, GameCanvas, Form),
    This.

'$init'(This, GameKeyEventList, PlayerInputId, GameCanvas, Form) when is_integer(PlayerInputId) ->
        'BasicMenuInputProcessor':'$init'(This, GameKeyEventList, PlayerInputId, GameCanvas),
        init_fields(This),
        erlang:put({This, form}, Form).

% throws Exception
processInput(This, Key) when is_integer(Key) ->
        try
        case ((((Key =:= erlang:get(allbinary_java:static_key('Canvas', 'LEFT'))) orelse (Key =:= erlang:get(allbinary_java:static_key('Canvas', 'RIGHT')))) orelse (Key =:= erlang:get(allbinary_java:static_key('Canvas', 'UP')))) orelse (Key =:= erlang:get(allbinary_java:static_key('Canvas', 'DOWN')))) of
            true ->
            (fun(Target_N67070) -> (erlang:get({Target_N67070, '$class'})):add(Target_N67070, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
            (fun(Target_N67121) -> (erlang:get({Target_N67121, '$class'})):processInputKey(Target_N67121, Key) end)(erlang:get({This, form})),
            throw({'$return', 1});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('Canvas', 'FIRE'))) of
            true ->
            (fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):add(Target_N66988, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
            throw({'$return', (erlang:get({This, '$class'})):processCommand(This)});
            false -> ok
        end
        end,
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processInput(This, Argument1) ->
    'BasicMenuInputProcessor':processInput(This, Argument1).

processCommand(This) ->
        try
        CommandCurrentSelectionForm = erlang:get({This, form}),
        Command = (erlang:get({CommandCurrentSelectionForm, '$class'})):getSelectedCommand(CommandCurrentSelectionForm),
        (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):putF(Target_N67383, (erlang:get({Command, '$class'})):toString(Command), This, erlang:get({This, 'PROCESS_COMMAND'})) end)(erlang:get({This, logUtil})),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'}))) andalso (Command =/= erlang:get({'GameCommandsFactory':getInstance(), 'EXIT_COMMAND'}))) of
            true ->
            (fun(Target_N67713) -> (erlang:get({Target_N67713, '$class'})):run(Target_N67713) end)('CommandRunnable':new(This, Command));
            false ->
            (fun(Target_N67649) -> (erlang:get({Target_N67649, '$class'})):runTask(Target_N67649, 'CommandRunnable':new(This, Command)) end)('PrimaryThreadPool':getInstance())
        end,
        case (Command =:= erlang:get({'GameCommandsFactory':getInstance(), 'QUIT_COMMAND'})) of
            true ->
            throw({'$return', (-1)});
            false ->
            throw({'$return', 1})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processInputList(This) ->
        try
        try
            MotionInputsIndex = (erlang:get({This, '$class'})):processMotionInputs(This),
            List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
            Size = (erlang:get({List, '$class'})):size(List),
            erlang:put({local, ?MODULE, 'N67845', key}, 0),
            erlang:put({local, ?MODULE, 'N67845', gameKeyEvent}, undefined),
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67845', gameKeyEvent}, array:get(Index, erlang:get({List, objectArray}))),
                erlang:put({local, ?MODULE, 'N67845', key}, (fun(Target_N68131) -> (erlang:get({Target_N68131, '$class'})):getKey(Target_N68131) end)(erlang:get({local, ?MODULE, 'N67845', gameKeyEvent}))),
                case ((fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):getSourceId(Target_N68156) end)(erlang:get({local, ?MODULE, 'N67845', gameKeyEvent})) =/= erlang:get({This, 'MOTION_GESTURE_SOURCE_ID'})) of
                    true ->
                    case ((erlang:get({This, '$class'})):processInput(This, erlang:get({local, ?MODULE, 'N67845', key})) =:= 1) of
                        true ->
                        throw('$break');
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size - 1)) catch throw:'$break' -> ok end,
            (erlang:get({This, '$class'})):clear(This),
            case ((Size > 0) orelse (MotionInputsIndex >= 0)) of
                true ->
                throw({'$return', 1});
                false ->
                throw({'$return', (-1)})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68419) -> (erlang:get({Target_N68419, '$class'})):put(Target_N68419, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMotionInputs(This) ->
        LastIndex = ((fun(Target_N68596) -> (erlang:get({Target_N68596, '$class'})):size(Target_N68596) end)(erlang:get({This, motionGestureEventList})) - 1),
        case (LastIndex >= 0) of
            true ->
            MotionGestureEvent = array:get(LastIndex, erlang:get({erlang:get({This, motionGestureEventList}), objectArray})),
            (erlang:get({This, '$class'})):processMotionInput(This, MotionGestureEvent);
            false -> ok
        end,
        (fun(Target_N68770) -> (erlang:get({Target_N68770, '$class'})):clear(Target_N68770) end)(erlang:get({This, motionGestureEventList})),
        LastIndex.

% throws Exception
processMotionInput(This, MotionGestureEvent) ->
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        MotionGestureInput = (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent),
        case (MotionGestureInput =:= erlang:get({TouchMotionGestureFactory, 'RELEASED'})) of
            true ->
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N69137) -> (erlang:get({Target_N69137, '$class'})):isInForm(Target_N69137, Point) end)(erlang:get({This, form})) of
                true ->
                Index = (fun(Target_N69190) -> (erlang:get({Target_N69190, '$class'})):getSelectedIndexForPoint(Target_N69190, Point) end)(erlang:get({This, form})),
                case (Index =/= (-1)) of
                    true ->
                    (fun(Target_N69268) -> (erlang:get({Target_N69268, '$class'})):add(Target_N69268, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
                    case (Index =:= (fun(Target_N69331) -> (erlang:get({Target_N69331, '$class'})):getSelectedIndex(Target_N69331) end)(erlang:get({This, form}))) of
                        true ->
                        case (fun(Target_N69400) -> (erlang:get({Target_N69400, '$class'})):isTimeTNT(Target_N69400) end)(erlang:get({This, clickTimeHelper})) of
                            true ->
                            (erlang:get({This, '$class'})):processCommand(This);
                            false -> ok
                        end;
                        false ->
                        (fun(Target_N69359) -> (erlang:get({Target_N69359, '$class'})):setSelectedIndex(Target_N69359, Index) end)(erlang:get({This, form}))
                    end;
                    false ->
                    ok
                end;
                false -> ok
            end,
            case erlang:get({This, hasPressed}) of
                true ->
                case (not (fun(Target_N69477) -> (erlang:get({Target_N69477, '$class'})):isTimeTNT(Target_N69477) end)(erlang:get({This, doubleClickTimeHelper}))) of
                    true ->
                    (fun(Target_N69505) -> (erlang:get({Target_N69505, '$class'})):putF(Target_N69505, "Double Press", This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_MOTION_INPUT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({This, '$class'})):processCommand(This);
                    false -> ok
                end,
                erlang:put({erlang:get({This, doubleClickTimeHelper}), delay}, erlang:get({This, 'DOUBLE_CLICK_DELAY'})),
                (fun(Target_N69614) -> (erlang:get({Target_N69614, '$class'})):setStartTimeTNT(Target_N69614) end)(erlang:get({This, doubleClickTimeHelper}));
                false -> ok
            end,
            erlang:put({This, hasPressed}, false);
            false ->
            case (MotionGestureInput =:= erlang:get({TouchMotionGestureFactory, 'PRESSED'})) of
            true ->
            erlang:put({erlang:get({This, doubleClickTimeHelper}), delay}, 0),
            erlang:put({This, hasPressed}, true);
            false -> ok
        end
        end.

toString(This) ->
        (fun(Target_N69772) -> (erlang:get({Target_N69772, '$class'})):toString(Target_N69772) end)((fun(Target_N69779) -> (erlang:get({Target_N69779, '$class'})):append(Target_N69779, (fun(Target_N69844) -> (erlang:get({Target_N69844, '$class'})):toString(Target_N69844) end)(erlang:get({This, form}))) end)((fun(Target_N69786) -> (erlang:get({Target_N69786, '$class'})):append(Target_N69786, erlang:get({This, 'NAME_LABEL'})) end)((fun(Target_N69793) -> (erlang:get({Target_N69793, '$class'})):append(Target_N69793, 'BasicMenuInputProcessor':toString(This)) end)('StringMaker':new())))).

