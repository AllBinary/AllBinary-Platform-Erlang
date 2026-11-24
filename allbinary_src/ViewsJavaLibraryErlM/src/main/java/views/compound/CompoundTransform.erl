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
% package views.compound
% import java.io.InputStream
% import javax.xml.transform.URIResolver
% import org.allbinary.data.tree.dom.BasicUriResolver
% import org.allbinary.data.tree.dom.StoreUriResolver
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.ServiceClientInformationInterfaceFactory
% import org.allbinary.logic.visual.transform.AbTransformer
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import views.compound.objectConfig.CompoundContextTransformInfoObjectConfig
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CompoundTransform').
-allbinary_package('views.compound').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbTransformer']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbTransformer', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, abeClientInformation}, 'ServiceClientInformationInterfaceFactory':getInstance()),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'AbTransformer':'$init'(This, TransformInfoInterface),
        init_fields(This),
        (get({This, '$class'})):setURIResolver(This, 'StoreUriResolver':new((get({This, '$class'})):getTransformInfoInterface(This), (get({This, '$class'})):getURIResolver(This))),
        ObjectConfig = 'CompoundContextTransformInfoObjectConfig':new(get({This, abeClientInformation}), (get({This, '$class'})):getTransformInfoInterface(This), (fun(Target_N66253) -> (get({Target_N66253, '$class'})):toXmlDoc(Target_N66253) end)((fun(Target_N66260) -> (get({Target_N66260, '$class'})):getObjectConfigInterface(Target_N66260) end)((get({This, '$class'})):getTransformInfoInterface(This)))),
        case (fun(Target_N66301) -> (get({Target_N66301, '$class'})):contains(Target_N66301, get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), allbinary_java:string_concat(["\nObjectConfig: \n", (get({ObjectConfig, '$class'})):toString(ObjectConfig)]), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}));
            false -> ok
        end,
        TemplateInputStream = (get({ObjectConfig, '$class'})):createInputStream(ObjectConfig),
        (get({This, '$class'})):setInputStream(This, TemplateInputStream).

