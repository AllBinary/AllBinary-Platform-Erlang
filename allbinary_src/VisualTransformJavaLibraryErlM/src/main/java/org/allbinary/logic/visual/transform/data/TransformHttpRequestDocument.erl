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
% package org.allbinary.logic.visual.transform.data
% import javax.servlet.http.HttpServletRequest
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.communication.http.AcceptableResponseGenerator
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformHttpRequestDocument').
-allbinary_package('org.allbinary.logic.visual.transform.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements TransformDocumentInterface
-allbinary_implements(['TransformDocumentInterface']).

static_init() ->
    erlang:put({?MODULE, language}, "en"),
    erlang:put({?MODULE, local}, "US"),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, baseNode, undefined),
    allbinary_java:init_field(This, document, undefined),
    ok.


new(PageContext, WeblisketSession) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PageContext, WeblisketSession),
    This.

'$init'(This, PageContext, WeblisketSession) ->
    init_fields(This),
        try
            ContentType = (fun(Target_N66354) -> (erlang:get({Target_N66354, '$class'})):get(Target_N66354, (erlang:get({PageContext, '$class'})):getRequest(PageContext)) end)('AcceptableResponseGenerator':getInstance()),
            erlang:put({This, document}, 'DomDocumentHelper':create()),
            ContentTypeNode = (fun(Target_N66472) -> (erlang:get({Target_N66472, '$class'})):createElement(Target_N66472, ContentType) end)(erlang:get({This, document})),
            LanguageTypeNode = (fun(Target_N66529) -> (erlang:get({Target_N66529, '$class'})):createElement(Target_N66529, erlang:get(allbinary_java:static_key('TransformHttpRequestDocument', language))) end)(erlang:get({This, document})),
            LocalTypeNode = (fun(Target_N66586) -> (erlang:get({Target_N66586, '$class'})):createElement(Target_N66586, erlang:get(allbinary_java:static_key('TransformHttpRequestDocument', local))) end)(erlang:get({This, document})),
            erlang:put({This, baseNode}, LocalTypeNode),
            (erlang:get({LanguageTypeNode, '$class'})):appendChild(LanguageTypeNode, LocalTypeNode),
            (erlang:get({ContentTypeNode, '$class'})):appendChild(ContentTypeNode, LanguageTypeNode),
            (fun(Target_N66725) -> (erlang:get({Target_N66725, '$class'})):appendChild(Target_N66725, ContentTypeNode) end)(erlang:get({This, document})),
            case (fun(Target_N66759) -> (erlang:get({Target_N66759, '$class'})):contains(Target_N66759, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66818) -> (erlang:get({Target_N66818, '$class'})):putF(Target_N66818, (erlang:get({This, '$class'})):log(This), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66892) -> (erlang:get({Target_N66892, '$class'})):contains(Target_N66892, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66951) -> (erlang:get({Target_N66951, '$class'})):put(Target_N66951, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

new(SearchRequest) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, SearchRequest),
    This.

'$init'(This, SearchRequest) ->
    init_fields(This),
        try
            ContentType = (erlang:get({SearchRequest, '$class'})):getContentType(SearchRequest),
            erlang:put({This, document}, 'DomDocumentHelper':create()),
            ContentTypeNode = (fun(Target_N67228) -> (erlang:get({Target_N67228, '$class'})):createElement(Target_N67228, ContentType) end)(erlang:get({This, document})),
            LanguageTypeNode = (fun(Target_N67285) -> (erlang:get({Target_N67285, '$class'})):createElement(Target_N67285, erlang:get(allbinary_java:static_key('TransformHttpRequestDocument', language))) end)(erlang:get({This, document})),
            LocalTypeNode = (fun(Target_N67342) -> (erlang:get({Target_N67342, '$class'})):createElement(Target_N67342, erlang:get(allbinary_java:static_key('TransformHttpRequestDocument', local))) end)(erlang:get({This, document})),
            erlang:put({This, baseNode}, LocalTypeNode),
            (erlang:get({LanguageTypeNode, '$class'})):appendChild(LanguageTypeNode, LocalTypeNode),
            (erlang:get({ContentTypeNode, '$class'})):appendChild(ContentTypeNode, LanguageTypeNode),
            (fun(Target_N67481) -> (erlang:get({Target_N67481, '$class'})):appendChild(Target_N67481, ContentTypeNode) end)(erlang:get({This, document}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N67527) -> (erlang:get({Target_N67527, '$class'})):contains(Target_N67527, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N67586) -> (erlang:get({Target_N67586, '$class'})):put(Target_N67586, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

getBaseNode(This) ->
        erlang:get({This, baseNode}).

getDoc(This) ->
        erlang:get({This, document}).

% throws Exception
log(This) ->
        StringBuffer = 'StringMaker':new(),
        case (erlang:get({This, baseNode}) =/= undefined) of
            true ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "BaseNode: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N67985) -> (erlang:get({Target_N67985, '$class'})):getNodeName(Target_N67985) end)(erlang:get({This, baseNode})));
            false ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Log-Error: BaseNode is Null")
        end,
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "\nDocument: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'XmlDocumentHelper':toString(erlang:get({This, document}))),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

