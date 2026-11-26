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
% package org.allbinary.logic.communication.log.config.type
% import org.allbinary.data.tree.dom.DomNodeHelper
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.communication.log.config.LoggingInitInfo
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Node

-module('LogConfigTypes').
-allbinary_package('org.allbinary.logic.communication.log.config.type').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'JSP_ERROR_NO_FUNCTION'}, "in JSP Not In Function"),
    erlang:put({?MODULE, 'LOGGING'}, 'BasicArrayListD':new()),
        'LogConfigTypes':init(),
    ok.

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init() ->
        try
            'PreLogUtil':put("Initialize LogconfigTypes", "LogConfigTypes", "init()"),
            'LogConfigTypeFactory':getInstance(),
            LoggingInitInfo = 'LoggingInitInfo':new(),
            LogConfigTypeVector = (erlang:get({LoggingInitInfo, '$class'})):getTypeList(LoggingInitInfo),
            'PreLogUtil':put(allbinary_java:string_concat(["Number Of Log Configs: ", (erlang:get({LoggingInitInfo, '$class'})):getNumberOfLogConfigs(LoggingInitInfo)]), "LogConfigTypes", "init()"),
            'PreLogUtil':put(allbinary_java:string_concat(["Number Of Log Config Type Names: ", (erlang:get({LogConfigTypeVector, '$class'})):size(LogConfigTypeVector)]), "LogConfigTypes", "init()"),
            (fun(Target_N66254) -> (erlang:get({Target_N66254, '$class'})):addAllList(Target_N66254, LogConfigTypeVector) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))),
            (fun(Target_N66293) -> (erlang:get({Target_N66293, '$class'})):add(Target_N66293, erlang:get({'LogConfigTypeFactory':getInstance(), 'NETBEANS_MODULE'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING')))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putSE("Unable to initialize LogConfigTypes", "LogConfigTypes", "init()", E)
        end.

% throws Exception
getInstance(Node) ->
        try
        NameValueNode = 'DomSearchHelper':getNode(erlang:get({'LogConfigTypeData':getInstance(), 'NAME'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        Name = 'DomNodeHelper':getTextNodeValue(NameValueNode),
        DescriptionValueNode = 'DomSearchHelper':getNodeNoThrow(erlang:get({'LogConfigTypeData':getInstance(), 'DESCRIPTION'}), (erlang:get({Node, '$class'})):getChildNodes(Node)),
        case (DescriptionValueNode =/= undefined) of
            true ->
            Description = 'DomNodeHelper':getTextNodeValue(DescriptionValueNode);
            false -> ok
        end,
        AvailableLogConfigTypes = erlang:get(allbinary_java:static_key('LogConfigType', availableLogConfigTypes)),
        Size = (erlang:get({AvailableLogConfigTypes, '$class'})):size(AvailableLogConfigTypes),
        erlang:put({local, ?MODULE, 'N66451', logConfigType}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66451', logConfigType}, (erlang:get({AvailableLogConfigTypes, '$class'})):get(AvailableLogConfigTypes, Index)),
            case ((fun(Target_N66988) -> (erlang:get({Target_N66988, '$class'})):compareTo(Target_N66988, Name) end)((fun(Target_N66995) -> (erlang:get({Target_N66995, '$class'})):getName(Target_N66995) end)(erlang:get({local, ?MODULE, 'N66451', logConfigType}))) =:= 0) of
                true ->
                throw({'$return', erlang:get({local, ?MODULE, 'N66451', logConfigType})});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        erlang:error({'Exception', allbinary_java:string_concat(["No Such LogConfigType: ", Name])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

