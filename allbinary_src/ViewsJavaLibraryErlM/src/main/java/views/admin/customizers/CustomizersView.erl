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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, customizersVector, undefined),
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
        erlang:put({This, customizersVector}, (fun(Target_N66596) -> (erlang:get({Target_N66596, '$class'})):getNames(Target_N66596, (fun(Target_N66621) -> (erlang:get({Target_N66621, '$class'})):getStoreName(Target_N66621) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('TransformInfoEntityBuilder':getInstance())).

toXmlNode(This, Document) ->
        try
        try
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get(allbinary_java:static_key('TransformTemplateCustomizersData', 'NAME'))),
            UnsortedCustomizerViewVector = 'BasicArrayListD':new(),
            Size = (fun(Target_N66842) -> (erlang:get({Target_N66842, '$class'})):size(Target_N66842) end)(erlang:get({This, customizersVector})),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66693', viewName}, (fun(Target_N66902) -> (erlang:get({Target_N66902, '$class'})):get(Target_N66902, Index) end)(erlang:get({This, customizersVector}))),
                case ((((allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66693', viewName}), erlang:get(allbinary_java:static_key('CustomizerTransformInfoData', 'NAME'))) > 0) andalso (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66693', viewName}), erlang:get(allbinary_java:static_key('GLOBALS2', 'EDIT'))) > 0)) andalso (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66693', viewName}), erlang:get({'BodyData':getInstance(), 'VIEWNAMEKEY'})) > 0)) andalso (allbinary_java:index_of(erlang:get({local, ?MODULE, 'N66693', viewName}), erlang:get({'TitleData':getInstance(), 'VIEWNAMEKEY'})) > 0)) of
                    true ->
                    (erlang:get({UnsortedCustomizerViewVector, '$class'})):add(UnsortedCustomizerViewVector, erlang:get({local, ?MODULE, 'N66693', viewName}));
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            ObjectArray = (erlang:get({UnsortedCustomizerViewVector, '$class'})):toArray(UnsortedCustomizerViewVector),
            'Arrays':sort(ObjectArray, 'StringComparator':new()),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N66693', viewName}, array:get(Index, ObjectArray)),
                ViewNameNode = 'ModDomHelper':createNameValueNodes(Document, erlang:get(allbinary_java:static_key('TransformTemplateCustomizerData', 'NAME')), erlang:get({local, ?MODULE, 'N66693', viewName}), (fun(Target_N67536) -> (erlang:get({Target_N67536, '$class'})):getPageNameHack(Target_N67536, erlang:get({local, ?MODULE, 'N66693', viewName}), (fun(Target_N67569) -> (erlang:get({Target_N67569, '$class'})):getStoreName(Target_N67569) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('TransformTemplateCustomizerUtil':getInstance())),
                (erlang:get({Node, '$class'})):appendChild(Node, ViewNameNode)
            end, lists:seq(0, array:size(ObjectArray) - 1)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67744) -> (erlang:get({Target_N67744, '$class'})):contains(Target_N67744, erlang:get({'LogConfigTypeFactory':getInstance(), 'XSLLOGGINGERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67803) -> (erlang:get({Target_N67803, '$class'})):put(Target_N67803, erlang:get({erlang:get({This, commonStrings}), 'FAILURE'}), This, "toXmlNode", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
view(This) ->
        try
        try
            (erlang:get({This, '$class'})):addDomNodeInterfaces(This),
            throw({'$return', 'HttpStoreComponentView':view(This)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N68060) -> (erlang:get({Target_N68060, '$class'})):contains(Target_N68060, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):put(Target_N68119, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

