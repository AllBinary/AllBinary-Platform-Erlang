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
% package views.admin.customizers
% import java.util.Arrays
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.globals.GLOBALS2
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.sort.StringComparator
% import org.allbinary.logic.visual.transform.info.CustomizerTransformInfoData
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizerData
% import org.allbinary.logic.visual.transform.template.customizer.TransformTemplateCustomizersData
% import org.allbinary.logic.visual.transform.template.customizer.bodies.BodyData
% import org.allbinary.logic.visual.transform.template.customizer.widgets.title.TitleData
% import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('CustomizersView').
-allbinary_package('views.admin.customizers').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, customizersVector, undefined),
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
        put({This, customizersVector}, (fun(Target_N66596) -> (get({Target_N66596, '$class'})):getNames(Target_N66596, (fun(Target_N66621) -> (get({Target_N66621, '$class'})):getStoreName(Target_N66621) end)((get({This, '$class'})):getWeblisketSession(This))) end)('TransformInfoEntityBuilder':getInstance())).

toXmlNode(This, Document) ->
        try
        try
            Node = (get({Document, '$class'})):createElement(Document, get(allbinary_java:static_key('TransformTemplateCustomizersData', 'NAME'))),
            UnsortedCustomizerViewVector = 'BasicArrayListD':new(),
            Size = (get({get({This, customizersVector}), '$class'})):size(get({This, customizersVector})),
            lists:foreach(fun(Index) ->
                put({local, viewName}, (get({get({This, customizersVector}), '$class'})):get(get({This, customizersVector}), Index)),
                case ((((allbinary_java:index_of(get({local, viewName}), get(allbinary_java:static_key('CustomizerTransformInfoData', 'NAME'))) > 0) andalso (allbinary_java:index_of(get({local, viewName}), get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) > 0)) andalso (allbinary_java:index_of(get({local, viewName}), get({'BodyData':getInstance(), 'VIEWNAMEKEY'})) > 0)) andalso (allbinary_java:index_of(get({local, viewName}), get({'TitleData':getInstance(), 'VIEWNAMEKEY'})) > 0)) of
                    true ->
                    (get({UnsortedCustomizerViewVector, '$class'})):add(UnsortedCustomizerViewVector, get({local, viewName}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            ObjectArray = (get({UnsortedCustomizerViewVector, '$class'})):toArray(UnsortedCustomizerViewVector),
            'Arrays':sort(ObjectArray, 'StringComparator':new()),
            lists:foreach(fun(Index) ->
                put({local, viewName}, array:get(Index, ObjectArray)),
                ViewNameNode = 'ModDomHelper':createNameValueNodes(Document, get(allbinary_java:static_key('TransformTemplateCustomizerData', 'NAME')), get({local, viewName}), (fun(Target_N67536) -> (get({Target_N67536, '$class'})):getPageNameHack(Target_N67536, get({local, viewName}), (fun(Target_N67569) -> (get({Target_N67569, '$class'})):getStoreName(Target_N67569) end)((get({This, '$class'})):getWeblisketSession(This))) end)('TransformTemplateCustomizerUtil':getInstance())),
                (get({Node, '$class'})):appendChild(Node, ViewNameNode)
            end, lists:seq(0, array:size(ObjectArray) - 1)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67744) -> (get({Target_N67744, '$class'})):contains(Target_N67744, get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68060) -> (get({Target_N68060, '$class'})):contains(Target_N68060, get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E);
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

