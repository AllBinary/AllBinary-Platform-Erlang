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
% package org.allbinary.logic.java.anyType.clazz
% import org.allbinary.logic.java.anyType.ConstructorUtil
% import org.allbinary.logic.java.anyType.InterfaceUtil
% import org.allbinary.logic.java.anyType.MethodUtil
% import org.allbinary.logic.string.StringMaker

-module('ClassUtil').
-allbinary_package('org.allbinary.logic.java.anyType.clazz').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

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

viewAll(AnyType, LineBreak) when (is_list(LineBreak) orelse LineBreak =:= undefined) ->
    case lists:keyfind(true, 1, [{(allbinary_java:instance_of(AnyType, 'Class')), viewAll__LClass_2LString_2}, {false, undefined}]) of
        {true, AllBinaryOverload_N65746} -> apply(?MODULE, AllBinaryOverload_N65746, [AnyType, LineBreak]);
        false -> viewAll__LAny_2LString_2(AnyType, LineBreak)
    end
% unreachable Java overload viewAll(Class myClass, String lineBreak) has the same guards as an earlier clause
.

viewAll__LAny_2LString_2(AnyType, LineBreak) when (is_list(LineBreak) orelse LineBreak =:= undefined) ->
        try
        case (AnyType =/= undefined) of
            true ->
            throw({'$return', 'ClassUtil':viewAll(erlang:get({AnyType, '$class'}), LineBreak)});
            false ->
            throw({'$return', "Object Null"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

viewAll__LClass_2LString_2(MyClass, LineBreak) when (is_list(LineBreak) orelse LineBreak =:= undefined) ->
        try
        case (MyClass =/= undefined) of
            true ->
            StringBuffer = 'StringMaker':new(),
            Classes = 'Class':getClasses(MyClass),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Class: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'Class':getName(MyClass)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " uses "),
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:size(Classes)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " other classes"),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Classes: "),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            lists:foreach(fun(Index) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Class: "),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66395) -> (erlang:get({Target_N66395, '$class'})):getName(Target_N66395) end)(array:get(Index, Classes))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak)
            end, lists:seq(0, array:size(Classes) - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'InterfaceUtil':viewAll(MyClass, LineBreak)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'ConstructorUtil':viewAll(MyClass, LineBreak)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'MethodUtil':viewAll(MyClass, LineBreak)),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false ->
            throw({'$return', "Class Null"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


