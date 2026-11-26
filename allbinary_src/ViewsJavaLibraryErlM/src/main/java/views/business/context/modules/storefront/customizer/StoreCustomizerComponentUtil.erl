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
% package views.business.context.modules.storefront.customizer
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.generator.TransformGeneratorUtil
% import org.allbinary.logic.visual.transform.info.TransformInfo
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('StoreCustomizerComponentUtil').
-allbinary_package('views.business.context.modules.storefront.customizer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'StoreCustomizerComponentUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('StoreCustomizerComponentUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
generate(This, AbeClientInformation, TransformInfoInterface) ->
        case (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):contains(Target_N66141, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66200) -> (erlang:get({Target_N66200, '$class'})):putF(Target_N66200, allbinary_java:string_concat(["Generating Modified Views For: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "generateModifiedViews()") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        CustomizerUtil = 'CustomizerUtil':getInstance(),
        AllCustomizedViews = (erlang:get({CustomizerUtil, '$class'})):getTransformInfoObjectConfigGroupComponentNodes(CustomizerUtil, TransformInfoInterface),
        Size = (erlang:get({AllCustomizedViews, '$class'})):size(AllCustomizedViews),
        lists:foreach(fun(Index) ->
            NextTransformInfoInterface = (erlang:get({AllCustomizedViews, '$class'})):get(AllCustomizedViews, Index),
            AllViewsToBeModified = (erlang:get({CustomizerUtil, '$class'})):getTransformInfoObjectConfigComponentNodesToCustomize(CustomizerUtil, TransformInfoInterface, NextTransformInfoInterface),
            case (fun(Target_N66547) -> (erlang:get({Target_N66547, '$class'})):contains(Target_N66547, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66606) -> (erlang:get({Target_N66606, '$class'})):putF(Target_N66606, allbinary_java:string_concat(["View or component that was modified by a Customizer: ", (erlang:get({NextTransformInfoInterface, '$class'})):getName(NextTransformInfoInterface)]), This, "generateModifiedViews()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (erlang:get({This, '$class'})):generate(This, AbeClientInformation, TransformInfoInterface, AllViewsToBeModified)
        end, lists:seq(0, Size - 1)),
        erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}).

% throws Exception
generate(This, AbeClientInformation, TransformInfoInterface, AllViewsToBeModifiedVector) ->
        CustomizerUtil = 'CustomizerUtil':getInstance(),
        Size = (erlang:get({AllViewsToBeModifiedVector, '$class'})):size(AllViewsToBeModifiedVector),
        lists:foreach(fun(Index) ->
            NextTransformInfoInterface = (erlang:get({AllViewsToBeModifiedVector, '$class'})):get(AllViewsToBeModifiedVector, Index),
            SpecifiedTransformInfoInterface = (erlang:get({CustomizerUtil, '$class'})):getTransformInfoInterfaceToCustomize(CustomizerUtil, TransformInfoInterface, NextTransformInfoInterface),
            case (fun(Target_N67124) -> (erlang:get({Target_N67124, '$class'})):contains(Target_N67124, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67183) -> (erlang:get({Target_N67183, '$class'})):putF(Target_N67183, allbinary_java:string_concat(["Retrieved: ", (erlang:get({SpecifiedTransformInfoInterface, '$class'})):getName(SpecifiedTransformInfoInterface)]), This, "generateModifiedViews()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N67244) -> (erlang:get({Target_N67244, '$class'})):generate(Target_N67244, AbeClientInformation, NextTransformInfoInterface, SpecifiedTransformInfoInterface) end)('TransformGeneratorUtil':getInstance())
        end, lists:seq(0, Size - 1)).

