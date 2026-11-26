% Generated Code Do Not Modify
% package org.allbinary.logic.math
% import jsinterop.annotations.JsType

-module('MathUtil').
-allbinary_package('org.allbinary.logic.math').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'MathUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'ACCURACY'}, 100),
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
        erlang:get(allbinary_java:static_key('MathUtil', instance)).

getTotalDigits(This, Digits) when is_integer(Digits) ->
        erlang:put({local, ?MODULE, 'N65707', digits}, Digits),
        erlang:put({local, ?MODULE, 'N65707', total}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N65707', digits}) > 0) of true ->
            erlang:put({local, ?MODULE, 'N65707', digits}, (erlang:get({local, ?MODULE, 'N65707', digits}) div 10)),
            erlang:put({local, ?MODULE, 'N65707', total}, erlang:get({local, ?MODULE, 'N65707', total}) + 1),
            Loop();
        false -> ok end end)(),
        erlang:get({local, ?MODULE, 'N65707', total}).

sqrt(This, Value) when is_integer(Value) ->
        try
        case (Value =< 1) of
            true ->
            throw({'$return', Value});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N65867', accumulated}, (Value bsr 1)),
        erlang:put({local, ?MODULE, 'N65867', result}, (((erlang:get({local, ?MODULE, 'N65867', accumulated}) + ((Value div erlang:get({local, ?MODULE, 'N65867', accumulated}))))) bsr 1)),
        (fun Loop() ->
            erlang:put({local, ?MODULE, 'N65867', accumulated}, erlang:get({local, ?MODULE, 'N65867', result})),
            erlang:put({local, ?MODULE, 'N65867', result}, (((erlang:get({local, ?MODULE, 'N65867', accumulated}) + ((Value div erlang:get({local, ?MODULE, 'N65867', accumulated}))))) bsr 1)),
            case (erlang:get({local, ?MODULE, 'N65867', accumulated}) > erlang:get({local, ?MODULE, 'N65867', result})) of true -> Loop(); false -> ok end
        end)(),
        erlang:get({local, ?MODULE, 'N65867', accumulated})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

sqrtd(This, X) when is_integer(X) ->
        try
        case (X =:= 0) of
            true ->
            throw({'$return', 0.0});
            false -> ok
        end,
        case (X < 0) of
            true ->
            throw({'$return', (-1.0)});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66245', result}, float(X)),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66245', result}, (((erlang:get({local, ?MODULE, 'N66245', result}) + ((float(X) / erlang:get({local, ?MODULE, 'N66245', result}))))) / 2.0))
        end, lists:seq(0, erlang:get({This, 'ACCURACY'}) - 1)),
        erlang:get({local, ?MODULE, 'N66245', result})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

abs(This, Value) when is_integer(Value) ->
        case ((Value < 0)) of true -> (-Value); false -> Value end.

abslong(This, Value) when is_integer(Value) ->
        case ((Value < 0)) of true -> (-Value); false -> Value end.

min(This, Value, Value2) when is_integer(Value), is_integer(Value2) ->
        case ((Value =< Value2)) of true -> Value; false -> Value2 end.

max(This, Value, Value2) when is_integer(Value), is_integer(Value2) ->
        case ((Value >= Value2)) of true -> Value; false -> Value2 end.

