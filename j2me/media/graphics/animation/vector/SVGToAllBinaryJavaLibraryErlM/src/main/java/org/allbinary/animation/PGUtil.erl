% Generated Code Do Not Modify
% package org.allbinary.animation

-module('PGUtil').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PGUtil':new()),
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
        erlang:get(allbinary_java:static_key('PGUtil', instance)).

flattenCubicBezier(This, X0, Y0, X1, Y1, X2, Y2, X3, Y3, OutX, OutY, Count, MaxPoints) when is_integer(X0), is_integer(Y0), is_integer(X1), is_integer(Y1), is_integer(X2), is_integer(Y2), is_integer(X3), is_integer(Y3), (is_tuple(OutX) orelse OutX =:= undefined), (is_tuple(OutY) orelse OutY =:= undefined), (is_tuple(Count) orelse Count =:= undefined), is_integer(MaxPoints) ->
        erlang:put({local, ?MODULE, 'N65679', outX}, OutX),
        erlang:put({local, ?MODULE, 'N65679', outY}, OutY),
        try
        FixedPoint = 'FixedPoint':getInstance(),
        Steps = 10,
        lists:foreach(fun(I) ->
            T = (erlang:get({FixedPoint, '$class'})):'div'(FixedPoint, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, float(I)), (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, Steps)),
            Mt = (erlang:get({FixedPoint, 'ONE'}) - T),
            Mt3 = (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt, Mt), Mt),
            Mt2t3 = (3 * (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt, Mt), T)),
            Mtt23 = (3 * (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt, T), T)),
            T3 = (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, T, T), T),
            X = ((((erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt3, X0) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt2t3, X1)) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mtt23, X2)) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, T3, X3)),
            Y = ((((erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt3, Y0) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mt2t3, Y1)) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, Mtt23, Y2)) + (erlang:get({FixedPoint, '$class'})):mul(FixedPoint, T3, Y3)),
            case (array:get(0, Count) < MaxPoints) of
                true ->
                erlang:put({local, ?MODULE, 'N65679', outX}, array:set(array:get(0, Count), X, erlang:get({local, ?MODULE, 'N65679', outX}))),
                erlang:put({local, ?MODULE, 'N65679', outY}, array:set(array:get(0, Count), Y, erlang:get({local, ?MODULE, 'N65679', outY}))),
                array:set(0, array:get(0, Count) + 1, Count);
                false -> ok
            end
        end, lists:seq(1, Steps))
        after
            allbinary_java:publish_array_update(OutX, erlang:get({local, ?MODULE, 'N65679', outX})),
            allbinary_java:publish_array_update(OutY, erlang:get({local, ?MODULE, 'N65679', outY})),
            ok end.

