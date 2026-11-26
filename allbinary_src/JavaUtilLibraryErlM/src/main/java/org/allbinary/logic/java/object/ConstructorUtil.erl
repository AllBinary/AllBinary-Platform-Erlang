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
% package org.allbinary.logic.java.anyType
% import java.lang.reflect.Constructor
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('ConstructorUtil').
-allbinary_package('org.allbinary.logic.java.anyType').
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

viewAll(MyClass, LineBreak) when (is_list(LineBreak) orelse LineBreak =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        Constructor = 'Class':getConstructors(MyClass),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "Constructors: "),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'ConstructorUtil':view(array:get(Index, Constructor), LineBreak))
        end, lists:seq(0, array:size(Constructor) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

view(Constructor, LineBreak) when (is_list(LineBreak) orelse LineBreak =:= undefined) ->
        try
        case (Constructor =/= undefined) of
            true ->
            CommonSeps = 'CommonSeps':getInstance(),
            StringBuffer = 'StringMaker':new(),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (erlang:get({Constructor, '$class'})):getName(Constructor)),
            Classes = (erlang:get({Constructor, '$class'})):getParameterTypes(Constructor),
            lists:foreach(fun(Index) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N66399) -> (erlang:get({Target_N66399, '$class'})):getName(Target_N66399) end)(array:get(Index, Classes))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COLON'})),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index)
            end, lists:seq(0, array:size(Classes) - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, LineBreak),
            throw({'$return', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)});
            false ->
            throw({'$return', "Constructor Null"})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

