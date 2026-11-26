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
% package org.allbinary.media.image.comparison
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsEvent
% import org.allbinary.input.media.image.capture.CapturedImageWorkerResultsListener
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('ImageComparisonWorker').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements CapturedImageWorkerResultsListener
-allbinary_super(['BasicEventHandler']).
-allbinary_implements(['CapturedImageWorkerResultsListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, bufferedImageVector}, 'BasicArrayListD':new()),
    allbinary_java:init_field(This, imageComparatorConstraintsInterface, undefined),
    allbinary_java:init_field(This, imageComparator, undefined),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, index2, 0),
    ok.


new(ImageComparatorConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageComparatorConstraintsInterface),
    This.

'$init'(This, ImageComparatorConstraintsInterface) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        erlang:put({This, imageComparatorConstraintsInterface}, ImageComparatorConstraintsInterface),
        erlang:put({This, imageComparator}, 'ImageComparator':new(ImageComparatorConstraintsInterface)).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

onCaptureEvent(This, CapturedImageWorkerResultsEvent) ->
        (fun(Target_N66506) -> (erlang:get({Target_N66506, '$class'})):add(Target_N66506, CapturedImageWorkerResultsEvent) end)(erlang:get({This, bufferedImageVector})),
        case ((fun(Target_N66544) -> (erlang:get({Target_N66544, '$class'})):size(Target_N66544) end)(erlang:get({This, bufferedImageVector})) > 1) of
            true ->
            (erlang:get({This, '$class'})):run(This);
            false -> ok
        end.

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onCaptureEvent(This, AllBinaryEventObject).

run(This) ->
        try
            (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):putF(Target_N66752, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            case (fun(Target_N66907) -> (erlang:get({Target_N66907, '$class'})):isFrameAllowed(Target_N66907, erlang:get({This, index2})) end)(erlang:get({This, imageComparatorConstraintsInterface})) of
                true ->
                erlang:put({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}, array:new(2, {default, undefined})),
                erlang:put({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}, array:set(0, (fun(Target_N67033) -> (erlang:get({Target_N67033, '$class'})):get(Target_N67033, 0) end)(erlang:get({This, bufferedImageVector})), erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))),
                erlang:put({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}, array:set(1, (fun(Target_N67096) -> (erlang:get({Target_N67096, '$class'})):get(Target_N67096, 1) end)(erlang:get({This, bufferedImageVector})), erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))),
                case ((fun(Target_N67140) -> (erlang:get({Target_N67140, '$class'})):isImageValid(Target_N67140, (fun(Target_N67160) -> (erlang:get({Target_N67160, '$class'})):getBufferedImage(Target_N67160) end)(array:get(0, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent})))) end)(erlang:get({This, imageComparatorConstraintsInterface})) andalso (fun(Target_N67186) -> (erlang:get({Target_N67186, '$class'})):isImageValid(Target_N67186, (fun(Target_N67206) -> (erlang:get({Target_N67206, '$class'})):getBufferedImage(Target_N67206) end)(array:get(1, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent})))) end)(erlang:get({This, imageComparatorConstraintsInterface}))) of
                    true ->
                    ImageComparisonResult = (fun(Target_N67315) -> (erlang:get({Target_N67315, '$class'})):compare(Target_N67315, (fun(Target_N67335) -> (erlang:get({Target_N67335, '$class'})):getBufferedImage(Target_N67335) end)(array:get(0, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))), (fun(Target_N67359) -> (erlang:get({Target_N67359, '$class'})):getBufferedImage(Target_N67359) end)(array:get(1, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))), (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):getFrame(Target_N67383) end)(array:get(0, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))), (fun(Target_N67407) -> (erlang:get({Target_N67407, '$class'})):getFrame(Target_N67407) end)(array:get(1, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))), 0) end)(erlang:get({This, imageComparator})),
                    Frame = (fun(Target_N67471) -> (erlang:get({Target_N67471, '$class'})):getFrame(Target_N67471) end)(array:get(1, erlang:get({local, ?MODULE, 'N66733', capturedImageWorkerResultsEvent}))),
                    ImageComparisonResultFrameCacheable = 'ImageComparisonResultFrameCacheable':new(ImageComparisonResult, Frame),
                    (fun(Target_N67579) -> (erlang:get({Target_N67579, '$class'})):add(Target_N67579, ImageComparisonResultFrameCacheable) end)('ImageComparisonResultCacheSingleton':getInstance()),
                    (erlang:get({This, '$class'})):fireEvent(This, 'ImageComparisonResultsEvent':new(This, ImageComparisonResult)),
                    (fun(Target_N67662) -> (erlang:get({Target_N67662, '$class'})):putF(Target_N67662, (fun(Target_N67682) -> (erlang:get({Target_N67682, '$class'})):toString(Target_N67682) end)((fun(Target_N67689) -> (erlang:get({Target_N67689, '$class'})):appendlong(Target_N67689, Frame) end)((fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):append(Target_N67696, " for frame: ") end)((fun(Target_N67703) -> (erlang:get({Target_N67703, '$class'})):append(Target_N67703, (erlang:get({ImageComparisonResult, '$class'})):toString(ImageComparisonResult)) end)((fun(Target_N67710) -> (erlang:get({Target_N67710, '$class'})):append(Target_N67710, "Image Comparison Result: ") end)('StringMaker':new()))))), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}));
                    false ->
                    (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):putF(Target_N67241, "An Image Was Not Valid: Image Worker Event Processing terminated", This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
                end;
                false -> ok
            end,
            (fun(Target_N67812) -> (erlang:get({Target_N67812, '$class'})):remove(Target_N67812, 0) end)(erlang:get({This, bufferedImageVector})),
            erlang:put({This, index2}, erlang:get({This, index2}) + 1),
            Message = (fun(Target_N67881) -> (erlang:get({Target_N67881, '$class'})):toString(Target_N67881) end)((fun(Target_N67888) -> (erlang:get({Target_N67888, '$class'})):appendlong(Target_N67888, trunc((erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper))) end)((fun(Target_N67895) -> (erlang:get({Target_N67895, '$class'})):append(Target_N67895, erlang:get({'CommonLabels':getInstance(), 'ELAPSED'})) end)((fun(Target_N67902) -> (erlang:get({Target_N67902, '$class'})):appendint(Target_N67902, erlang:get({This, index2})) end)((fun(Target_N67909) -> (erlang:get({Target_N67909, '$class'})):append(Target_N67909, "Frame: ") end)('StringMaker':new()))))),
            (fun(Target_N68019) -> (erlang:get({Target_N68019, '$class'})):putF(Target_N68019, Message, This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (fun(Target_N68097) -> (erlang:get({Target_N68097, '$class'})):putF(Target_N68097, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N68176) -> (erlang:get({Target_N68176, '$class'})):put(Target_N68176, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

