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
% package org.allbinary.media.image.search
% import java.awt.image.BufferedImage
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.logic.util.event.handler.BasicEventHandler
% import org.allbinary.media.image.comparison.ImageComparisonResult
% import org.allbinary.media.image.comparison.ImageComparisonResultsEvent
% import org.allbinary.media.image.comparison.ImageComparisonResultsListener
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('ImageComparisonSearchWorker').
-allbinary_package('org.allbinary.media.image.search').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageComparisonResultsListener
-allbinary_super(['BasicEventHandler']).
-allbinary_implements(['ImageComparisonResultsListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicEventHandler', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, imageComparisonInfoVector, undefined),
    allbinary_java:init_field(This, index, 0),
    allbinary_java:init_field(This, running, false),
    allbinary_java:init_field(This, imageSearchConstraintsInterface, undefined),
    ok.


new(ImageSearchConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, ImageSearchConstraintsInterface),
    This.

'$init'(This, ImageSearchConstraintsInterface) ->
    'BasicEventHandler':'$init'(This),
    init_fields(This),
        erlang:put({This, imageComparisonInfoVector}, 'BasicArrayListD':new()),
        erlang:put({This, imageSearchConstraintsInterface}, ImageSearchConstraintsInterface).

onImageComparisonResultsEvent(This, ImageComparisonResultsEvent) ->
        (fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):add(Target_N66329, (erlang:get({ImageComparisonResultsEvent, '$class'})):getImageComparisonResult(ImageComparisonResultsEvent)) end)(erlang:get({This, imageComparisonInfoVector})),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onImageComparisonResultsEvent(This, AllBinaryEventObject).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running);
setRunning(This, Argument1) ->
    'BasicEventHandler':setRunning(This, Argument1).

run(This) ->
        try
            (fun(Target_N66640) -> (erlang:get({Target_N66640, '$class'})):putF(Target_N66640, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            ImageComparisonInfo = (fun(Target_N66806) -> (erlang:get({Target_N66806, '$class'})):get(Target_N66806, 0) end)(erlang:get({This, imageComparisonInfoVector})),
            (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):putF(Target_N66860, (erlang:get({ImageComparisonInfo, '$class'})):toString(ImageComparisonInfo), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            LatestBufferedImage = array:get(1, (erlang:get({ImageComparisonInfo, '$class'})):getBufferedImages(ImageComparisonInfo)),
            (fun(Target_N66975) -> (erlang:get({Target_N66975, '$class'})):remove(Target_N66975, ImageComparisonInfo) end)(erlang:get({This, imageComparisonInfoVector})),
            erlang:put({This, index}, erlang:get({This, index}) + 1),
            (fun(Target_N67033) -> (erlang:get({Target_N67033, '$class'})):putF(Target_N67033, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, false),
            (fun(Target_N67148) -> (erlang:get({Target_N67148, '$class'})):putF(Target_N67148, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N67227) -> (erlang:get({Target_N67227, '$class'})):put(Target_N67227, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

