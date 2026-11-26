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
% package org.allbinary.input.automation.module.game.test
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.input.automation.module.AbstractInputAutomationWorker
% import org.allbinary.input.automation.module.InputAutomationActionInterface
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileAction
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.GenericProfileActions
% import org.allbinary.input.automation.module.generic.configuration.profile.actions.script.GenericProfileActionScript
% import org.allbinary.input.media.image.capture.CapturedBufferedImagesCacheSingleton
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.util.cache.J2SECacheInterface
% import org.allbinary.media.image.comparison.ImageComparatorConstraintsInterface
% import org.allbinary.media.image.comparison.motion.MotionRectangleConstraintsInterface

-module('TestInputAutomationCaptureWorker').
-allbinary_package('org.allbinary.input.automation.module.game.test').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbstractInputAutomationWorker']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbstractInputAutomationWorker', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, genericProfileActions, undefined),
    erlang:put({This, 'MESSAGE'}, "GenericInputAutomationCaptureWorker"),
    erlang:put({This, 'PROCESS_DATA_WORKER_RESULTS'}, "processDataWorkerResults"),
    erlang:put({This, 'IMAGE_AVAILABLE_SO_PROCESSING'}, "Image Available so processing"),
    erlang:put({This, 'IMAGE_NOT_AVAILABLE'}, "Image Not Available"),
    ok.


new(InputAutomationActionInterface, GenericProfileActions, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, InputAutomationActionInterface, GenericProfileActions, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface),
    This.

'$init'(This, InputAutomationActionInterface, GenericProfileActions, ImageComparatorConstraintsInterface, MotionRectangleConstraintsInterface) ->
        'AbstractInputAutomationWorker':'$init'(This, InputAutomationActionInterface),
        init_fields(This),
        (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):putF(Target_N66387, erlang:get({This, 'MESSAGE'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):setGenericProfileActions(This, GenericProfileActions).

% throws Exception
processDataWorkerResults(This) ->
        CacheInterface = 'CapturedBufferedImagesCacheSingleton':getInstance(),
        case ((fun(Target_N66642) -> (erlang:get({Target_N66642, '$class'})):size(Target_N66642) end)((erlang:get({CacheInterface, '$class'})):keySet(CacheInterface)) > 0) of
            true ->
            (fun(Target_N66737) -> (erlang:get({Target_N66737, '$class'})):putF(Target_N66737, erlang:get({This, 'IMAGE_AVAILABLE_SO_PROCESSING'}), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil})),
            AnyType = array:get(0, (fun(Target_N66803) -> (erlang:get({Target_N66803, '$class'})):toArray(Target_N66803) end)((erlang:get({CacheInterface, '$class'})):keySet(CacheInterface))),
            HashMap = (fun(Target_N66855) -> (erlang:get({Target_N66855, '$class'})):getHashMap(Target_N66855) end)((erlang:get({This, '$class'})):getGenericProfileActions(This)),
            Set = (erlang:get({HashMap, '$class'})):keySet(HashMap),
            ActionNameArray = (erlang:get({Set, '$class'})):toArray(Set),
            Size = array:size(ActionNameArray),
            lists:foreach(fun(Index) ->
                ActionNameString = array:get(Index, ActionNameArray),
                GenericProfileAction = (erlang:get({HashMap, '$class'})):get(HashMap, ActionNameString),
                GenericProfileActionScript = (erlang:get({GenericProfileAction, '$class'})):getGenericProfileActionScript(GenericProfileAction),
                Vector = (erlang:get({GenericProfileActionScript, '$class'})):getProfileActionConditionInterfaceVector(GenericProfileActionScript)
            end, lists:seq(0, Size - 1)),
            (erlang:get({CacheInterface, '$class'})):get(CacheInterface, AnyType);
            false ->
            (fun(Target_N66679) -> (erlang:get({Target_N66679, '$class'})):putF(Target_N66679, erlang:get({This, 'IMAGE_NOT_AVAILABLE'}), This, erlang:get({This, 'PROCESS_DATA_WORKER_RESULTS'})) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
process(This) ->
        (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):putF(Target_N67400, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'PROCESS'})) end)(erlang:get({This, logUtil})),
        (erlang:get({This, '$class'})):startDataWorkers(This),
        (erlang:get({This, '$class'})):processDataWorkerResults(This).

getGenericProfileActions(This) ->
        erlang:get({This, genericProfileActions}).

setGenericProfileActions(This, GenericProfileActions) ->
        erlang:put({This, genericProfileActions}, GenericProfileActions).

