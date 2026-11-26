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
% package org.allbinary.logic.java.array
% import org.allbinary.logic.string.StringMaker

-module('IntArrayUtil').
-allbinary_package('org.allbinary.logic.java.array').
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

toString(Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(Index, Array)),
            case (Index < array:size(Array)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                false -> ok
            end
        end, lists:seq(0, array:size(Array) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)
% unreachable Java overload toString(ArrayType array) has the same guards as an earlier clause

% unreachable Java overload toString(ArrayType array) has the same guards as an earlier clause
.

toString___3I(Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, array:get(Index, Array)),
            case (Index < array:size(Array)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                false -> ok
            end
        end, lists:seq(0, array:size(Array) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toString___3_3I(Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "{"),
            lists:foreach(fun(Index2) ->
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(array:get(Index2, array:get(Index, Array)))),
                case (Index2 < (array:size(array:get(Index, Array)) - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                    false -> ok
                end
            end, lists:seq(0, array:size(array:get(Index, Array)) - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "}"),
            case (Index < (array:size(Array) - 1)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", \n");
                false -> ok
            end
        end, lists:seq(0, array:size(Array) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toString___3_3_3I(Array) when (is_tuple(Array) orelse Array =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "{"),
            lists:foreach(fun(Index2) ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "{"),
                lists:foreach(fun(Index3) ->
                    (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(array:get(Index3, array:get(Index2, array:get(Index, Array))))),
                    case (Index3 < (array:size(array:get(Index2, array:get(Index, Array))) - 1)) of
                        true ->
                        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                        false -> ok
                    end
                end, lists:seq(0, array:size(array:get(Index2, array:get(Index, Array))) - 1)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "}"),
                case (Index2 < (array:size(array:get(Index, Array)) - 1)) of
                    true ->
                    (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", ");
                    false -> ok
                end
            end, lists:seq(0, array:size(array:get(Index, Array)) - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "}"),
            case (Index < (array:size(Array) - 1)) of
                true ->
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, ", \n");
                false -> ok
            end
        end, lists:seq(0, array:size(Array) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).



