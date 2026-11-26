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
% package org.allbinary.input.automation.module.generic
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.module.AbstractInputAutomationWorker
% import org.allbinary.input.automation.module.InputAutomationActionInterface
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfile
% import org.allbinary.input.automation.module.generic.configuration.profile.GenericProfileDataWorkerType
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript
% import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.cache.J2SECacheInterface
% import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface
% import org.allbinary.media.image.comparison.ImageComparisonWorker
% import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface
% import org.allbinary.media.image.comparison.motion.MotionRectanglesWorker

-module('GenericInputAutomationWorker').
-allbinary_package('org.allbinary.input.automation.module.generic').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractInputAutomationWorker']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractInputAutomationWorker', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'PROCESS_DATA_WORKER_RESULTS'}, "processDataWorkerResults"),
    erlang:put({This, lastFrame}, (-1)),
    allbinary_java:init_field(This, frame, undefined),
    allbinary_java:init_field(This, genericProfile, undefined),
    ok.


new(InputAutomationActionInterface, GenericProfile, MotionRectangleConstraintsInterface, ImageComparatorConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationActionInterface, GenericProfile, MotionRectangleConstraintsInterface, ImageComparatorConstraintsInterface),
    This.

'$init'(This, InputAutomationActionInterface, GenericProfile, MotionRectangleConstraintsInterface, ImageComparatorConstraintsInterface) ->
        'AbstractInputAutomationWorker':'$init'(This, InputAutomationActionInterface),
        init_fields(This),
        (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):putF(Target_N66472, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setCaptureWorker(This, 'GenericProfileCaptureWorkerFactory':getInstance(GenericProfile)),
        (erlang:get({This, '$class'})):setInputAutomationActionInterface(This, InputAutomationActionInterface),
        (erlang:get({This, '$class'})):setImageComparisonWorker(This, 'ImageComparisonWorker':new(ImageComparatorConstraintsInterface)),
        (erlang:get({This, '$class'})):setMotionRectanglesWorker(This, 'MotionRectanglesWorker':new(MotionRectangleConstraintsInterface)),
        (erlang:get({This, '$class'})):setGenericProfile(This, GenericProfile),
        Vector = (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):getGenericProfileDataWorkerTypeVector(Target_N66737) end)((erlang:get({This, '$class'})):getGenericProfile(This)),
        Size = (erlang:get({Vector, '$class'})):size(Vector),
        lists:foreach(fun(Index) ->
            GenericProfileDataWorkerType = (erlang:get({Vector, '$class'})):get(Vector, Index),
            (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):putF(Target_N66902, allbinary_java:string_concat(["Adding Listener: ", GenericProfileDataWorkerType]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'COMPARISON'))) of
                true ->
                (fun(Target_N67081) -> (erlang:get({Target_N67081, '$class'})):addListenerInterface(Target_N67081, (erlang:get({This, '$class'})):getImageComparisonWorker(This)) end)((erlang:get({This, '$class'})):getCaptureWorker(This));
                false ->
                case (GenericProfileDataWorkerType =:= erlang:get(allbinary_java:static_key('GenericProfileDataWorkerType', 'MOTION'))) of
                true ->
                (fun(Target_N67036) -> (erlang:get({Target_N67036, '$class'})):addListenerInterface(Target_N67036, (erlang:get({This, '$class'})):getMotionRectanglesWorker(This)) end)((erlang:get({This, '$class'})):getImageComparisonWorker(This));
                false -> ok
            end
            end
        end, lists:seq(0, Size - 1)).

% throws Exception
processDataWorkerResults(This) ->
        (fun(Target_N67319) -> (erlang:get({Target_N67319, '$class'})):putF(Target_N67319, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):waitForDataWorkers(This),
        CacheInterface = 'CapturedBufferedImagesCacheSingleton':getInstance(),
        KeyArray = (fun(Target_N67470) -> (erlang:get({Target_N67470, '$class'})):toArray(Target_N67470) end)((erlang:get({CacheInterface, '$class'})):keySet(CacheInterface)),
        case (array:size(KeyArray) > 0) of
            true ->
            (fun(Target_N67602) -> (erlang:get({Target_N67602, '$class'})):putF(Target_N67602, "Image Available", This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
            (erlang:get({This, '$class'})):setFrame(This, array:get((array:size(KeyArray) - 1), KeyArray)),
            case ((erlang:get({This, '$class'})):getFrame(This) > erlang:get({This, lastFrame})) of
                true ->
                (fun(Target_N67745) -> (erlang:get({Target_N67745, '$class'})):putF(Target_N67745, allbinary_java:string_concat(["Processing new frame: ", (erlang:get({This, '$class'})):getFrame(This)]), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
                HashMap = (fun(Target_N67817) -> (erlang:get({Target_N67817, '$class'})):getHashMap(Target_N67817) end)((fun(Target_N67824) -> (erlang:get({Target_N67824, '$class'})):getGenericProfileActions(Target_N67824) end)((erlang:get({This, '$class'})):getGenericProfile(This))),
                Set = (erlang:get({HashMap, '$class'})):keySet(HashMap),
                (fun(Target_N67913) -> (erlang:get({Target_N67913, '$class'})):putF(Target_N67913, allbinary_java:string_concat([allbinary_java:string_concat(["Processing ", (erlang:get({Set, '$class'})):size(Set)]), "Actions"]), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
                ActionNameArray = (erlang:get({Set, '$class'})):toArray(Set),
                Size = array:size(ActionNameArray),
                lists:foreach(fun(Index) ->
                    ActionNameString = array:get(Index, ActionNameArray),
                    (fun(Target_N68155) -> (erlang:get({Target_N68155, '$class'})):putF(Target_N68155, allbinary_java:string_concat(["Processing Action: ", ActionNameString]), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
                    GenericProfileAction = (erlang:get({HashMap, '$class'})):get(HashMap, ActionNameString),
                    GenericProfileActionScript = (erlang:get({GenericProfileAction, '$class'})):getGenericProfileActionScript(GenericProfileAction),
                    Vector = (erlang:get({GenericProfileActionScript, '$class'})):getProfileActionConditionInterfaceVector(GenericProfileActionScript),
                    'CaptureWorkerUtil':processProfileActionConditions(Vector, (erlang:get({This, '$class'})):getFrame(This))
                end, lists:seq(0, Size - 1)),
                erlang:put({This, lastFrame}, (erlang:get({This, '$class'})):getFrame(This));
                false -> ok
            end;
            false ->
            (fun(Target_N67551) -> (erlang:get({Target_N67551, '$class'})):putF(Target_N67551, "Image Not Available", This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
process(This) ->
        (fun(Target_N68563) -> (erlang:get({Target_N68563, '$class'})):putF(Target_N68563, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):startDataWorkers(This),
        (erlang:get({This, '$class'})):processDataWorkerResults(This).

getGenericProfile(This) ->
        erlang:get({This, genericProfile}).

setGenericProfile(This, GenericProfile) ->
        erlang:put({This, genericProfile}, GenericProfile).

getFrame(This) ->
        erlang:get({This, frame}).

setFrame(This, Frame) ->
        erlang:put({This, frame}, Frame).

