% Generated Code Do Not Modify
% package org.allbinary.animation
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil

-module('PathParser').
-allbinary_package('org.allbinary.animation').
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
    init_fields(This).


tokenize(D) when (is_list(D) orelse D =:= undefined) ->
        Tokens = 'BasicArrayListD':new(),
        Sb = 'StringBuffer':new(),
        lists:foreach(fun(I) ->
            C = lists:nth((I) + 1, D),
            case (((((C =:= $\s) orelse (C =:= $,)) orelse (C =:= $\t)) orelse (C =:= $\n)) orelse (C =:= $\r)) of
                true ->
                case ((erlang:get({Sb, '$class'})):length(Sb) > 0) of
                    true ->
                    (erlang:get({Tokens, '$class'})):add(Tokens, (erlang:get({Sb, '$class'})):toString(Sb)),
                    (erlang:get({Sb, '$class'})):setLength(Sb, 0);
                    false -> ok
                end;
                false ->
                case ((((((((((C =:= $M) orelse (C =:= $m)) orelse (C =:= $L)) orelse (C =:= $l)) orelse (C =:= $V)) orelse (C =:= $v)) orelse (C =:= $C)) orelse (C =:= $c)) orelse (C =:= $Z)) orelse (C =:= $z)) of
                true ->
                case ((erlang:get({Sb, '$class'})):length(Sb) > 0) of
                    true ->
                    (erlang:get({Tokens, '$class'})):add(Tokens, (erlang:get({Sb, '$class'})):toString(Sb)),
                    (erlang:get({Sb, '$class'})):setLength(Sb, 0);
                    false -> ok
                end,
                (erlang:get({Tokens, '$class'})):add(Tokens, allbinary_java:to_string(C));
                false ->
                (erlang:get({Sb, '$class'})):append(Sb, C)
            end
            end
        end, lists:seq(0, string:length(D) - 1)),
        case ((erlang:get({Sb, '$class'})):length(Sb) > 0) of
            true ->
            (erlang:get({Tokens, '$class'})):add(Tokens, (erlang:get({Sb, '$class'})):toString(Sb));
            false -> ok
        end,
        Res = array:new((erlang:get({Tokens, '$class'})):size(Tokens), {default, undefined}),
        (erlang:get({Tokens, '$class'})):toArrayType(Tokens, Res),
        Res.

parsePath(D, OutX, OutY, MaxPoints) when (is_list(D) orelse D =:= undefined), (is_tuple(OutX) orelse OutX =:= undefined), (is_tuple(OutY) orelse OutY =:= undefined), is_integer(MaxPoints) ->
        erlang:put({local, ?MODULE, 'N66755', outX}, OutX),
        erlang:put({local, ?MODULE, 'N66755', outY}, OutY),
        try
        Tokens = tokenize(D),
        Count = array:from_list([0]),
        FixedPoint = 'FixedPoint':getInstance(),
        erlang:put({local, ?MODULE, 'N66755', curX}, 0),
        erlang:put({local, ?MODULE, 'N66755', curY}, 0),
        erlang:put({local, ?MODULE, 'N66755', startX}, 0),
        erlang:put({local, ?MODULE, 'N66755', startY}, 0),
        erlang:put({local, ?MODULE, 'N66755', idx}, 0),
        (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66755', idx}) < array:size(Tokens)) of true ->
            Tok = array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens),
            Cmd = lists:nth((0) + 1, Tok),
            case ((Cmd =:= $M) orelse (Cmd =:= $m)) of
                true ->
                erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                case (Cmd =:= $m) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({local, ?MODULE, 'N66755', x}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                    erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({local, ?MODULE, 'N66755', y}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66755', curX}, erlang:get({local, ?MODULE, 'N66755', x})),
                erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y})),
                erlang:put({local, ?MODULE, 'N66755', startX}, erlang:get({local, ?MODULE, 'N66755', x})),
                erlang:put({local, ?MODULE, 'N66755', startY}, erlang:get({local, ?MODULE, 'N66755', y})),
                erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                array:set(0, array:get(0, Count) + 1, Count);
                false ->
                case ((Cmd =:= $L) orelse (Cmd =:= $l)) of
                true ->
                erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                case (Cmd =:= $l) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({local, ?MODULE, 'N66755', x}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                    erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({local, ?MODULE, 'N66755', y}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66755', curX}, erlang:get({local, ?MODULE, 'N66755', x})),
                erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y})),
                erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                array:set(0, array:get(0, Count) + 1, Count);
                false ->
                case ((Cmd =:= $V) orelse (Cmd =:= $v)) of
                true ->
                erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                case (Cmd =:= $v) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({local, ?MODULE, 'N66755', y}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y})),
                erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                array:set(0, array:get(0, Count) + 1, Count);
                false ->
                case ((Cmd =:= $C) orelse (Cmd =:= $c)) of
                true ->
                erlang:put({local, ?MODULE, 'N66755', x1}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', y1}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', x2}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', y2}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', x3}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                erlang:put({local, ?MODULE, 'N66755', y3}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                case (Cmd =:= $c) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', x1}, (erlang:get({local, ?MODULE, 'N66755', x1}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                    erlang:put({local, ?MODULE, 'N66755', y1}, (erlang:get({local, ?MODULE, 'N66755', y1}) + erlang:get({local, ?MODULE, 'N66755', curY}))),
                    erlang:put({local, ?MODULE, 'N66755', x2}, (erlang:get({local, ?MODULE, 'N66755', x2}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                    erlang:put({local, ?MODULE, 'N66755', y2}, (erlang:get({local, ?MODULE, 'N66755', y2}) + erlang:get({local, ?MODULE, 'N66755', curY}))),
                    erlang:put({local, ?MODULE, 'N66755', x3}, (erlang:get({local, ?MODULE, 'N66755', x3}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                    erlang:put({local, ?MODULE, 'N66755', y3}, (erlang:get({local, ?MODULE, 'N66755', y3}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                    false -> ok
                end,
                (fun(Target_N68221) -> (erlang:get({Target_N68221, '$class'})):flattenCubicBezier(Target_N68221, erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', x1}), erlang:get({local, ?MODULE, 'N66755', y1}), erlang:get({local, ?MODULE, 'N66755', x2}), erlang:get({local, ?MODULE, 'N66755', y2}), erlang:get({local, ?MODULE, 'N66755', x3}), erlang:get({local, ?MODULE, 'N66755', y3}), erlang:get({local, ?MODULE, 'N66755', outX}), erlang:get({local, ?MODULE, 'N66755', outY}), Count, MaxPoints) end)('PGUtil':getInstance()),
                erlang:put({local, ?MODULE, 'N66755', curX}, erlang:get({local, ?MODULE, 'N66755', x3})),
                erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y3}));
                false ->
                case ((Cmd =:= $Z) orelse (Cmd =:= $z)) of
                true ->
                erlang:put({local, ?MODULE, 'N66755', curX}, erlang:get({local, ?MODULE, 'N66755', startX})),
                erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', startY})),
                erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                array:set(0, array:get(0, Count) + 1, Count);
                false -> ok
            end
            end
            end
            end
            end,
            (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66755', idx}) < array:size(Tokens)) andalso (not isCommand(array:get(erlang:get({local, ?MODULE, 'N66755', idx}), Tokens)))) of true ->
                case ((((Cmd =:= $M) orelse (Cmd =:= $m)) orelse (Cmd =:= $L)) orelse (Cmd =:= $l)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                    erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                    case ((Cmd =:= $m) orelse (Cmd =:= $l)) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66755', x}, (erlang:get({local, ?MODULE, 'N66755', x}) + erlang:get({local, ?MODULE, 'N66755', curX}))),
                        erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({local, ?MODULE, 'N66755', y}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N66755', curX}, erlang:get({local, ?MODULE, 'N66755', x})),
                    erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y})),
                    erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                    erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                    array:set(0, array:get(0, Count) + 1, Count);
                    false ->
                    case ((Cmd =:= $V) orelse (Cmd =:= $v)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({FixedPoint, '$class'})):toFixed(FixedPoint, list_to_float(array:get(allbinary_java:first(erlang:get({local, ?MODULE, 'N66755', idx}), erlang:put({local, ?MODULE, 'N66755', idx}, erlang:get({local, ?MODULE, 'N66755', idx}) + 1)), Tokens)))),
                    case (Cmd =:= $v) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66755', y}, (erlang:get({local, ?MODULE, 'N66755', y}) + erlang:get({local, ?MODULE, 'N66755', curY})));
                        false -> ok
                    end,
                    erlang:put({local, ?MODULE, 'N66755', curY}, erlang:get({local, ?MODULE, 'N66755', y})),
                    erlang:put({local, ?MODULE, 'N66755', outX}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curX}), erlang:get({local, ?MODULE, 'N66755', outX}))),
                    erlang:put({local, ?MODULE, 'N66755', outY}, array:set(array:get(0, Count), erlang:get({local, ?MODULE, 'N66755', curY}), erlang:get({local, ?MODULE, 'N66755', outY}))),
                    array:set(0, array:get(0, Count) + 1, Count);
                    false -> ok
                end
                end,
                Loop();
            false -> ok end end)(),
            Loop();
        false -> ok end end)(),
        array:get(0, Count)
        after
            allbinary_java:publish_array_update(OutX, erlang:get({local, ?MODULE, 'N66755', outX})),
            allbinary_java:publish_array_update(OutY, erlang:get({local, ?MODULE, 'N66755', outY})),
            ok end.

isCommand(Tok) when (is_list(Tok) orelse Tok =:= undefined) ->
        C = lists:nth((0) + 1, Tok),
        (allbinary_java:index_of("MmLlVvCcZz", C) >= 0).

