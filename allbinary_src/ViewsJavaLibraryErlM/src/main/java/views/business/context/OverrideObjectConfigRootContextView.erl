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
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.visual.transform.TransformFactory
% import org.allbinary.logic.visual.transform.TransformInterface
% import org.allbinary.logic.visual.transform.info.GeneratorTransformInfoData
% import org.allbinary.logic.visual.transform.info.RootTransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoHttp
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigAndManipulatorFactory
% import org.allbinary.logic.visual.transform.info.objectConfig.TransformInfoObjectConfigInterface
% import org.allbinary.logic.visual.transform.template.TransformTemplateInterface
% import org.allbinary.string.CommonSeps
% import org.w3c.dom.Document
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('OverrideObjectConfigRootContextView').
-allbinary_package('views.business.context').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HttpStoreComponentView']).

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
        case (fun(Target_N66306) -> (erlang:get({Target_N66306, '$class'})):contains(Target_N66306, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66365) -> (erlang:get({Target_N66365, '$class'})):putF(Target_N66365, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "OverrideObjectRootContextView()") end)(erlang:get({This, logUtil}));
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            case (fun(Target_N66487) -> (erlang:get({Target_N66487, '$class'})):contains(Target_N66487, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66546) -> (erlang:get({Target_N66546, '$class'})):putF(Target_N66546, allbinary_java:string_concat(["View Name: ", (fun(Target_N66574) -> (erlang:get({Target_N66574, '$class'})):getName(Target_N66574) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))]), This, "view()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            RootTransformInfoInterface = 'TransformInfoHttp':new((erlang:get({This, '$class'})):getTransformInfoInterface(This)),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66743) -> (erlang:get({Target_N66743, '$class'})):getStoreName(Target_N66743) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
            NameStart = (erlang:get({StringBuffer, '$class'})):toString(StringBuffer),
            case ((fun(Target_N66862) -> (erlang:get({Target_N66862, '$class'})):indexOf(Target_N66862, erlang:get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))) end)((fun(Target_N66869) -> (erlang:get({Target_N66869, '$class'})):getName(Target_N66869) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) > 0) of
                true ->
                (erlang:get({RootTransformInfoInterface, '$class'})):setName(RootTransformInfoInterface, allbinary_java:string_concat([NameStart, erlang:get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))]));
                false ->
                case ((fun(Target_N66920) -> (erlang:get({Target_N66920, '$class'})):indexOf(Target_N66920, erlang:get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))) end)((fun(Target_N66927) -> (erlang:get({Target_N66927, '$class'})):getName(Target_N66927) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))) > 0) of
                true ->
                (erlang:get({RootTransformInfoInterface, '$class'})):setName(RootTransformInfoInterface, allbinary_java:string_concat([NameStart, erlang:get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))]));
                false ->
                erlang:error({'Exception', "Override Currently Not Supported"})
            end
            end,
            OverrideObjectConfigDocument = (fun(Target_N67136) -> (erlang:get({Target_N67136, '$class'})):toXmlDoc(Target_N67136) end)((fun(Target_N67143) -> (erlang:get({Target_N67143, '$class'})):getObjectConfigInterface(Target_N67143) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            case (fun(Target_N67182) -> (erlang:get({Target_N67182, '$class'})):contains(Target_N67182, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):putF(Target_N67241, allbinary_java:string_concat(["Retrieved OverrideObjectConfig: ", 'XmlDocumentHelper':toString(OverrideObjectConfigDocument)]), This, "view()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            TransformFactory = 'TransformFactory':getInstance(),
            RootComponentInterface = (erlang:get({TransformFactory, '$class'})):getInstance(TransformFactory, erlang:get({This, abeClientInformation}), (erlang:get({RootTransformInfoInterface, '$class'})):getName(RootTransformInfoInterface), RootTransformInfoInterface),
            TransformTemplateInterface = RootComponentInterface,
            ComponentInterface = (erlang:get({TransformFactory, '$class'})):getInstance(TransformFactory, erlang:get({This, abeClientInformation}), (erlang:get({TransformTemplateInterface, '$class'})):getName(TransformTemplateInterface), (erlang:get({RootComponentInterface, '$class'})):getTransformInfoInterface(RootComponentInterface)),
            TransformInfoObjectConfigInterface = (fun(Target_N67592) -> (erlang:get({Target_N67592, '$class'})):getInstance(Target_N67592, erlang:get({This, abeClientInformation}), (erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface), OverrideObjectConfigDocument) end)('TransformInfoObjectConfigAndManipulatorFactory':getInstance()),
            (fun(Target_N67673) -> (erlang:get({Target_N67673, '$class'})):setObjectConfigInterface(Target_N67673, TransformInfoObjectConfigInterface) end)((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
            case (fun(Target_N67712) -> (erlang:get({Target_N67712, '$class'})):contains(Target_N67712, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67771) -> (erlang:get({Target_N67771, '$class'})):putF(Target_N67771, allbinary_java:string_concat(["Set OverrideObjectConfig: ", (fun(Target_N67799) -> (erlang:get({Target_N67799, '$class'})):toString(Target_N67799) end)((fun(Target_N67806) -> (erlang:get({Target_N67806, '$class'})):getObjectConfigInterface(Target_N67806) end)((erlang:get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))]), This, "view()") end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', (erlang:get({ComponentInterface, '$class'})):view(ComponentInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67880) -> (erlang:get({Target_N67880, '$class'})):contains(Target_N67880, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67939) -> (erlang:get({Target_N67939, '$class'})):put(Target_N67939, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

