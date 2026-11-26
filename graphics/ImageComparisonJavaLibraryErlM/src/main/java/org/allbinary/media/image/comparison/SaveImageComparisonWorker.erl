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
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.event.AllBinaryEventObject
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings
% import org.allbinary.time.TimeDelayHelper

-module('SaveImageComparisonWorker').
-allbinary_package('org.allbinary.media.image.comparison').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ImageComparisonResultsListener
-allbinary_implements(['ImageComparisonResultsListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, running, false),
    erlang:put({This, imageComparisonInfoVector}, 'BasicArrayListD':new()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

onImageComparisonResultsEvent(This, ImageComparisonResultsEvent) ->
        (fun(Target_N66020) -> (erlang:get({Target_N66020, '$class'})):add(Target_N66020, ImageComparisonResultsEvent) end)(erlang:get({This, imageComparisonInfoVector})),
        (erlang:get({This, '$class'})):run(This).

onEvent(This, AllBinaryEventObject) ->
        (erlang:get({This, '$class'})):onImageComparisonResultsEvent(This, AllBinaryEventObject).

isRunning(This) ->
        erlang:get({This, running}).

setRunning(This, Running) when is_boolean(Running) ->
        erlang:put({This, running}, Running).

run(This) ->
        try
            (fun(Target_N66344) -> (erlang:get({Target_N66344, '$class'})):putF(Target_N66344, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setRunning(This, true),
            TimeHelper = 'TimeDelayHelper':new(1000),
            (erlang:get({TimeHelper, '$class'})):setStartTimeTNT(TimeHelper),
            ImageComparisonResultsEvent = (fun(Target_N66524) -> (erlang:get({Target_N66524, '$class'})):get(Target_N66524, 0) end)(erlang:get({This, imageComparisonInfoVector})),
            ImageComparisonInfo = (erlang:get({ImageComparisonResultsEvent, '$class'})):getImageComparisonResult(ImageComparisonResultsEvent),
            (fun(Target_N66628) -> (erlang:get({Target_N66628, '$class'})):putF(Target_N66628, (erlang:get({ImageComparisonInfo, '$class'})):toString(ImageComparisonInfo), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66692) -> (erlang:get({Target_N66692, '$class'})):save(Target_N66692, ImageComparisonInfo, (erlang:get({ImageComparisonInfo, '$class'})):getFrameTwo(ImageComparisonInfo)) end)('ComparisonImageInputOutput':new()),
            (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):remove(Target_N66743, ImageComparisonInfo) end)(erlang:get({This, imageComparisonInfoVector})),
            (fun(Target_N66777) -> (erlang:get({Target_N66777, '$class'})):putF(Target_N66777, (erlang:get({'CommonLabels':getInstance(), 'ELAPSED'}) + (erlang:get({TimeHelper, '$class'})):getElapsedTNT(TimeHelper)), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil})),
            (fun(Target_N66870) -> (erlang:get({Target_N66870, '$class'})):putF(Target_N66870, erlang:get({erlang:get({This, commonStrings}), 'END'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'})) end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66949) -> (erlang:get({Target_N66949, '$class'})):put(Target_N66949, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'RUN'}), E) end)(erlang:get({This, logUtil}))
        end.

