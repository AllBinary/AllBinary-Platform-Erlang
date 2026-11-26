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
% import org.allbinary.input.media.image.capture.ScreenCaptureImagesWorker
% import org.allbinary.media.image.comparison.ImageComparisonWorker
% import org.allbinary.media.image.comparison.SaveImageComparisonWorker
% import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker
% import org.allbinary.media.image.comparison.motion.SaveMotionRectanglesResultsWorker
% import org.allbinary.media.image.comparison.motion.TestInputForMotionRectanglesResultsWorker

-module('TestInputAutomationWorker').
-allbinary_package('org.allbinary.input.automation.module').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, captureWorker, undefined),
    allbinary_java:init_field(This, imageComparisonWorker, undefined),
    allbinary_java:init_field(This, motionRectanglesWorker, undefined),
    allbinary_java:init_field(This, changedPixelsImageComparisonResultsWorker, undefined),
    allbinary_java:init_field(This, saveMotionRectanglesAsImagesWorker, undefined),
    allbinary_java:init_field(This, moveMouseToFirstMotionRectanglesResultsWorker, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, captureWorker}, 'ScreenCaptureImagesWorker':new()),
        erlang:put({This, changedPixelsImageComparisonResultsWorker}, 'SaveImageComparisonWorker':new()),
        erlang:put({This, saveMotionRectanglesAsImagesWorker}, 'SaveMotionRectanglesResultsWorker':new()),
        erlang:put({This, moveMouseToFirstMotionRectanglesResultsWorker}, 'TestInputForMotionRectanglesResultsWorker':new()),
        (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):addListenerInterface(Target_N66141, erlang:get({This, saveMotionRectanglesAsImagesWorker})) end)(erlang:get({This, motionRectanglesWorker})),
        (fun(Target_N66178) -> (erlang:get({Target_N66178, '$class'})):addListenerInterface(Target_N66178, erlang:get({This, moveMouseToFirstMotionRectanglesResultsWorker})) end)(erlang:get({This, motionRectanglesWorker})),
        (fun(Target_N66215) -> (erlang:get({Target_N66215, '$class'})):addListenerInterface(Target_N66215, erlang:get({This, changedPixelsImageComparisonResultsWorker})) end)(erlang:get({This, imageComparisonWorker})),
        (fun(Target_N66252) -> (erlang:get({Target_N66252, '$class'})):addListenerInterface(Target_N66252, erlang:get({This, motionRectanglesWorker})) end)(erlang:get({This, imageComparisonWorker})),
        (fun(Target_N66289) -> (erlang:get({Target_N66289, '$class'})):addListenerInterface(Target_N66289, erlang:get({This, imageComparisonWorker})) end)(erlang:get({This, captureWorker})).

