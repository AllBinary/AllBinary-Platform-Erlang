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
% package org.allbinary.game.rand
% import java.util.Random
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('MyRandomFactory').
-allbinary_package('org.allbinary.game.rand').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MyRandomFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
    allbinary_java:init_field(This, rand, undefined),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('MyRandomFactory', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, rand}, 'JavaRandom':new(erlang:system_time(millisecond))).

setSeed(This, Seed) when is_integer(Seed) ->
        erlang:put({This, rand}, 'JavaRandom':new(Seed)).

getNextInt(This, Range) when is_integer(Range) ->
        Div = ((allbinary_java:divide('Integer':'MAX_VALUE'(), Range)) + 1),
        trunc((allbinary_java:divide((fun(Target_N66212) -> (erlang:get({Target_N66212, '$class'})):nextInt(Target_N66212) end)(erlang:get({This, rand})), Div))).

getAbsoluteNextInt(This, Range) when is_integer(Range) ->
        (fun(Target_N66307) -> (erlang:get({Target_N66307, '$class'})):abs(Target_N66307, (erlang:get({This, '$class'})):getNextInt(This, Range)) end)(erlang:get({This, mathUtil})).

getAbsoluteNextIntAllowZero(This, Range) when is_integer(Range) ->
        try
        case (Range =:= 0) of
            true ->
            throw({'$return', 0});
            false ->
            throw({'$return', (fun(Target_N66433) -> (erlang:get({Target_N66433, '$class'})):abs(Target_N66433, (erlang:get({This, '$class'})):getNextInt(This, Range)) end)(erlang:get({This, mathUtil}))})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

shuffle(This, IntArray) when (is_tuple(IntArray) orelse IntArray =:= undefined) ->
        (erlang:get({This, '$class'})):shuffleTotal(This, IntArray, (array:size(IntArray) * 7)).

shuffleTotal(This, IntArray, ShuffleTotal) when (is_tuple(IntArray) orelse IntArray =:= undefined), is_integer(ShuffleTotal) ->
        erlang:put({local, ?MODULE, 'N66656', intArray}, IntArray),
        try
        Size = array:size(erlang:get({local, ?MODULE, 'N66656', intArray})),
        erlang:put({local, ?MODULE, 'N66656', randomIndex}, 0),
        erlang:put({local, ?MODULE, 'N66656', randomIndex2}, 0),
        erlang:put({local, ?MODULE, 'N66656', value}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66656', randomIndex}, (erlang:get({This, '$class'})):getAbsoluteNextIntAllowZero(This, Size)),
            erlang:put({local, ?MODULE, 'N66656', randomIndex2}, (erlang:get({This, '$class'})):getAbsoluteNextIntAllowZero(This, Size)),
            erlang:put({local, ?MODULE, 'N66656', value}, array:get(erlang:get({local, ?MODULE, 'N66656', randomIndex}), erlang:get({local, ?MODULE, 'N66656', intArray}))),
            erlang:put({local, ?MODULE, 'N66656', intArray}, array:set(erlang:get({local, ?MODULE, 'N66656', randomIndex}), array:get(erlang:get({local, ?MODULE, 'N66656', randomIndex2}), erlang:get({local, ?MODULE, 'N66656', intArray})), erlang:get({local, ?MODULE, 'N66656', intArray}))),
            erlang:put({local, ?MODULE, 'N66656', intArray}, array:set(erlang:get({local, ?MODULE, 'N66656', randomIndex2}), erlang:get({local, ?MODULE, 'N66656', value}), erlang:get({local, ?MODULE, 'N66656', intArray})))
        end, lists:seq(0, ShuffleTotal - 1))
        after
            allbinary_java:publish_array_update(IntArray, erlang:get({local, ?MODULE, 'N66656', intArray})),
            ok end.

shuffle2(This, IntArray, IntArray2) when (is_tuple(IntArray) orelse IntArray =:= undefined), (is_tuple(IntArray2) orelse IntArray2 =:= undefined) ->
        (erlang:get({This, '$class'})):shuffle2Total(This, IntArray, IntArray2, (array:size(IntArray) * 7)).

shuffle2Total(This, IntArray, IntArray2, ShuffleTotal) when (is_tuple(IntArray) orelse IntArray =:= undefined), (is_tuple(IntArray2) orelse IntArray2 =:= undefined), is_integer(ShuffleTotal) ->
        erlang:put({local, ?MODULE, 'N67278', intArray}, IntArray),
        erlang:put({local, ?MODULE, 'N67278', intArray2}, IntArray2),
        try
        Size = array:size(erlang:get({local, ?MODULE, 'N67278', intArray})),
        erlang:put({local, ?MODULE, 'N67278', randomIndex}, 0),
        erlang:put({local, ?MODULE, 'N67278', randomIndex2}, 0),
        erlang:put({local, ?MODULE, 'N67278', value}, 0),
        erlang:put({local, ?MODULE, 'N67278', value2}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67278', randomIndex}, (erlang:get({This, '$class'})):getAbsoluteNextIntAllowZero(This, Size)),
            erlang:put({local, ?MODULE, 'N67278', randomIndex2}, (erlang:get({This, '$class'})):getAbsoluteNextIntAllowZero(This, Size)),
            erlang:put({local, ?MODULE, 'N67278', value}, array:get(erlang:get({local, ?MODULE, 'N67278', randomIndex}), erlang:get({local, ?MODULE, 'N67278', intArray}))),
            erlang:put({local, ?MODULE, 'N67278', value2}, array:get(erlang:get({local, ?MODULE, 'N67278', randomIndex}), erlang:get({local, ?MODULE, 'N67278', intArray2}))),
            erlang:put({local, ?MODULE, 'N67278', intArray}, array:set(erlang:get({local, ?MODULE, 'N67278', randomIndex}), array:get(erlang:get({local, ?MODULE, 'N67278', randomIndex2}), erlang:get({local, ?MODULE, 'N67278', intArray})), erlang:get({local, ?MODULE, 'N67278', intArray}))),
            erlang:put({local, ?MODULE, 'N67278', intArray}, array:set(erlang:get({local, ?MODULE, 'N67278', randomIndex2}), erlang:get({local, ?MODULE, 'N67278', value}), erlang:get({local, ?MODULE, 'N67278', intArray}))),
            erlang:put({local, ?MODULE, 'N67278', intArray2}, array:set(erlang:get({local, ?MODULE, 'N67278', randomIndex}), array:get(erlang:get({local, ?MODULE, 'N67278', randomIndex2}), erlang:get({local, ?MODULE, 'N67278', intArray2})), erlang:get({local, ?MODULE, 'N67278', intArray2}))),
            erlang:put({local, ?MODULE, 'N67278', intArray2}, array:set(erlang:get({local, ?MODULE, 'N67278', randomIndex2}), erlang:get({local, ?MODULE, 'N67278', value2}), erlang:get({local, ?MODULE, 'N67278', intArray2})))
        end, lists:seq(0, ShuffleTotal - 1))
        after
            allbinary_java:publish_array_update(IntArray, erlang:get({local, ?MODULE, 'N67278', intArray})),
            allbinary_java:publish_array_update(IntArray2, erlang:get({local, ?MODULE, 'N67278', intArray2})),
            ok end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        RandomFactory = 'MyRandomFactory':getInstance(),
        StringBuilder = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        Size2 = 100,
        lists:foreach(fun(Index) ->
            (fun(Target_N68122) -> (erlang:get({Target_N68122, '$class'})):append(Target_N68122, erlang:get({CommonSeps, 'COMMA'})) end)((erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, trunc((erlang:get({RandomFactory, '$class'})):getAbsoluteNextInt(RandomFactory, 3))))
        end, lists:seq(0, Size2 - 1)),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({StringBuilder, '$class'})):toString(StringBuilder))]),
        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
        erlang:put({local, ?MODULE, 'N67923', intArray}, array:new(52, {default, 0})),
        erlang:put({local, ?MODULE, 'N67923', intArray2}, array:new(52, {default, 0})),
        Size = array:size(erlang:get({local, ?MODULE, 'N67923', intArray})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67923', intArray}, array:set(Index, Index, erlang:get({local, ?MODULE, 'N67923', intArray}))),
            erlang:put({local, ?MODULE, 'N67923', intArray2}, array:set(Index, Index, erlang:get({local, ?MODULE, 'N67923', intArray2})))
        end, lists:seq(0, Size - 1)),
        (erlang:get({RandomFactory, '$class'})):shuffle2(RandomFactory, erlang:get({local, ?MODULE, 'N67923', intArray}), erlang:get({local, ?MODULE, 'N67923', intArray2})),
        lists:foreach(fun(Index) ->
            (fun(Target_N68700) -> (erlang:get({Target_N68700, '$class'})):append(Target_N68700, erlang:get({CommonSeps, 'COMMA'})) end)((erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, array:get(Index, erlang:get({local, ?MODULE, 'N67923', intArray}))))
        end, lists:seq(0, Size - 1)),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({StringBuilder, '$class'})):toString(StringBuilder))]),
        (erlang:get({StringBuilder, '$class'})):delete(StringBuilder, 0, (erlang:get({StringBuilder, '$class'})):length(StringBuilder)),
        lists:foreach(fun(Index) ->
            (fun(Target_N68934) -> (erlang:get({Target_N68934, '$class'})):append(Target_N68934, erlang:get({CommonSeps, 'COMMA'})) end)((erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, array:get(Index, erlang:get({local, ?MODULE, 'N67923', intArray2}))))
        end, lists:seq(0, Size - 1)),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({StringBuilder, '$class'})):toString(StringBuilder))]),
        erlang:put({local, ?MODULE, 'N67923', found}, false),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67923', found}, false),
            lists:foreach(fun(Index2) ->
                case (array:get(Index2, erlang:get({local, ?MODULE, 'N67923', intArray})) =:= Index) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67923', found}, true);
                    false -> ok
                end
            end, lists:seq(0, Size - 1)),
            case (not erlang:get({local, ?MODULE, 'N67923', found})) of
                true ->
                erlang:error({'RuntimeException'});
                false -> ok
            end
        end, lists:seq(0, Size - 1)).

