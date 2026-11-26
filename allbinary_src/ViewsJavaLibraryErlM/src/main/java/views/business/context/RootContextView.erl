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
% package views.business.context
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.info.TransformInfo
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.TransformTemplateInterface
% import views.business.context.modules.storefront.HttpStoreComponentView
% import views.business.context.modules.storefront.customizer.template.objectConfig.NoTemplateTransformInfoObjectConfig
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('RootContextView').
-allbinary_package('views.business.context').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformTemplateInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['TransformTemplateInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66161) -> (erlang:get({Target_N66161, '$class'})):contains(Target_N66161, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66220) -> (erlang:get({Target_N66220, '$class'})):putF(Target_N66220, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "RootContextView()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            case (fun(Target_N66342) -> (erlang:get({Target_N66342, '$class'})):contains(Target_N66342, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66401) -> (erlang:get({Target_N66401, '$class'})):putF(Target_N66401, allbinary_java:string_concat(["View Name: ", (fun(Target_N66429) -> (erlang:get({Target_N66429, '$class'})):getName(Target_N66429) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))]), This, "view()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            ViewName = (erlang:get({This, '$class'})):getName(This),
            ComponentInterface = (fun(Target_N66511) -> (erlang:get({Target_N66511, '$class'})):getInstance(Target_N66511, erlang:get({This, abeClientInformation}), ViewName, (erlang:get({This, '$class'})):getTransformInfoInterface(This)) end)('TransformFactory':getInstance()),
            throw({'$return', (erlang:get({ComponentInterface, '$class'})):view(ComponentInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66619) -> (erlang:get({Target_N66619, '$class'})):contains(Target_N66619, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66678) -> (erlang:get({Target_N66678, '$class'})):put(Target_N66678, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getName(This) ->
        try
        try
            ObjectConfig = 'NoTemplateTransformInfoObjectConfig':new((erlang:get({This, '$class'})):getTransformInfoInterface(This), (fun(Target_N66860) -> (erlang:get({Target_N66860, '$class'})):toXmlDoc(Target_N66860) end)((fun(Target_N66867) -> (erlang:get({Target_N66867, '$class'})):getObjectConfigInterface(Target_N66867) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)))),
            ComponentsVector = (erlang:get({ObjectConfig, '$class'})):getTransforms(ObjectConfig),
            case ((erlang:get({ComponentsVector, '$class'})):size(ComponentsVector) =:= 0) of
                true ->
                erlang:error({'Exception', "Template View Not Set - No Components"});
                false -> ok
            end,
            case ((erlang:get({ComponentsVector, '$class'})):size(ComponentsVector) > 1) of
                true ->
                erlang:error({'Exception', allbinary_java:string_concat(["To Many Root Template Views: ", (erlang:get({ComponentsVector, '$class'})):size(ComponentsVector)])});
                false -> ok
            end,
            TransformInfoInterface = (erlang:get({ComponentsVector, '$class'})):get(ComponentsVector, 0),
            ViewName = (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface),
            case (fun(Target_N67195) -> (erlang:get({Target_N67195, '$class'})):contains(Target_N67195, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67254) -> (erlang:get({Target_N67254, '$class'})):putF(Target_N67254, allbinary_java:string_concat(["Root Template With View Name: ", ViewName]), This, "getName()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            case (fun(Target_N67307) -> (erlang:get({Target_N67307, '$class'})):isEmpty(Target_N67307, ViewName) end)('StringValidationUtil':getInstance()) of
                true ->
                erlang:error({'Exception', "Template View Not Set - No View Name"});
                false -> ok
            end,
            throw({'$return', ViewName})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67400) -> (erlang:get({Target_N67400, '$class'})):contains(Target_N67400, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67459) -> (erlang:get({Target_N67459, '$class'})):put(Target_N67459, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "getName()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

