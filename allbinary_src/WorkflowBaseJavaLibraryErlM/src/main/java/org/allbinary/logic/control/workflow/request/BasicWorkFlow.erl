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
    put({This, logUtil}, 'LogUtil':getInstance()),
    put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, workFlowDoc, undefined),
    allbinary_java:init_field(This, workFlowName, undefined),
    allbinary_java:init_field(This, storeName, undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        put({This, workFlowName}, get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
        put({This, workFlowDoc}, 'DomDocumentHelper':create()),
        WorkFlowNode = (get({get({This, workFlowDoc}), '$class'})):createElement(get({This, workFlowDoc}), get({'WorkFlowData':getInstance(), 'WORKFLOW'})),
        (get({get({This, workFlowDoc}), '$class'})):appendChild(get({This, workFlowDoc}), WorkFlowNode).

new(HashMap, PageContext) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap, PageContext),
    This.

'$init'(This, HashMap, PageContext) ->
    init_fields(This),
        WeblisketSession = 'WeblisketSession':new(HashMap, PageContext),
        put({This, storeName}, (get({WeblisketSession, '$class'})):getStoreName(WeblisketSession)),
        RequestHashMap = (fun(Target_N66838) -> (get({Target_N66838, '$class'})):toHashMap(Target_N66838) end)('RequestParams':new(PageContext)),
        put({This, workFlowName}, (get({RequestHashMap, '$class'})):get(RequestHashMap, get({'WorkFlowData':getInstance(), 'NAME'}))),
        put({This, workFlowDoc}, 'DomDocumentHelper':create((get({RequestHashMap, '$class'})):get(RequestHashMap, get({'WorkFlowData':getInstance(), 'DATA'})))).

new(HashMap) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This, HashMap),
    This.

'$init'(This, HashMap) ->
    init_fields(This),
        put({This, workFlowName}, (get({HashMap, '$class'})):get(HashMap, get({'WorkFlowData':getInstance(), 'NAME'}))),
        put({This, storeName}, (get({HashMap, '$class'})):get(HashMap, get({'StoreFrontData':getInstance(), 'NAME'}))),
        put({This, workFlowDoc}, 'DomDocumentHelper':create((get({HashMap, '$class'})):get(HashMap, get({'WorkFlowData':getInstance(), 'DATA'})))).

getName(This) ->
        get({This, workFlowName}).

getStoreName(This) ->
        get({This, storeName}).

getKey(This) ->
        (get({This, '$class'})):getName(This).

% throws Exception
toVector(This) ->
        Values = 'BasicArrayListD':new(),
        (get({Values, '$class'})):add(Values, get({This, workFlowName})),
        (get({Values, '$class'})):add(Values, get({This, storeName})),
        (get({Values, '$class'})):add(Values, 'XmlDocumentHelper':toString(get({This, workFlowDoc}))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N67807) -> (get({Target_N67807, '$class'})):toString(Target_N67807) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({Values, '$class'})):add(Values, Time),
        (get({Values, '$class'})):add(Values, Time),
        Values.

% throws Exception
toHashMap(This) ->
        HashMap = (fun(Target_N67990) -> (get({Target_N67990, '$class'})):createHashMap(Target_N67990) end)('StdUtil':getInstance()),
        (get({HashMap, '$class'})):put(HashMap, get({'WorkFlowData':getInstance(), 'NAME'}), get({This, workFlowName})),
        (get({HashMap, '$class'})):put(HashMap, get({'StoreFrontData':getInstance(), 'NAME'}), get({This, storeName})),
        (get({HashMap, '$class'})):put(HashMap, get({'WorkFlowData':getInstance(), 'DATA'}), 'XmlDocumentHelper':toString(get({This, workFlowDoc}))),
        Calendar = 'JavaCalendar':getInstance(),
        Time = allbinary_java:to_string((fun(Target_N68290) -> (get({Target_N68290, '$class'})):toString(Target_N68290) end)((get({Calendar, '$class'})):getTimeInMillis(Calendar))),
        (get({HashMap, '$class'})):put(HashMap, get({'EntryData':getInstance(), 'LASTMODIFIED'}), Time),
        HashMap.

toXmlNode(This, Document) ->
        try
        try
            HashMap = (get({This, '$class'})):toHashMap(This),
            KeySet = (get({HashMap, '$class'})):keySet(HashMap),
            Node = (get({Document, '$class'})):createElement(Document, get({'WorkFlowData':getInstance(), 'WORKFLOW'})),
            NameArray = (get({KeySet, '$class'})):toArray(KeySet),
            Size = array:size(NameArray),
            lists:foreach(fun(Index) ->
                Name = array:get(Index, NameArray),
                Value = (get({HashMap, '$class'})):get(HashMap, Name),
                (get({Node, '$class'})):appendChild(Node, 'ModDomHelper':createNameValueNodes(Document, Name, Value))
            end, lists:seq(0, Size - 1)),
            throw({'$return', Node})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69007) -> (get({Target_N69007, '$class'})):contains(Target_N69007, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlNode()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toXmlDoc(This) ->
        try
        try
            throw({'$return', get({This, workFlowDoc})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69260) -> (get({Target_N69260, '$class'})):contains(Target_N69260, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, "toXmlDoc()", E);
                false -> ok
            end,
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

isValid(This) ->
        try
        try
            put({local, returnBoolean}, true),
            case (get({This, workFlowName}) =:= undefined) of
                true ->
                put({local, returnBoolean}, false);
                false -> ok
            end,
            throw({'$return', get({local, returnBoolean})})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69579) -> (get({Target_N69579, '$class'})):contains(Target_N69579, get({'LogConfigTypeFactory':getInstance(), 'SQLTAGSERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to validate", This, get({get({This, commonStrings}), 'IS_VALID'}), E);
                false -> ok
            end,
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

validationInfo(This) ->
        try
        try
            StringBuffer = 'StringMaker':new(),
            case (get({This, workFlowName}) =:= undefined) of
                true ->
                (get({StringBuffer, '$class'})):append(StringBuffer, "No WorkFlow name specified.");
                false -> ok
            end,
            throw({'$return', (get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            case (fun(Target_N69906) -> (get({Target_N69906, '$class'})):contains(Target_N69906, get({'LogConfigTypeFactory':getInstance(), 'VIEWERROR'})) end)(get(allbinary_java:static_key('LogConfigTypes', 'LOGGING'))) of
                true ->
                (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), "Failed to generate validation error info", This, "validationInfo()", E);
                false -> ok
            end,
            throw({'$return', "Error Getting Validation Info"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toValidationInfoDoc(This) ->
        undefined.

toValidationInfoNode(This, Document) ->
        undefined.

