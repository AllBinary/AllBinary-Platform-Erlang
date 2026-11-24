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
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This),
        case (fun(Target_N66306) -> (get({Target_N66306, '$class'})):contains(Target_N66306, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["View Name: ", (get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, "OverrideObjectRootContextView()");
            false -> ok
        end.

% throws Exception
view(This) ->
        try
        try
            case (fun(Target_N66487) -> (get({Target_N66487, '$class'})):contains(Target_N66487, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["View Name: ", (fun(Target_N66574) -> (get({Target_N66574, '$class'})):getName(Target_N66574) end)((get({This, '$class'})):getTransformInfoInterface(This))]), This, "view()");
                false -> ok
            end,
            RootTransformInfoInterface = 'TransformInfoHttp':new((get({This, '$class'})):getTransformInfoInterface(This)),
            StringBuffer = 'StringMaker':new(),
            (get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66743) -> (get({Target_N66743, '$class'})):getStoreName(Target_N66743) end)((get({This, '$class'})):getTransformInfoInterface(This))),
            (get({StringBuffer, '$class'})):append(StringBuffer, get({'CommonSeps':getInstance(), 'SPACE'})),
            NameStart = (get({StringBuffer, '$class'})):toString(StringBuffer),
            case ((fun(Target_N66862) -> (get({Target_N66862, '$class'})):indexOf(Target_N66862, get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))) end)((fun(Target_N66869) -> (get({Target_N66869, '$class'})):getName(Target_N66869) end)((get({This, '$class'})):getTransformInfoInterface(This))) > 0) of
                true ->
                (get({RootTransformInfoInterface, '$class'})):setName(RootTransformInfoInterface, allbinary_java:string_concat([NameStart, get(allbinary_java:static_key('GeneratorTransformInfoData', 'NAME'))]));
                false ->
                case ((fun(Target_N66920) -> (get({Target_N66920, '$class'})):indexOf(Target_N66920, get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))) end)((fun(Target_N66927) -> (get({Target_N66927, '$class'})):getName(Target_N66927) end)((get({This, '$class'})):getTransformInfoInterface(This))) > 0) of
                true ->
                (get({RootTransformInfoInterface, '$class'})):setName(RootTransformInfoInterface, allbinary_java:string_concat([NameStart, get(allbinary_java:static_key('RootTransformInfoData', 'NAME'))]));
                false ->
                erlang:error({'Exception', "Override Currently Not Supported"})
            end
            end,
            OverrideObjectConfigDocument = (fun(Target_N67136) -> (get({Target_N67136, '$class'})):toXmlDoc(Target_N67136) end)((fun(Target_N67143) -> (get({Target_N67143, '$class'})):getObjectConfigInterface(Target_N67143) end)((get({This, '$class'})):getTransformInfoInterface(This))),
            case (fun(Target_N67182) -> (get({Target_N67182, '$class'})):contains(Target_N67182, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Retrieved OverrideObjectConfig: ", 'XmlDocumentHelper':toString(OverrideObjectConfigDocument)]), This, "view()");
                false -> ok
            end,
            TransformFactory = 'TransformFactory':getInstance(),
            RootComponentInterface = (get({TransformFactory, '$class'})):getInstance(TransformFactory, get({This, abeClientInformation}), (get({RootTransformInfoInterface, '$class'})):getName(RootTransformInfoInterface), RootTransformInfoInterface),
            TransformTemplateInterface = RootComponentInterface,
            ComponentInterface = (get({TransformFactory, '$class'})):getInstance(TransformFactory, get({This, abeClientInformation}), (get({TransformTemplateInterface, '$class'})):getName(TransformTemplateInterface), (get({RootComponentInterface, '$class'})):getTransformInfoInterface(RootComponentInterface)),
            TransformInfoObjectConfigInterface = (fun(Target_N67592) -> (get({Target_N67592, '$class'})):getInstance(Target_N67592, get({This, abeClientInformation}), (get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface), OverrideObjectConfigDocument) end)('TransformInfoObjectConfigAndManipulatorFactory':getInstance()),
            (fun(Target_N67673) -> (get({Target_N67673, '$class'})):setObjectConfigInterface(Target_N67673, TransformInfoObjectConfigInterface) end)((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)),
            case (fun(Target_N67712) -> (get({Target_N67712, '$class'})):contains(Target_N67712, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["Set OverrideObjectConfig: ", (fun(Target_N67799) -> (get({Target_N67799, '$class'})):toString(Target_N67799) end)((fun(Target_N67806) -> (get({Target_N67806, '$class'})):getObjectConfigInterface(Target_N67806) end)((get({ComponentInterface, '$class'})):getTransformInfoInterface(ComponentInterface)))]), This, "view()");
                false -> ok
            end,
            throw({'$return', (get({ComponentInterface, '$class'})):view(ComponentInterface)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67880) -> (get({Target_N67880, '$class'})):contains(Target_N67880, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

