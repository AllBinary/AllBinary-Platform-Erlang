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
% import org.allbinary.business.context.modules.storefront.StoreFrontViewFactory
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.search.SearchRequest
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformStoreDocument').
-allbinary_package('org.allbinary.logic.visual.transform.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TransformHttpRequestDocument']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TransformHttpRequestDocument', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


new(PageContext, WeblisketSession) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PageContext, WeblisketSession),
    This.

'$init'(This, PageContext, WeblisketSession) ->
        'TransformHttpRequestDocument':'$init'(This, PageContext, WeblisketSession),
        init_fields(This),
        try
            StoreName = (erlang:get({WeblisketSession, '$class'})):getStoreName(WeblisketSession),
            case (fun(Target_N66079) -> (erlang:get({Target_N66079, '$class'})):contains(Target_N66079, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66138) -> (erlang:get({Target_N66138, '$class'})):putF(Target_N66138, allbinary_java:string_concat(["Using Session StoreName: ", StoreName]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            (fun(Target_N66210) -> (erlang:get({Target_N66210, '$class'})):appendChild(Target_N66210, (fun(Target_N66230) -> (erlang:get({Target_N66230, '$class'})):toXmlNode(Target_N66230, (erlang:get({This, '$class'})):getDoc(This)) end)('StoreFrontViewFactory':getInstance(StoreName))) end)((erlang:get({This, '$class'})):getBaseNode(This)),
            (fun(Target_N66289) -> (erlang:get({Target_N66289, '$class'})):appendChild(Target_N66289, (fun(Target_N66309) -> (erlang:get({Target_N66309, '$class'})):toXmlNode(Target_N66309, (erlang:get({This, '$class'})):getDoc(This)) end)('RequestParams':new((erlang:get({PageContext, '$class'})):getRequest(PageContext)))) end)((erlang:get({This, '$class'})):getBaseNode(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66392) -> (erlang:get({Target_N66392, '$class'})):contains(Target_N66392, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66451) -> (erlang:get({Target_N66451, '$class'})):put(Target_N66451, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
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
        'TransformHttpRequestDocument':'$init'(This, SearchRequest),
        init_fields(This),
        try
            (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):appendChild(Target_N66657, (fun(Target_N66677) -> (erlang:get({Target_N66677, '$class'})):toXmlNode(Target_N66677, (erlang:get({This, '$class'})):getDoc(This)) end)('StoreFrontViewFactory':getInstance((fun(Target_N66701) -> (erlang:get({Target_N66701, '$class'})):getName(Target_N66701) end)((erlang:get({SearchRequest, '$class'})):getStoreFront(SearchRequest))))) end)((erlang:get({This, '$class'})):getBaseNode(This)),
            (fun(Target_N66752) -> (erlang:get({Target_N66752, '$class'})):appendChild(Target_N66752, (fun(Target_N66772) -> (erlang:get({Target_N66772, '$class'})):getParamsNode(Target_N66772, (erlang:get({This, '$class'})):getDoc(This)) end)((erlang:get({SearchRequest, '$class'})):getParams(SearchRequest))) end)((erlang:get({This, '$class'})):getBaseNode(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N66828) -> (erlang:get({Target_N66828, '$class'})):contains(Target_N66828, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66887) -> (erlang:get({Target_N66887, '$class'})):put(Target_N66887, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end.

