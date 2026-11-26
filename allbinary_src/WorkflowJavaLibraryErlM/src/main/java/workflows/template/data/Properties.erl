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
% package workflows.template.data
% import java.util.HashMap
% import javax.servlet.jsp.tagext.TagSupport
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('Properties').
-allbinary_package('workflows.template.data').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, propertiesHashMap, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        case (fun(Target_N65944) -> (erlang:get({Target_N65944, '$class'})):contains(Target_N65944, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66003) -> (erlang:get({Target_N66003, '$class'})):putF(Target_N66003, "Start/Tag", This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, propertiesHashMap}, (fun(Target_N66073) -> (erlang:get({Target_N66073, '$class'})):createHashMap(Target_N66073) end)('StdUtil':getInstance())).

getPropertiesHashMap(This) ->
        erlang:get({This, propertiesHashMap}).

doEndTag(This) ->
        case (fun(Target_N66169) -> (erlang:get({Target_N66169, '$class'})):contains(Target_N66169, erlang:get({'LogConfigTypeFactory':getInstance(), 'JSPTAG'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
            true ->
            (fun(Target_N66228) -> (erlang:get({Target_N66228, '$class'})):putF(Target_N66228, "Tag Ended", This, "doEndTag") end)(erlang:get({This, logUtil}));
            false -> ok
        end,
        erlang:put({This, propertiesHashMap}, (fun(Target_N66283) -> (erlang:get({Target_N66283, '$class'})):createHashMap(Target_N66283) end)('StdUtil':getInstance())),
        erlang:get(allbinary_java:static_key('TagSupport', 'EVAL_PAGE')).

