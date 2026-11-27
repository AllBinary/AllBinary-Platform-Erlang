%
% AllBinary Open License Version 1
% Copyright (c) 2022 AllBinary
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
% package org.allbinary.data.tree.dom
% import java.io.ByteArrayOutputStream
% import javax.xml.transform.stream.StreamResult
% import javax.xml.transform.stream.StreamSource
% import org.allbinary.logic.io.file.AbFile
% import org.allbinary.logic.io.path.AbPath

-module('AbXslHelper').
-allbinary_package('org.allbinary.data.tree.dom').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'AbXslHelper':new()),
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
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('AbXslHelper', instance)).

% throws Exception
translate(This, XsltFilePath, XmlFilePath) when (is_list(XsltFilePath) orelse XsltFilePath =:= undefined), (is_list(XmlFilePath) orelse XmlFilePath =:= undefined) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):toString(Target_N66199) end)((fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):translate(Target_N66206, 'StreamSource':new(XsltFilePath), 'StreamSource':new(XmlFilePath), 'StreamResult':new(OutputStream)) end)('XslHelper':getInstance()))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
% throws Exception
translate(This, XslFile, XmlFile) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(XslFile, 'AbPath') andalso allbinary_java:instance_of(XmlFile, 'AbPath')), translate__LAbPath_2LAbPath_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65850} -> apply(?MODULE, AllBinaryOverload_N65850, [This, XslFile, XmlFile]);
        false -> translate__LAbFile_2LAbFile_2(This, XslFile, XmlFile)
    end
% unreachable Java overload translate(AbPath xslPath, AbPath xmlPath) has the same guards as an earlier clause
.

% throws Exception
translate__LAbFile_2LAbFile_2(This, XslFile, XmlFile) ->
        (erlang:get({This, '$class'})):translate(This, (erlang:get({XslFile, '$class'})):getAbsolutePath(XslFile), (erlang:get({XmlFile, '$class'})):getAbsolutePath(XmlFile)).

% throws Exception
translate__LAbPath_2LAbPath_2(This, XslPath, XmlPath) ->
        (erlang:get({This, '$class'})):translate(This, (erlang:get({XslPath, '$class'})):getPath(XslPath), (erlang:get({XmlPath, '$class'})):getPath(XmlPath)).

% throws Exception
translate__LString_2LString_2(This, XsltFilePath, XmlFilePath) when (is_list(XsltFilePath) orelse XsltFilePath =:= undefined), (is_list(XmlFilePath) orelse XmlFilePath =:= undefined) ->
        try
        try
            OutputStream = 'ByteArrayOutputStream':new(),
            throw({'$return', (fun(Target_N66199) -> (erlang:get({Target_N66199, '$class'})):toString(Target_N66199) end)((fun(Target_N66206) -> (erlang:get({Target_N66206, '$class'})):translate(Target_N66206, 'StreamSource':new(XsltFilePath), 'StreamSource':new(XmlFilePath), 'StreamResult':new(OutputStream)) end)('XslHelper':getInstance()))})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error(E)
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.



