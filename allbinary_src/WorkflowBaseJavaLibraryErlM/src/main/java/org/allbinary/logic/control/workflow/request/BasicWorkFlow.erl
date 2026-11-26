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
% package org.allbinary.logic.control.workflow.request
% import java.util.Calendar
% import java.util.HashMap
% import java.util.Set
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import javax.servlet.jsp.PageContext
% import org.allbinary.business.context.modules.storefront.StoreFrontData
% import org.allbinary.business.entry.EntryData
% import org.allbinary.data.tree.dom.ModDomHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.communication.http.request.RequestParams
% import org.allbinary.logic.communication.http.request.session.WeblisketSession
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.control.workflow.WorkFlowData
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonStrings
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.allbinary.logic.communication.log.config.type.LogConfigTypeFactory
% import org.allbinary.logic.communication.log.config.type.LogConfigTypes

-module('BasicWorkFlow').
-allbinary_package('org.allbinary.logic.control.workflow.request').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, workFlowDoc, undefined),
    allbinary_java:init_field(This, workFlowName, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, workFlowName}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        erlang:put({This, workFlowDoc}, 'DomDocumentHelper':create()),
        WorkFlowNode = (fun(Target_N66611) -> (erlang:get({Target_N66611, '$class'})):createElement(Target_N66611, erlang:get({'WorkFlowData':getInstance(), 'WORKFLOW'})) end)(erlang:get({This, workFlowDoc})),
        (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):appendChild(Target_N66676, WorkFlowNode) end)(erlang:get({This, workFlowDoc})).

new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    init_fields(This),
        WeblisketSession = 'WeblisketSession':new(HashMap, PageContext),
        erlang:put({This, storeName}, (erlang:get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)),
        RequestHashMap = (fun(Target_N66838) -> (erlang:get({Target_N66838, '$class'})):toHashMap(Target_N66838) end)('RequestParams':new(PageContext)),
        erlang:put({This, workFlowName}, (erlang:get({RequestHashMap, '$class'})):get(RequestHashMap, erlang:get({'WorkFlowData':getInstance(), 'NAME'}))),
        erlang:put({This, workFlowDoc}, 'DomDocumentHelper':create((erlang:get({RequestHashMap, '$class'})):get(RequestHashMap, erlang:get({'WorkFlowData':getInstance(), 'DATA'})))).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        erlang:put({This, workFlowName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'WorkFlowData':getInstance(), 'NAME'}))),
        erlang:put({This, storeName}, (erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}))),
        erlang:put({This, workFlowDoc}, 'DomDocumentHelper':create((erlang:get({HashMap, '$class'})):get(HashMap, erlang:get({'WorkFlowData':getInstance(), 'DATA'})))).

getName(This) ->
        erlang:get({This, workFlowName}).

getStoreName(This) ->
        erlang:get({This, storeName}).

getKey(This) ->
        (erlang:get({This, '$class'})):getName(This).

% throws Exception
toVector(This) ->
        Values = 'BasicArrayListD':new(),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, workFlowName})),
        (erlang:get({Values, '$class'})):add(Values, erlang:get({This, storeName})),
        (erlang:get({Values, '$class'})):add(Values, 'XmlDocumentHelper':toString(erlang:get({This, workFlowDoc}))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67807) -> (erlang:get({Target_N67807, '$class'})):toString(Target_N67807) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({Values, '$class'})):add(Values, Time),
        (erlang:get({Values, '$class'})):add(Values, Time),
        Values.

% throws Exception
toHashMap(This) ->
        HashMap = (fun(Target_N67990) -> (erlang:get({Target_N67990, '$class'})):createHashMap(Target_N67990) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'WorkFlowData':getInstance(), 'NAME'}), erlang:get({This, workFlowName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'StoreFrontData':getInstance(), 'NAME'}), erlang:get({This, storeName})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'WorkFlowData':getInstance(), 'DATA'}), 'XmlDocumentHelper':toString(erlang:get({This, workFlowDoc}))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68290) -> (erlang:get({Target_N68290, '$class'})):toString(Target_N68290) end)((erlang:get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        HashMap.

toXmlNode(This, Document) ->
        try
        try
            HashMap = (erlang:get({This, '$class'})):toHashMap(This),
            KeySet = (erlang:get({HashMap, '$class'})):keySet(HashMap),
            Node = (erlang:get({Document, '$class'})):createElement(Document, erlang:get({'WorkFlowData':getInstance(), 'WORKFLOW'})),
            NameArray = (erlang:get({KeySet, '$class'})):toArray(KeySet),
            Size = array:size(NameArray),
            lists:foreach(fun(Index) ->
                Name = array:get(Index, NameArray),
                Value = (erlang:get({HashMap, '$class'})):get(HashMap, Name),
                (erlang:get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, Value))
            end, lists:seq(0, Size - 1)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69007) -> (erlang:get({Target_N69007, '$class'})):contains(Target_N69007, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69066) -> (erlang:get({Target_N69066, '$class'})):put(Target_N69066, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlDoc(This) ->
        try
        try
            throw({'$return', erlang:get({This, workFlowDoc})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69260) -> (erlang:get({Target_N69260, '$class'})):contains(Target_N69260, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69319) -> (erlang:get({Target_N69319, '$class'})):put(Target_N69319, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlDoc()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        try
            erlang:put({local, ?MODULE, 'N69430', returnBoolean}, true),
            case (erlang:get({This, workFlowName}) =:= undefined) of
                true ->
                erlang:put({local, ?MODULE, 'N69430', returnBoolean}, false);
                false -> ok
            end,
            throw({'$return', erlang:get({local, ?MODULE, 'N69430', returnBoolean})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69579) -> (erlang:get({Target_N69579, '$class'})):contains(Target_N69579, erlang:get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69638) -> (erlang:get({Target_N69638, '$class'})):put(Target_N69638, "Failed to validate", This, erlang:get({erlang:get({This, commonStrings}), 'IS_VALID'}), E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (erlang:get({This, workFlowName}) =:= undefined) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "No WorkFlow name specified.");
                false -> ok
            end,
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69906) -> (erlang:get({Target_N69906, '$class'})):contains(Target_N69906, erlang:get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(erlang:get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (fun(Target_N69965) -> (erlang:get({Target_N69965, '$class'})):put(Target_N69965, "Failed to generate validation error info", This, "validationInfo()", E) end)(erlang:get({This, logUtil}));
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

