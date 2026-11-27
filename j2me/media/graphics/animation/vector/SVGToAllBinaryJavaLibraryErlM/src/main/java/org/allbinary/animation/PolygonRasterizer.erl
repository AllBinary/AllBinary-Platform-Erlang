% Generated Code Do Not Modify
% package org.allbinary.animation

-module('PolygonRasterizer').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'PolygonRasterizer':new()),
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
        erlang:get(allbinary_java:static_key('PolygonRasterizer', instance)).

getPixelBuffer(This, SvgPath, PathX, PathY, PixelBuffer, Width, Height) when (is_list(SvgPath) orelse SvgPath =:= undefined), (is_tuple(PathX) orelse PathX =:= undefined), (is_tuple(PathY) orelse PathY =:= undefined), (is_tuple(PixelBuffer) orelse PixelBuffer =:= undefined), is_integer(Width), is_integer(Height) ->
        erlang:put({local, ?MODULE, 'N65679', pixelBuffer}, PixelBuffer),
        try
        PointCount = 'PathParser':parsePath(SvgPath, PathX, PathY, array:size(PathX)),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N65679', pixelBuffer}, array:set(I, 16#FFFFFFFF, erlang:get({local, ?MODULE, 'N65679', pixelBuffer})))
        end, lists:seq(0, array:size(erlang:get({local, ?MODULE, 'N65679', pixelBuffer})) - 1)),
        (fun(Target_N65894) -> (erlang:get({Target_N65894, '$class'})):fillPolygon(Target_N65894, PathX, PathY, PointCount, erlang:get({local, ?MODULE, 'N65679', pixelBuffer}), Width, Height, 16#FFFF00FF) end)('PolygonRasterizer':getInstance()),
        erlang:get({local, ?MODULE, 'N65679', pixelBuffer})
        after
            allbinary_java:publish_array_update(PixelBuffer, erlang:get({local, ?MODULE, 'N65679', pixelBuffer})),
            ok end.

fillPolygon(This, PolyX, PolyY, NumPoints, Buffer, Width, Height, ColorRGB) when (is_tuple(PolyX) orelse PolyX =:= undefined), (is_tuple(PolyY) orelse PolyY =:= undefined), is_integer(NumPoints), (is_tuple(Buffer) orelse Buffer =:= undefined), is_integer(Width), is_integer(Height), is_integer(ColorRGB) ->
        erlang:put({local, ?MODULE, 'N66151', buffer}, Buffer),
        try
        case (NumPoints < 3) of
            true ->
            throw({'$return', ok});
            false -> ok
        end,
        FixedPoint = 'FixedPoint':getInstance(),
        erlang:put({local, ?MODULE, 'N66151', x}, array:new(NumPoints, {default, 0})),
        erlang:put({local, ?MODULE, 'N66151', y}, array:new(NumPoints, {default, 0})),
        erlang:put({local, ?MODULE, 'N66151', minY}, Height),
        erlang:put({local, ?MODULE, 'N66151', maxY}, 0),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N66151', x}, array:set(I, (erlang:get({FixedPoint, '$class'})):toInt(FixedPoint, array:get(I, PolyX)), erlang:get({local, ?MODULE, 'N66151', x}))),
            erlang:put({local, ?MODULE, 'N66151', y}, array:set(I, (erlang:get({FixedPoint, '$class'})):toInt(FixedPoint, array:get(I, PolyY)), erlang:get({local, ?MODULE, 'N66151', y}))),
            case (array:get(I, erlang:get({local, ?MODULE, 'N66151', y})) < erlang:get({local, ?MODULE, 'N66151', minY})) of
                true ->
                erlang:put({local, ?MODULE, 'N66151', minY}, array:get(I, erlang:get({local, ?MODULE, 'N66151', y})));
                false -> ok
            end,
            case (array:get(I, erlang:get({local, ?MODULE, 'N66151', y})) > erlang:get({local, ?MODULE, 'N66151', maxY})) of
                true ->
                erlang:put({local, ?MODULE, 'N66151', maxY}, array:get(I, erlang:get({local, ?MODULE, 'N66151', y})));
                false -> ok
            end
        end, lists:seq(0, NumPoints - 1)),
        case (erlang:get({local, ?MODULE, 'N66151', minY}) < 0) of
            true ->
            erlang:put({local, ?MODULE, 'N66151', minY}, 0);
            false -> ok
        end,
        case (erlang:get({local, ?MODULE, 'N66151', maxY}) >= Height) of
            true ->
            erlang:put({local, ?MODULE, 'N66151', maxY}, (Height - 1));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N66151', scanlineX}, array:new(NumPoints, {default, 0})),
        lists:foreach(fun(ScanY) ->
            erlang:put({local, ?MODULE, 'N66151', intersectCount}, 0),
            lists:foreach(fun(I) ->
                Next = (((I + 1)) rem NumPoints),
                X1 = array:get(I, erlang:get({local, ?MODULE, 'N66151', x})),
                Y1 = array:get(I, erlang:get({local, ?MODULE, 'N66151', y})),
                X2 = array:get(Next, erlang:get({local, ?MODULE, 'N66151', x})),
                Y2 = array:get(Next, erlang:get({local, ?MODULE, 'N66151', y})),
                case ((((Y1 < ScanY) andalso (Y2 >= ScanY))) orelse (((Y2 < ScanY) andalso (Y1 >= ScanY)))) of
                    true ->
                    case (Y2 =/= Y1) of
                        true ->
                        InterX = (X1 + ((((ScanY - Y1)) * ((X2 - X1))) div ((Y2 - Y1)))),
                        erlang:put({local, ?MODULE, 'N66151', scanlineX}, array:set(allbinary_java:first(erlang:get({local, ?MODULE, 'N66151', intersectCount}), erlang:put({local, ?MODULE, 'N66151', intersectCount}, erlang:get({local, ?MODULE, 'N66151', intersectCount}) + 1)), InterX, erlang:get({local, ?MODULE, 'N66151', scanlineX})));
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, NumPoints - 1)),
            lists:foreach(fun(I) ->
                lists:foreach(fun(J) ->
                    case (array:get(I, erlang:get({local, ?MODULE, 'N66151', scanlineX})) > array:get(J, erlang:get({local, ?MODULE, 'N66151', scanlineX}))) of
                        true ->
                        Temp = array:get(I, erlang:get({local, ?MODULE, 'N66151', scanlineX})),
                        erlang:put({local, ?MODULE, 'N66151', scanlineX}, array:set(I, array:get(J, erlang:get({local, ?MODULE, 'N66151', scanlineX})), erlang:get({local, ?MODULE, 'N66151', scanlineX}))),
                        erlang:put({local, ?MODULE, 'N66151', scanlineX}, array:set(J, Temp, erlang:get({local, ?MODULE, 'N66151', scanlineX})));
                        false -> ok
                    end
                end, lists:seq((I + 1), erlang:get({local, ?MODULE, 'N66151', intersectCount}) - 1))
            end, lists:seq(0, (erlang:get({local, ?MODULE, 'N66151', intersectCount}) - 1) - 1)),
            try lists:foreach(fun(I) ->
                case ((I + 1) >= erlang:get({local, ?MODULE, 'N66151', intersectCount})) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N66151', startX}, array:get(I, erlang:get({local, ?MODULE, 'N66151', scanlineX}))),
                erlang:put({local, ?MODULE, 'N66151', endX}, array:get((I + 1), erlang:get({local, ?MODULE, 'N66151', scanlineX}))),
                case (erlang:get({local, ?MODULE, 'N66151', startX}) < 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66151', startX}, 0);
                    false -> ok
                end,
                case (erlang:get({local, ?MODULE, 'N66151', endX}) >= Width) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66151', endX}, (Width - 1));
                    false -> ok
                end,
                RowOffset = (ScanY * Width),
                lists:foreach(fun(PixelX) ->
                    erlang:put({local, ?MODULE, 'N66151', buffer}, array:set((RowOffset + PixelX), ColorRGB, erlang:get({local, ?MODULE, 'N66151', buffer})))
                end, lists:seq(erlang:get({local, ?MODULE, 'N66151', startX}), erlang:get({local, ?MODULE, 'N66151', endX})))
            end, lists:seq(0, erlang:get({local, ?MODULE, 'N66151', intersectCount}) - 1, 2)) catch throw:'$break' -> ok end
        end, lists:seq(erlang:get({local, ?MODULE, 'N66151', minY}), erlang:get({local, ?MODULE, 'N66151', maxY})))
        catch throw:{'$return', ReturnValue} -> ReturnValue
        after
            allbinary_java:publish_array_update(Buffer, erlang:get({local, ?MODULE, 'N66151', buffer})),
            ok end.

main(This, Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        Width = 100,
        Height = 100,
        PathX = array:new(200, {default, 0}),
        PathY = array:new(200, {default, 0}),
        PixelBuffer = array:new((Width * Height), {default, 0}),
        SvgPath = "M 32.139812,81.554575 14.450128,74.294372 V 50.000034 25.705697 l 17.73231,-7.268329 C 41.935209,14.439788 49.953112,11.168898 50,11.168723 c 0.04689,-1.74e-4 8.064791,3.270238 17.817562,7.267583 l 17.73231,7.267899 V 50 74.295795 l -17.73231,7.2679 c -9.752771,3.997344 -17.789855,7.264116 -17.860188,7.259492 -0.07033,-0.0046 -8.088235,-3.275499 -17.817562,-7.268612 z",
        (fun(Target_N68932) -> (erlang:get({Target_N68932, '$class'})):getPixelBuffer(Target_N68932, SvgPath, PathX, PathY, PixelBuffer, Width, Height) end)('PolygonRasterizer':getInstance()).

