% Generated Code Do Not Modify
% package org.allbinary.util
% import jsinterop.annotations.JsType
% import org.allbinary.logic.math.MathUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.string.CommonSeps
% import jsinterop.annotations.JsMethod

-module('ArrayUtil').
-allbinary_package('org.allbinary.util').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'ArrayUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, mathUtil}, 'MathUtil':getInstance()),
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
        erlang:get(allbinary_java:static_key('ArrayUtil', instance)).

copyOf(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        (erlang:get({This, '$class'})):copyOfType(This, Original, NewLength, erlang:get({Original, '$class'})).

copyOfType(This, Original, NewLength, NewType) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N66042', copy}, array:new(NewLength, {default, undefined})),
        erlang:put({local, ?MODULE, 'N66042', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N66042', copy}), 0, (fun(Target_N66160) -> (erlang:get({Target_N66160, '$class'})):min(Target_N66160, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N66042', copy}).

copyOfbyte(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N66335', copy}, array:new(NewLength, {default, 0})),
        erlang:put({local, ?MODULE, 'N66335', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N66335', copy}), 0, (fun(Target_N66445) -> (erlang:get({Target_N66445, '$class'})):min(Target_N66445, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N66335', copy}).

copyOfshort(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N66588', copy}, array:new(NewLength, {default, 0})),
        erlang:put({local, ?MODULE, 'N66588', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N66588', copy}), 0, (fun(Target_N66698) -> (erlang:get({Target_N66698, '$class'})):min(Target_N66698, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N66588', copy}).

copyOfint(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N66827', copy}, array:new(NewLength, {default, 0})),
        erlang:put({local, ?MODULE, 'N66827', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N66827', copy}), 0, (fun(Target_N66937) -> (erlang:get({Target_N66937, '$class'})):min(Target_N66937, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N66827', copy}).

copyOflong(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N67080', copy}, array:new(NewLength, {default, 0})),
        erlang:put({local, ?MODULE, 'N67080', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N67080', copy}), 0, (fun(Target_N67190) -> (erlang:get({Target_N67190, '$class'})):min(Target_N67190, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N67080', copy}).

copyOfchar(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N67333', copy}, array:new(NewLength, {default, 0})),
        erlang:put({local, ?MODULE, 'N67333', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N67333', copy}), 0, (fun(Target_N67443) -> (erlang:get({Target_N67443, '$class'})):min(Target_N67443, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N67333', copy}).

copyOffloat(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N67586', copy}, array:new(NewLength, {default, 0.0})),
        erlang:put({local, ?MODULE, 'N67586', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N67586', copy}), 0, (fun(Target_N67696) -> (erlang:get({Target_N67696, '$class'})):min(Target_N67696, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N67586', copy}).

copyOfdouble(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N67839', copy}, array:new(NewLength, {default, 0.0})),
        erlang:put({local, ?MODULE, 'N67839', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N67839', copy}), 0, (fun(Target_N67949) -> (erlang:get({Target_N67949, '$class'})):min(Target_N67949, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N67839', copy}).

copyOfboolean(This, Original, NewLength) when (is_tuple(Original) orelse Original =:= undefined), is_integer(NewLength) ->
        erlang:put({local, ?MODULE, 'N68092', copy}, array:new(NewLength, {default, false})),
        erlang:put({local, ?MODULE, 'N68092', copy}, allbinary_java:array_copy(Original, 0, erlang:get({local, ?MODULE, 'N68092', copy}), 0, (fun(Target_N68202) -> (erlang:get({Target_N68202, '$class'})):min(Target_N68202, array:size(Original), NewLength) end)(erlang:get({This, mathUtil})))),
        erlang:get({local, ?MODULE, 'N68092', copy}).

reverse(This, IntArray) when (is_tuple(IntArray) orelse IntArray =:= undefined) ->
        erlang:put({local, ?MODULE, 'N68345', intArray}, IntArray),
        try
        Length = (array:size(erlang:get({local, ?MODULE, 'N68345', intArray})) - 1),
        erlang:put({local, ?MODULE, 'N68345', temp}, 0),
        Size = (Length div 2),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68345', temp}, array:get(Index, erlang:get({local, ?MODULE, 'N68345', intArray}))),
            erlang:put({local, ?MODULE, 'N68345', intArray}, array:set(Index, array:get((Length - Index), erlang:get({local, ?MODULE, 'N68345', intArray})), erlang:get({local, ?MODULE, 'N68345', intArray}))),
            erlang:put({local, ?MODULE, 'N68345', intArray}, array:set((Length - Index), erlang:get({local, ?MODULE, 'N68345', temp}), erlang:get({local, ?MODULE, 'N68345', intArray})))
        end, lists:seq(0, Size))
        after
            allbinary_java:publish_array_update(IntArray, erlang:get({local, ?MODULE, 'N68345', intArray})),
            ok end.

flip(This, IntArray, Width, Height) when (is_tuple(IntArray) orelse IntArray =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N68757', intArray}, IntArray),
        try
        Length = (Height - 1),
        erlang:put({local, ?MODULE, 'N68757', temp}, 0),
        erlang:put({local, ?MODULE, 'N68757', index}, 0),
        erlang:put({local, ?MODULE, 'N68757', rowIndex}, 0),
        lists:foreach(fun(Y) ->
            lists:foreach(fun(X) ->
                erlang:put({local, ?MODULE, 'N68757', rowIndex}, ((((Length - Y)) * Width))),
                erlang:put({local, ?MODULE, 'N68757', index}, (X + ((Y * Width)))),
                erlang:put({local, ?MODULE, 'N68757', temp}, array:get(erlang:get({local, ?MODULE, 'N68757', index}), erlang:get({local, ?MODULE, 'N68757', intArray}))),
                erlang:put({local, ?MODULE, 'N68757', intArray}, array:set(erlang:get({local, ?MODULE, 'N68757', index}), array:get((erlang:get({local, ?MODULE, 'N68757', rowIndex}) + X), erlang:get({local, ?MODULE, 'N68757', intArray})), erlang:get({local, ?MODULE, 'N68757', intArray}))),
                erlang:put({local, ?MODULE, 'N68757', intArray}, array:set((erlang:get({local, ?MODULE, 'N68757', rowIndex}) + X), erlang:get({local, ?MODULE, 'N68757', temp}), erlang:get({local, ?MODULE, 'N68757', intArray})))
            end, lists:seq(0, Width - 1))
        end, lists:seq(0, (Length div 2)))
        after
            allbinary_java:publish_array_update(IntArray, erlang:get({local, ?MODULE, 'N68757', intArray})),
            ok end.

toStringFromTwoDimensionaArray(This, TwoDimensionalIntArray) when (is_tuple(TwoDimensionalIntArray) orelse TwoDimensionalIntArray =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        EndIndex = array:size(TwoDimensionalIntArray),
        EndIndex2 = array:size(array:get(0, TwoDimensionalIntArray)),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'BRACE_OPEN'})),
            lists:foreach(fun(Index2) ->
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, trunc(array:get(Index2, array:get(Index, TwoDimensionalIntArray)))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'}))
            end, lists:seq(0, EndIndex2 - 1)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'BRACE_CLOSE'})),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'NEW_LINE'}))
        end, lists:seq(0, EndIndex - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toStringFromObjectArray(This, ObjectArray) when (is_tuple(ObjectArray) orelse ObjectArray =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N70178) -> (erlang:get({Target_N70178, '$class'})):toString(Target_N70178, array:get(Index, ObjectArray)) end)('StringUtil':getInstance())),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'}))
        end, lists:seq(0, array:size(ObjectArray) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

toStringFromByteArray(This, ByteArray) when (is_tuple(ByteArray) orelse ByteArray =:= undefined) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        lists:foreach(fun(Index) ->
            (erlang:get({StringBuffer, '$class'})):appendbyte(StringBuffer, array:get(Index, ByteArray)),
            (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA_SEP'}))
        end, lists:seq(0, array:size(ByteArray) - 1)),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

