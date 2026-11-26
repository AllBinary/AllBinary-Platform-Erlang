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
% package views.business.context.modules.storefront.customizer.bodies.generic.title
% import org.allbinary.business.page.PageData
% import org.allbinary.data.tree.dom.DomNodeInterface
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringValidationUtil
% import org.allbinary.logic.visual.transform.StoreTransformer
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.template.customizer.bodies.title.TitleBodyValidation
% import org.allbinary.logic.visual.transform.template.util.TransformTemplateCustomizerUtil
% import org.apache.commons.lang3.StringEscapeUtils
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import views.business.context.modules.storefront.HttpStoreComponentView
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TitleBodyCustomizerView').
-allbinary_package('views.business.context.modules.storefront.customizer.bodies.generic.title').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements DomNodeInterface
-allbinary_super(['HttpStoreComponentView']).
-allbinary_implements(['DomNodeInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HttpStoreComponentView', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NAME'}, "None"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, titleBody, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
        'HttpStoreComponentView':'$init'(This, TransformInfoInterface),
        init_fields(This).

% throws Exception
addDomNodeInterfaces(This) ->
        (erlang:get({This, '$class'})):addDomNodeInterface(This, erlang:get({This, titleBody})),
        (erlang:get({This, '$class'})):addDomNodeInterface(This, This).

% throws Exception
toXmlNode(This, Document) ->
        erlang:put({local, ?MODULE, 'N66516', pageName}, (fun(Target_N66535) -> (erlang:get({Target_N66535, '$class'})):getPageNameHack(Target_N66535, (fun(Target_N66560) -> (erlang:get({Target_N66560, '$class'})):getName(Target_N66560) end)((erlang:get({This, '$class'})):getTransformInfoInterface(This)), (fun(Target_N66579) -> (erlang:get({Target_N66579, '$class'})):getStoreName(Target_N66579) end)((erlang:get({This, '$class'})):getWeblisketSession(This))) end)('TransformTemplateCustomizerUtil':getInstance())),
        case (fun(Target_N66619) -> (erlang:get({Target_N66619, '$class'})):isEmpty(Target_N66619, erlang:get({local, ?MODULE, 'N66516', pageName})) end)('StringValidationUtil':getInstance()) of
            true ->
            erlang:put({local, ?MODULE, 'N66516', pageName}, erlang:get(allbinary_java:static_key('TitleBodyCustomizerView', 'NAME')));
            false -> ok
        end,
        'ModDomHelper':createNameValueNodes(Document, erlang:get({'PageData':getInstance(), 'NAME'}), erlang:get({local, ?MODULE, 'N66516', pageName})).

% throws Exception
view(This) ->
        try
        try
            Success = 'XmlDocumentHelper':toString((erlang:get({This, '$class'})):getDoc(This)),
            Result = (fun(Target_N66895) -> (erlang:get({Target_N66895, '$class'})):translate(Target_N66895, Success) end)('StoreTransformer':new(erlang:get({This, abeClientInformation}), (erlang:get({This, '$class'})):getTransformInfoInterface(This))),
            throw({'$return', 'StringEscapeUtils':unescapeHtml3(Result)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67013) -> (erlang:get({Target_N67013, '$class'})):contains(Target_N67013, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67072) -> (erlang:get({Target_N67072, '$class'})):put(Target_N67072, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "view()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

