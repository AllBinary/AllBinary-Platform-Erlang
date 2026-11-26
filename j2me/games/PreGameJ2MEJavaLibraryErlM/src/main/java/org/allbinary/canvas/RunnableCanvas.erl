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
% package org.allbinary.canvas
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.TsUtil
% import org.allbinary.game.displayable.canvas.NullWaitGameRunnable
% import org.allbinary.graphics.displayable.MyCanvas
% import org.allbinary.logic.ABSystemWrapper
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.NullThread
% import org.allbinary.thread.RunnableInterface
% import org.allbinary.thread.ThreadObjectUtil
% import org.allbinary.time.TimeDelayHelper
% import org.allbinary.util.BasicArrayList

-module('RunnableCanvas').
-allbinary_package('org.allbinary.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RunnableInterface
-allbinary_super(['MyCanvas']).
-allbinary_implements(['RunnableInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('MyCanvas', Function, Arguments).

init_fields(This) ->
    erlang:put({This, nullUtil}, 'NullUtil':getInstance()),
    erlang:put({This, stdUtil}, 'StdUtil':getInstance()),
    erlang:put({This, systemWrapper}, 'ABSystemWrapper':getInstance()),
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, thread}, erlang:get(allbinary_java:static_key('NullThread', 'NULL_THREAD'))),
    erlang:put({This, currentThread}, erlang:get(allbinary_java:static_key('NullThread', 'NULL_THREAD'))),
    allbinary_java:init_field(This, running, false),
    erlang:put({This, loopTimeHelper}, 'TimeDelayHelper':new(erlang:get({'NullWaitGameRunnable':getInstance(), 'WAIT'}))),
    erlang:put({This, runnableCanvasRefreshHelper}, 'Processor':getInstance()),
    erlang:put({This, commonLabels}, 'CommonLabels':getInstance()),
    erlang:put({This, threadObjectUtil}, 'ThreadObjectUtil':getInstance()),
    erlang:put({This, 'SET_RUNNING'}, "setRunning"),
    erlang:put({This, 'IS_RUNNING'}, "isRunning"),
    erlang:put({This, 'THREAD'}, "Thread: "),
    erlang:put({This, 'NOT_EQUAL'}, " != "),
    erlang:put({This, 'PAUSE_SLEEP'}, "pause sleep"),
    erlang:put({This, 'START_PAUSE'}, "start pause - game thread sleep at: "),
    erlang:put({This, 'END_PAUSE'}, "end pause - game thread sleep at: "),
    erlang:put({This, 'PROCESS_LOOP_SLEEP'}, "processLoopSleep"),
    erlang:put({This, pauseWait}, 0),
    erlang:put({This, notified}, false),
    ok.


new(CommandListener, ChildNameList, HasParam) when is_boolean(HasParam) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, CommandListener, ChildNameList, HasParam),
    This.

'$init'(This, CommandListener, ChildNameList, HasParam) when is_boolean(HasParam) ->
        'MyCanvas':'$init'(This, erlang:get({'CommonStrings':getInstance(), 'UNKNOWN'}), ChildNameList),
        init_fields(This),
        (fun(Target_N66928) -> (erlang:get({Target_N66928, '$class'})):putF(Target_N66928, (fun(Target_N66948) -> (erlang:get({Target_N66948, '$class'})):toString(Target_N66948) end)((fun(Target_N66955) -> (erlang:get({Target_N66955, '$class'})):appendint(Target_N66955, trunc(erlang:get({erlang:get({This, loopTimeHelper}), delay}))) end)((fun(Target_N66962) -> (erlang:get({Target_N66962, '$class'})):append(Target_N66962, "RunnableCanvas delay: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        erlang:put({This, runnableCanvasRefreshHelper}, 'RunnableCanvasRefreshHelper':new(This)),
        case (CommandListener =/= undefined) of
            true ->
            (erlang:get({This, '$class'})):initCommands(This, CommandListener);
            false ->
            case HasParam of
            true ->
            (fun(Target_N67118) -> (erlang:get({Target_N67118, '$class'})):putF(Target_N67118, "commandListener was null", This, "initCommands") end)(erlang:get({This, logUtil}));
            false -> ok
        end
        end.

initCommands(This, CmdListener) ->
        (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):putF(Target_N67285, erlang:get({erlang:get({This, commonStrings}), 'NOT_IMPLEMENTED'}), This, "initCommands") end)(erlang:get({This, logUtil})).

isMainCanvas(This) ->
        try
        case ((erlang:get({This, '$class'})):getCustomCommandListener(This) =/= undefined) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

setThread(This, Thread) ->
        erlang:put({This, thread}, Thread).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running),
        case (not erlang:get({This, running})) of
            true ->
            erlang:put({This, thread}, erlang:get(allbinary_java:static_key('NullThread', 'NULL_THREAD'))),
            begin % synchronized
                (fun(Target_N67649) -> (erlang:get({Target_N67649, '$class'})):notifyObject(Target_N67649, This) end)(erlang:get({This, threadObjectUtil}))
            end;
            false -> ok
        end,
        (fun(Target_N67687) -> (erlang:get({Target_N67687, '$class'})):putF(Target_N67687, (fun(Target_N67707) -> (erlang:get({Target_N67707, '$class'})):toString(Target_N67707) end)((fun(Target_N67714) -> (erlang:get({Target_N67714, '$class'})):appendboolean(Target_N67714, erlang:get({This, running})) end)((fun(Target_N67721) -> (erlang:get({Target_N67721, '$class'})):append(Target_N67721, erlang:get({This, 'IS_RUNNING'})) end)('StringMaker':new()))), This, erlang:get({This, 'SET_RUNNING'})) end)(erlang:get({This, logUtil}));
setRunning(This, Argument1) ->
    'MyCanvas':setRunning(This, Argument1).

isRunning(This) ->
        try
        case (erlang:get({This, thread}) =:= erlang:get({This, currentThread})) of
            true ->
            throw({'$return', erlang:get({This, running})});
            false ->
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'THREAD'})),
            case (erlang:get({This, thread}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68002) -> (erlang:get({Target_N68002, '$class'})):toString(Target_N68002) end)(erlang:get({This, thread})));
                false -> ok
            end,
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'NOT_EQUAL'})),
            case (erlang:get({This, currentThread}) =/= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N68108) -> (erlang:get({Target_N68108, '$class'})):toString(Target_N68108, erlang:get({This, currentThread})) end)('StringUtil':getInstance()));
                false -> ok
            end,
            (fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):putF(Target_N68155, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get({This, 'IS_RUNNING'})) end)(erlang:get({This, logUtil})),
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getLoopTimeHelperP(This) ->
        erlang:get({This, loopTimeHelper}).

setWait(This, Wait) when is_integer(Wait) ->
        erlang:put({erlang:get({This, loopTimeHelper}), delay}, Wait),
        erlang:put({This, pauseWait}, (Wait * 3)),
        (fun(Target_N68449) -> (erlang:get({Target_N68449, '$class'})):putF(Target_N68449, (fun(Target_N68469) -> (erlang:get({Target_N68469, '$class'})):toString(Target_N68469) end)((fun(Target_N68476) -> (erlang:get({Target_N68476, '$class'})):appendint(Target_N68476, trunc(erlang:get({erlang:get({This, loopTimeHelper}), delay}))) end)((fun(Target_N68483) -> (erlang:get({Target_N68483, '$class'})):append(Target_N68483, "setWait - delay: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
setWait(This, Argument1) ->
    'MyCanvas':setWait(This, Argument1).

getWait(This) ->
        erlang:get({erlang:get({This, loopTimeHelper}), delay}).

setCurrentThread(This) ->
        erlang:put({This, currentThread}, 'Thread':currentThread()).

setCurrentThreadFake(This) ->
        erlang:put({This, currentThread}, erlang:get({This, thread})).

showNotify(This) ->
        try
            (erlang:get({This, '$class'})):stopWaiting(This)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68804) -> (erlang:get({Target_N68804, '$class'})):put(Target_N68804, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "showNotify", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
stopWaiting(This) ->
        erlang:put({This, notified}, true),
        begin % synchronized
            (fun(Target_N68984) -> (erlang:get({Target_N68984, '$class'})):notifyObject(Target_N68984, This) end)(erlang:get({This, threadObjectUtil}))
        end,
        (erlang:get({This, '$class'})):repaint(This).

% throws Exception
waitOnNotify(This, Wait) when is_integer(Wait) ->
        case (not erlang:get({This, notified})) of
            true ->
            case (Wait > 0) of
                true ->
                (fun(Target_N69159) -> (erlang:get({Target_N69159, '$class'})):waitObjectFor(Target_N69159, This, Wait) end)(erlang:get({This, threadObjectUtil}));
                false ->
                (fun(Target_N69123) -> (erlang:get({Target_N69123, '$class'})):waitObject(Target_N69123, This) end)(erlang:get({This, threadObjectUtil}))
            end;
            false -> ok
        end;
waitOnNotify(This, Argument1) ->
    'MyCanvas':waitOnNotify(This, Argument1).

% throws Exception
processSleep(This) ->
        timer:sleep(erlang:get({This, pauseWait})).

isPausable(This) ->
        false.

% throws Exception
processGameSleep(This, Sleep) when is_integer(Sleep) ->
        timer:sleep(Sleep);
processGameSleep(This, Argument1) ->
    'MyCanvas':processGameSleep(This, Argument1).

% throws Exception
processLoopSleep(This) ->
        try
        (fun(Target_N69465) -> (erlang:get({Target_N69465, '$class'})):process(Target_N69465) end)(erlang:get({This, runnableCanvasRefreshHelper})),
        case (erlang:get({This, '$class'})):isPaused(This) of
            true ->
            StringMaker = 'StringMaker':new(),
            case ((erlang:get({This, '$class'})):isRunning(This) andalso (not (erlang:get({This, '$class'})):isSingleThread(This))) of
                true ->
                (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                CurrentTimeMillis = (fun(Target_N69655) -> (erlang:get({Target_N69655, '$class'})):currentTimeMillis(Target_N69655) end)(erlang:get({This, systemWrapper})),
                (fun(Target_N69689) -> (erlang:get({Target_N69689, '$class'})):putF(Target_N69689, (fun(Target_N69709) -> (erlang:get({Target_N69709, '$class'})):toString(Target_N69709) end)((fun(Target_N69716) -> (erlang:get({Target_N69716, '$class'})):appendlong(Target_N69716, erlang:get({This, pauseWait})) end)((fun(Target_N69723) -> (erlang:get({Target_N69723, '$class'})):append(Target_N69723, erlang:get({This, 'PAUSE_SLEEP'})) end)((fun(Target_N69730) -> (erlang:get({Target_N69730, '$class'})):appendlong(Target_N69730, CurrentTimeMillis) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'START_PAUSE'})))))), This, erlang:get({This, 'PROCESS_LOOP_SLEEP'})) end)(erlang:get({This, logUtil})),
                (fun Loop() -> case (((erlang:get({This, '$class'})):isPaused(This) andalso (erlang:get({This, '$class'})):isRunning(This)) andalso (not (erlang:get({This, '$class'})):isSingleThread(This))) of true ->
                    (erlang:get({This, '$class'})):processSleep(This),
                    case (not (erlang:get({This, '$class'})):isPausable(This)) of
                        true ->
                        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
                        (fun(Target_N69920) -> (erlang:get({Target_N69920, '$class'})):putF(Target_N69920, (fun(Target_N69940) -> (erlang:get({Target_N69940, '$class'})):toString(Target_N69940) end)((fun(Target_N69947) -> (erlang:get({Target_N69947, '$class'})):appendlong(Target_N69947, CurrentTimeMillis) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, erlang:get({This, 'END_PAUSE'})))), This, erlang:get({This, 'PROCESS_LOOP_SLEEP'})) end)(erlang:get({This, logUtil})),
                        throw({'$return', ok});
                        false -> ok
                    end,
                    Loop();
                false -> ok end end)();
                false -> ok
            end;
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N69454', elapsedTime}, (fun(Target_N70096) -> (erlang:get({Target_N70096, '$class'})):getElapsedTNT(Target_N70096) end)(erlang:get({This, loopTimeHelper}))),
        Wait = trunc(erlang:get({erlang:get({This, loopTimeHelper}), delay})),
        case (erlang:get({local, ?MODULE, 'N69454', elapsedTime}) > Wait) of
            true ->
            erlang:put({local, ?MODULE, 'N69454', elapsedTime}, Wait);
            false ->
            (erlang:get({This, '$class'})):processGameSleep(This, (Wait - erlang:get({local, ?MODULE, 'N69454', elapsedTime})))
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isSingleThread(This) ->
        false.

run(This) ->
        (erlang:get({This, '$class'})):setCurrentThread(This).

% throws Exception
end2(This) ->
        ok.

getType(This) ->
        (-1).

