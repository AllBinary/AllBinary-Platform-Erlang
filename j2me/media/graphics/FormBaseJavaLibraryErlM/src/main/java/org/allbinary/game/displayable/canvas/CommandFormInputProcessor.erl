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
% import javax.microedition.lcdui.MidpCanvas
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
    erlang:put({This, isSingleKeyProcessing}, (fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):isSingleKeyProcessing(Target_N66535) end)('InputFeatureFactory':getInstance())),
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
        case ((((Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP')))) orelse (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN')))) of
            true ->
            (fun(Target_N67076) -> (erlang:get({Target_N67076, '$class'})):add(Target_N67076, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
            (fun(Target_N67127) -> (erlang:get({Target_N67127, '$class'})):processInputKey(Target_N67127, Key) end)(erlang:get({This, form})),
            throw({'$return', 1});
            false ->
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'FIRE'))) of
            true ->
            (fun(Target_N66994) -> (erlang:get({Target_N66994, '$class'})):add(Target_N66994, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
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
        (fun(Target_N67389) -> (erlang:get({Target_N67389, '$class'})):putF(Target_N67389, (erlang:get({Command, '$class'})):toString(Command), This, erlang:get({This, 'PROCESS_COMMAND'})) end)(erlang:get({This, logUtil})),
        Features = 'Features':getInstance(),
        OpenGLFeatureFactory = 'OpenGLFeatureFactory':getInstance(),
        case ((erlang:get(allbinary_java:static_key('SWTUtil', isSWT)) andalso (erlang:get({Features, '$class'})):isFeature(Features, erlang:get({OpenGLFeatureFactory, 'OPENGL'}))) andalso (Command =/= erlang:get({'GameCommandsFactory':getInstance(), 'EXIT_COMMAND'}))) of
            true ->
            (fun(Target_N67719) -> (erlang:get({Target_N67719, '$class'})):run(Target_N67719) end)('CommandRunnable':new(This, Command));
            false ->
            (fun(Target_N67655) -> (erlang:get({Target_N67655, '$class'})):runTask(Target_N67655, 'CommandRunnable':new(This, Command)) end)('PrimaryThreadPool':getInstance())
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
            erlang:put({local, ?MODULE, 'N67851', key}, 0),
            erlang:put({local, ?MODULE, 'N67851', gameKeyEvent}, undefined),
            try lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67851', gameKeyEvent}, array:get(Index, erlang:get({List, objectArray}))),
                erlang:put({local, ?MODULE, 'N67851', key}, (fun(Target_N68137) -> (erlang:get({Target_N68137, '$class'})):getKey(Target_N68137) end)(erlang:get({local, ?MODULE, 'N67851', gameKeyEvent}))),
                case ((fun(Target_N68162) -> (erlang:get({Target_N68162, '$class'})):getSourceId(Target_N68162) end)(erlang:get({local, ?MODULE, 'N67851', gameKeyEvent})) =/= erlang:get({This, 'MOTION_GESTURE_SOURCE_ID'})) of
                    true ->
                    case ((erlang:get({This, '$class'})):processInput(This, erlang:get({local, ?MODULE, 'N67851', key})) =:= 1) of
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
            (fun(Target_N68425) -> (erlang:get({Target_N68425, '$class'})):put(Target_N68425, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_INPUT'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (-1)})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processMotionInputs(This) ->
        LastIndex = ((fun(Target_N68602) -> (erlang:get({Target_N68602, '$class'})):size(Target_N68602) end)(erlang:get({This, motionGestureEventList})) - 1),
        case (LastIndex >= 0) of
            true ->
            MotionGestureEvent = array:get(LastIndex, erlang:get({erlang:get({This, motionGestureEventList}), objectArray})),
            (erlang:get({This, '$class'})):processMotionInput(This, MotionGestureEvent);
            false -> ok
        end,
        (fun(Target_N68776) -> (erlang:get({Target_N68776, '$class'})):clear(Target_N68776) end)(erlang:get({This, motionGestureEventList})),
        LastIndex.

% throws Exception
processMotionInput(This, MotionGestureEvent) ->
        TouchMotionGestureFactory = 'TouchMotionGestureFactory':getInstance(),
        MotionGestureInput = (erlang:get({MotionGestureEvent, '$class'})):getMotionGesture(MotionGestureEvent),
        case (MotionGestureInput =:= erlang:get({TouchMotionGestureFactory, 'RELEASED'})) of
            true ->
            Point = (erlang:get({MotionGestureEvent, '$class'})):getCurrentPoint(MotionGestureEvent),
            case (fun(Target_N69143) -> (erlang:get({Target_N69143, '$class'})):isInForm(Target_N69143, Point) end)(erlang:get({This, form})) of
                true ->
                Index = (fun(Target_N69196) -> (erlang:get({Target_N69196, '$class'})):getSelectedIndexForPoint(Target_N69196, Point) end)(erlang:get({This, form})),
                case (Index =/= (-1)) of
                    true ->
                    (fun(Target_N69274) -> (erlang:get({Target_N69274, '$class'})):add(Target_N69274, 'SelectSound':getInstance()) end)('PrimaryPlayerQueueFactory':getInstance()),
                    case (Index =:= (fun(Target_N69337) -> (erlang:get({Target_N69337, '$class'})):getSelectedIndex(Target_N69337) end)(erlang:get({This, form}))) of
                        true ->
                        case (fun(Target_N69406) -> (erlang:get({Target_N69406, '$class'})):isTimeTNT(Target_N69406) end)(erlang:get({This, clickTimeHelper})) of
                            true ->
                            (erlang:get({This, '$class'})):processCommand(This);
                            false -> ok
                        end;
                        false ->
                        (fun(Target_N69365) -> (erlang:get({Target_N69365, '$class'})):setSelectedIndex(Target_N69365, Index) end)(erlang:get({This, form}))
                    end;
                    false ->
                    ok
                end;
                false -> ok
            end,
            case erlang:get({This, hasPressed}) of
                true ->
                case (not (fun(Target_N69483) -> (erlang:get({Target_N69483, '$class'})):isTimeTNT(Target_N69483) end)(erlang:get({This, doubleClickTimeHelper}))) of
                    true ->
                    (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):putF(Target_N69511, "Double Press", This, erlang:get({erlang:get({This, gameInputStrings}), 'PROCESS_MOTION_INPUT'})) end)(erlang:get({This, logUtil})),
                    (erlang:get({This, '$class'})):processCommand(This);
                    false -> ok
                end,
                erlang:put({erlang:get({This, doubleClickTimeHelper}), delay}, erlang:get({This, 'DOUBLE_CLICK_DELAY'})),
                (fun(Target_N69620) -> (erlang:get({Target_N69620, '$class'})):setStartTimeTNT(Target_N69620) end)(erlang:get({This, doubleClickTimeHelper}));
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
        (fun(Target_N69778) -> (erlang:get({Target_N69778, '$class'})):toString(Target_N69778) end)((fun(Target_N69785) -> (erlang:get({Target_N69785, '$class'})):append(Target_N69785, (fun(Target_N69850) -> (erlang:get({Target_N69850, '$class'})):toString(Target_N69850) end)(erlang:get({This, form}))) end)((fun(Target_N69792) -> (erlang:get({Target_N69792, '$class'})):append(Target_N69792, erlang:get({This, 'NAME_LABEL'})) end)((fun(Target_N69799) -> (erlang:get({Target_N69799, '$class'})):append(Target_N69799, 'BasicMenuInputProcessor':toString(This)) end)('StringMaker':new())))).

