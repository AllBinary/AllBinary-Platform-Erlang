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
% package org.allbinary.logic.visual.transform.info
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformInfoHttpComposite').
-allbinary_package('org.allbinary.logic.visual.transform.info').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, transformInfoInterface, undefined),
    ok.


new(TransformInfoInterface) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, TransformInfoInterface),
    This.

'$init'(This, TransformInfoInterface) ->
    init_fields(This),
        case (fun(Target_N65974) -> (erlang:get({Target_N65974, '$class'})):contains(Target_N65974, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEW'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66033) -> (erlang:get({Target_N66033, '$class'})):putF(Target_N66033, allbinary_java:string_concat(["View Name: ", (erlang:get({TransformInfoInterface, '$class'})):getName(TransformInfoInterface)]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, transformInfoInterface}, TransformInfoInterface).

% throws Exception
getTransformInfoInterface(This) ->
        erlang:get({This, transformInfoInterface}).

getWeblisketSession(This) ->
        'WeblisketSession':new((erlang:get({This, '$class'})):getPropertiesHashMap(This), (erlang:get({This, '$class'})):getPageContext(This)).

getPageContext(This) ->
        (fun(Target_N66327) -> (erlang:get({Target_N66327, '$class'})):getPageContext(Target_N66327) end)(erlang:get({This, transformInfoInterface})).

getPropertiesHashMap(This) ->
        (fun(Target_N66380) -> (erlang:get({Target_N66380, '$class'})):getPropertiesHashMap(Target_N66380) end)(erlang:get({This, transformInfoInterface})).

