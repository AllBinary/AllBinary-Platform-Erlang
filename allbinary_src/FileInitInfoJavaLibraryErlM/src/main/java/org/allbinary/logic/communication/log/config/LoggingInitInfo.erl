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
% package org.allbinary.logic.communication.log.config
% import org.allbinary.data.tree.dom.DomSearchHelper
% import org.allbinary.data.tree.dom.document.DomDocumentHelper
% import org.allbinary.data.tree.dom.document.XmlDocumentHelper
% import org.allbinary.globals.PATH_GLOBALS
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.logic.io.AbFileLocalInputStream
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.w3c.dom.Document
% import org.w3c.dom.Node
% import org.w3c.dom.NodeList

-module('LoggingInitInfo').
-allbinary_package('org.allbinary.logic.communication.log.config').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, 'INITFILENAME'}, "logConfig.xml"),
    erlang:put({?MODULE, 'PACKAGE'}, erlang:get({'PATH_GLOBALS':getInstance(), 'INIT_PATH'})),
    erlang:put({?MODULE, logConfigInfoList}, undefined),
    erlang:put({?MODULE, hasRead}, false),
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

% throws Exception
getDoc() ->
        Path = allbinary_java:string_concat(['URLGLOBALS':getWebappPath(), erlang:get(allbinary_java:static_key('LoggingInitInfo', 'PACKAGE'))]),
        FILEABPATH = 'AbPath':new(Path, erlang:get(allbinary_java:static_key('LoggingInitInfo', 'INITFILENAME'))),
        File = 'AbFile':createAbFileFromAbPath(FILEABPATH),
        Document = 'DomDocumentHelper':create('AbFileLocalInputStream':new(File)),
        Document.

% throws Exception
write() ->
        try
            erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), false)
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

% throws Exception
read() ->
        try
            Document = 'LoggingInitInfo':getDoc(),
            LogConfigsNodeList = (erlang:get({Document, '$class'})):getElementsByTagName(Document, erlang:get({'LogConfigsData':getInstance(), 'NAME'})),
            LogConfigsNode = (erlang:get({LogConfigsNodeList, '$class'})):item(LogConfigsNodeList, 0),
            LogConfigNodeVector = 'DomSearchHelper':getAllNodes(erlang:get({'LogConfigData':getInstance(), 'NAME'}), (erlang:get({LogConfigsNode, '$class'})):getChildNodes(LogConfigsNode)),
            erlang:put(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList), 'BasicArrayListD':new()),
            Size = (erlang:get({LogConfigNodeVector, '$class'})):size(LogConfigNodeVector),
            lists:foreach(fun(I) ->
                Node = (erlang:get({LogConfigNodeVector, '$class'})):get(LogConfigNodeVector, I),
                LogConfigInfo = 'LogConfig':new(Node),
                (fun(Target_N67163) -> (erlang:get({Target_N67163, '$class'})):add(Target_N67163, LogConfigInfo) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)))
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end.

setHasRead(Value) when is_boolean(Value) ->
        erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), Value).

% throws Exception
updateIfNeeded() ->
        case (not erlang:get(allbinary_java:static_key('LoggingInitInfo', hasRead))) of
            true ->
            'LoggingInitInfo':read(),
            erlang:put(allbinary_java:static_key('LoggingInitInfo', hasRead), true),
            case (erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)) =:= undefined) of
                true ->
                erlang:error({'Exception', "Read Failed"});
                false -> ok
            end;
            false -> ok
        end.

isValid(This) ->
        try
        try
            throw({'$return', true})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

set(LogConfigInfoVector) ->
        erlang:put(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList), LogConfigInfoVector).

% throws Exception
get() ->
        'LoggingInitInfo':updateIfNeeded(),
        erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)).

% throws Exception
getTypeNameList() ->
        'LoggingInitInfo':updateIfNeeded(),
        AllLogTypeVector = 'BasicArrayListD':new(),
        Size = (fun(Target_N67952) -> (erlang:get({Target_N67952, '$class'})):size(Target_N67952) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList))),
        lists:foreach(fun(Index) ->
            LogConfigInfo = array:get(Index, erlang:get({erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)), objectArray})),
            LogTypeVector = (erlang:get({LogConfigInfo, '$class'})):getTypeVector(LogConfigInfo),
            case (erlang:get({LogConfigInfo, '$class'})):isEnabled(LogConfigInfo) of
                true ->
                (erlang:get({AllLogTypeVector, '$class'})):addAllList(AllLogTypeVector, LogTypeVector);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        AllLogTypeVector.

% throws Exception
getTypeList() ->
        'LoggingInitInfo':updateIfNeeded(),
        AllLogTypeVector = 'BasicArrayListD':new(),
        Size = (fun(Target_N68386) -> (erlang:get({Target_N68386, '$class'})):size(Target_N68386) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList))),
        lists:foreach(fun(Index) ->
            LogConfigInfo = array:get(Index, erlang:get({erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList)), objectArray})),
            LogTypeVector = (erlang:get({LogConfigInfo, '$class'})):getTypeVector(LogConfigInfo),
            case (erlang:get({LogConfigInfo, '$class'})):isEnabled(LogConfigInfo) of
                true ->
                (erlang:get({AllLogTypeVector, '$class'})):addAllList(AllLogTypeVector, LogTypeVector);
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        AllLogTypeVector.

% throws Exception
getNumberOfLogConfigs(This) ->
        (fun(Target_N68746) -> (erlang:get({Target_N68746, '$class'})):size(Target_N68746) end)(erlang:get(allbinary_java:static_key('LoggingInitInfo', logConfigInfoList))).

toString(This) ->
        try
        try
            Document = 'LoggingInitInfo':getDoc(),
            throw({'$return', 'XmlDocumentHelper':toString(Document)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            throw({'$return', "Error"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

