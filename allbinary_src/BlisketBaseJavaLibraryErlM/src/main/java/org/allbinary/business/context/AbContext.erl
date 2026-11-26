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
% package org.allbinary.business.context
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.http.request.session.WeblisketSessionInterface
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('AbContext').
-allbinary_package('org.allbinary.business.context').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    allbinary_java:init_field(This, pageContext, undefined),
    ok.


new(PropertiesHashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, PropertiesHashMap, PageContext),
    This.

'$init'(This, PropertiesHashMap, PageContext) ->
    init_fields(This),
        case (fun(Target_N66039) -> (erlang:get({Target_N66039, '$class'})):contains(Target_N66039, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66098) -> (erlang:get({Target_N66098, '$class'})):putF(Target_N66098, allbinary_java:string_concat(["Properties HashMap: ", (erlang:get({PropertiesHashMap, '$class'})):toString(PropertiesHashMap)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, propertiesHashMap}, PropertiesHashMap),
        erlang:put({This, pageContext}, PageContext).

getWeblisketSession(This) ->
        'WeblisketSession':new(erlang:get({This, propertiesHashMap}), erlang:get({This, pageContext})).

getPageContext(This) ->
        erlang:get({This, pageContext}).

getPropertiesHashMap(This) ->
        erlang:get({This, propertiesHashMap}).

