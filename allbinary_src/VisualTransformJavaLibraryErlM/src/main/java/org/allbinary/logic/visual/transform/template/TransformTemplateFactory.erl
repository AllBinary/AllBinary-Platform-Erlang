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
% package org.allbinary.logic.visual.transform.template
% import java.util.HashMap
% import javax.servlet.jsp.PageContext
% import org.allbinary.data.tables.transform.info.TransformInfoEntity
% import org.allbinary.data.tables.transform.info.TransformInfoEntityBuilder
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoInterface
% import org.allbinary.logic.visual.transform.info.TransformInfoObjectFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('TransformTemplateFactory').
-allbinary_package('org.allbinary.logic.visual.transform.template').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'TransformTemplateFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('TransformTemplateFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getInstance(This, AbeClientInformation, TemplateName, PropertiesHashMap, PageContext) when (is_list(TemplateName) orelse TemplateName =:= undefined) ->
        try
        try
            TransformInfoEntity = 'TransformInfoEntityBuilder':getInstance(),
            TransformInfoInterface = (erlang:get({TransformInfoEntity, '$class'})):get(TransformInfoEntity, TemplateName, PropertiesHashMap, PageContext),
            throw({'$return', (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):getInstance(Target_N66288, AbeClientInformation, TransformInfoInterface) end)('TransformInfoObjectFactory':getInstance())})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            Error = "Failed To Get Instance",
            case (fun(Target_N66387) -> (erlang:get({Target_N66387, '$class'})):contains(Target_N66387, erlang:get({'LogConfigTypeFactory':getInstance(), 'TAGHELPERFACTORYERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N66446) -> (erlang:get({Target_N66446, '$class'})):put(Target_N66446, allbinary_java:string_concat([allbinary_java:string_concat([Error, TemplateName]), "->TemplateFactory"]), This, "getInstance(viewName, HashMap, PageContext)", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

