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
% package org.allbinary.input.automation.module
% import org.allbinary.input.media.image.capture.CaptureWorkerInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.media.image.comparison.ImageComparisonWorker
% import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.thread.RunnableInterface
% import org.allbinary.time.TimeDelayHelper

-module('AbstractInputAutomationWorker').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements RunnableInterface
-allbinary_implements(['RunnableInterface']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, inputAutomationActionInterface, undefined),
    allbinary_java:init_field(This, captureWorkerInterface, undefined),
    allbinary_java:init_field(This, imageComparisonWorker, undefined),
    allbinary_java:init_field(This, motionRectanglesWorker, undefined),
    allbinary_java:init_field(This, captureThread, undefined),
    ok.


new(InputAutomationActionInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationActionInterface),
    This.

'$init'(This, InputAutomationActionInterface) ->
    init_fields(This),
        ok.

% throws Exception
setThread(This, Thread) ->
        ok.

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

isAnyDataWorkerRunning(This) ->
        try
        case ((erlang:get({This, captureThread}) =/= undefined) andalso (((((fun(Target_N66427) -> (erlang:get({Target_N66427, '$class'})):isAlive(Target_N66427) end)(erlang:get({This, captureThread})) orelse (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):isRunning(Target_N66446) end)((erlang:get({This, '$class'})):getCaptureWorker(This))) orelse (fun(Target_N66466) -> (erlang:get({Target_N66466, '$class'})):isRunning(Target_N66466) end)((erlang:get({This, '$class'})):getMotionRectanglesWorker(This))) orelse (fun(Target_N66486) -> (erlang:get({Target_N66486, '$class'})):isRunning(Target_N66486) end)((erlang:get({This, '$class'})):getImageComparisonWorker(This))))) of
            true ->
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
startDataWorkers(This) ->
        case (not (erlang:get({This, '$class'})):isAnyDataWorkerRunning(This)) of
            true ->
            erlang:put({This, captureThread}, 'Thread':new((erlang:get({This, '$class'})):getCaptureWorker(This))),
            (fun(Target_N66632) -> (erlang:get({Target_N66632, '$class'})):putF(Target_N66632, allbinary_java:string_concat(["Starting CaptureWorkers - Need more images - Thread State: ", (fun(Target_N66660) -> (erlang:get({Target_N66660, '$class'})):toString(Target_N66660) end)((fun(Target_N66667) -> (erlang:get({Target_N66667, '$class'})):getState(Target_N66667) end)(erlang:get({This, captureThread})))]), This, "startCaptureWorkers") end)(erlang:get({This, logUtil})),
            (fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):start(Target_N66701) end)(erlang:get({This, captureThread}));
            false -> ok
        end.

% throws Exception
waitForDataWorkers(This) ->
        (fun Loop() -> case (erlang:get({This, '$class'})):isAnyDataWorkerRunning(This) of true ->
            (fun(Target_N66775) -> (erlang:get({Target_N66775, '$class'})):putF(Target_N66775, "Waiting", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            timer:sleep(250),
            Loop();
        false -> ok end end)().

% throws Exception
stopDataWorkers(This) ->
        (fun(Target_N66905) -> (erlang:get({Target_N66905, '$class'})):setRunning(Target_N66905, false) end)((erlang:get({This, '$class'})):getCaptureWorker(This)).

% throws Exception
process(This) ->
        erlang:error({'RuntimeException'}).

run(This) ->
        try
            (fun(Target_N67031) -> (erlang:get({Target_N67031, '$class'})):putF(Target_N67031, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (fun Loop() -> case (erlang:get({This, '$class'})):isRunning(This) of true ->
                (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
                (erlang:get({This, '$class'})):process(This),
                erlang:put({This, index}, erlang:get({This, index}) + 1),
                (fun(Target_N67229) -> (erlang:get({Target_N67229, '$class'})):putF(Target_N67229, allbinary_java:string_concat([allbinary_java:string_concat([(erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), " Index: "]), erlang:get({This, index})]), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
                Loop();
            false -> ok end end)(),
            (erlang:get({This, '$class'})):stopDataWorkers(This),
            (erlang:get({This, '$class'})):waitForDataWorkers(This),
            (fun(Target_N67395) -> (erlang:get({Target_N67395, '$class'})):putF(Target_N67395, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67474) -> (erlang:get({Target_N67474, '$class'})):put(Target_N67474, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

getInputAutomationActionInterface(This) ->
        erlang:get({This, inputAutomationActionInterface}).

setInputAutomationActionInterface(This, InputAutomationActionInterface) ->
        erlang:put({This, inputAutomationActionInterface}, InputAutomationActionInterface).

getCaptureWorker(This) ->
        erlang:get({This, captureWorkerInterface}).

setCaptureWorker(This, CaptureWorkerInterface) ->
        erlang:put({This, captureWorkerInterface}, CaptureWorkerInterface).

getImageComparisonWorker(This) ->
        erlang:get({This, imageComparisonWorker}).

setImageComparisonWorker(This, ImageComparisonWorker) ->
        erlang:put({This, imageComparisonWorker}, ImageComparisonWorker).

getMotionRectanglesWorker(This) ->
        erlang:get({This, motionRectanglesWorker}).

setMotionRectanglesWorker(This, MotionRectanglesWorker) ->
        erlang:put({This, motionRectanglesWorker}, MotionRectanglesWorker).

