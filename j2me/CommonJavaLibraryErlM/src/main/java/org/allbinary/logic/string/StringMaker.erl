% Generated Code Do Not Modify
% package org.allbinary.logic.string
% import jsinterop.annotations.JsType
% import jsinterop.annotations.JsMethod
% import jsinterop.annotations.JsConstructor

-module('StringMaker').
-allbinary_package('org.allbinary.logic.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, charArray, undefined),
    allbinary_java:init_field(This, currentLength, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, charArray}, array:new(20, {default, 0})).

append(This, String) when (is_list(String) orelse String =:= undefined) ->
        try
        case (String =:= undefined) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):append(This, "null")});
            false -> ok
        end,
        StringLength = string:length(String),
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentLength}) + StringLength)),
        erlang:put({This, charArray}, allbinary_java:get_chars(String, 0, StringLength, erlang:get({This, charArray}), erlang:get({This, currentLength}))),
        erlang:put({This, currentLength}, (erlang:get({This, currentLength}) + StringLength)),
        This
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

appendchar(This, C) when is_integer(C) ->
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentLength}) + 1)),
        erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), C, erlang:get({This, charArray}))),
        This.

appendCharArray(This, CharArray, Start, End) when (is_tuple(CharArray) orelse CharArray =:= undefined), is_integer(Start), is_integer(End) ->
        (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentLength}) + ((End - Start)))),
        lists:foreach(fun(Index) ->
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), array:get(Index, CharArray), erlang:get({This, charArray})))
        end, lists:seq(Start, End - 1)),
        This.

appendbyte(This, B) when is_integer(B) ->
        (erlang:get({This, '$class'})):append(This, allbinary_java:to_string(B)),
        This.

appendshort(This, B) when is_integer(B) ->
        (erlang:get({This, '$class'})):append(This, allbinary_java:to_string(B)),
        This.

appendint(This, I) when is_integer(I) ->
        (erlang:get({This, '$class'})):append(This, allbinary_java:to_string(I)),
        This.

appendlong(This, L) when is_integer(L) ->
        (erlang:get({This, '$class'})):append(This, allbinary_java:to_string(L)),
        This.

appendfloat(This, F) when is_number(F) ->
        (erlang:get({This, '$class'})):append(This, allbinary_java:to_string(F)),
        This.

appendboolean(This, Bool) when is_boolean(Bool) ->
        case Bool of
            true ->
            (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentLength}) + 4)),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $t, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $r, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $u, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $e, erlang:get({This, charArray})));
            false ->
            (erlang:get({This, '$class'})):ensureCapacity(This, (erlang:get({This, currentLength}) + 5)),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $f, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $a, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $l, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $s, erlang:get({This, charArray}))),
            erlang:put({This, charArray}, array:set(allbinary_java:first(erlang:get({This, currentLength}), erlang:put({This, currentLength}, erlang:get({This, currentLength}) + 1)), $e, erlang:get({This, charArray})))
        end,
        This.

ensureCapacity(This, MinSize) when is_integer(MinSize) ->
        OldCapacity = array:size(erlang:get({This, charArray})),
        case (MinSize > OldCapacity) of
            true ->
            erlang:put({local, ?MODULE, 'N67709', newCapacity}, (OldCapacity * 3)),
            case (erlang:get({local, ?MODULE, 'N67709', newCapacity}) < MinSize) of
                true ->
                erlang:put({local, ?MODULE, 'N67709', newCapacity}, MinSize);
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67709', copy}, array:new(erlang:get({local, ?MODULE, 'N67709', newCapacity}), {default, 0})),
            Min = (erlang:get({This, '$class'})):min(This, array:size(erlang:get({This, charArray})), erlang:get({local, ?MODULE, 'N67709', newCapacity})),
            erlang:put({local, ?MODULE, 'N67709', copy}, allbinary_java:array_copy(erlang:get({This, charArray}), 0, erlang:get({local, ?MODULE, 'N67709', copy}), 0, Min)),
            erlang:put({This, charArray}, erlang:get({local, ?MODULE, 'N67709', copy}));
            false -> ok
        end.

min(This, Value, Value2) when is_integer(Value), is_integer(Value2) ->
        case ((Value =< Value2)) of true -> Value; false -> Value2 end.

delete(This, Start, End) when is_integer(Start), is_integer(End) ->
        erlang:put({This, currentLength}, (erlang:get({This, currentLength}) - ((End - Start)))),
        This.

length(This) ->
        erlang:get({This, currentLength}).

toString(This) ->
        allbinary_java:to_string(erlang:get({This, charArray}), 0, erlang:get({This, currentLength})).

