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
% package org.allbinary.animation
% import org.allbinary.graphics.GraphicsStrings
% import org.allbinary.logic.math.PrimitiveIntUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.math.PositionStrings
% import org.allbinary.string.CommonSeps
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.json.me.JSONArray
% import org.json.me.JSONException
% import org.json.me.JSONObject

-module('SVGAsJSONSimpleLoader').
-allbinary_package('org.allbinary.animation').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'SVGAsJSONSimpleLoader':new()),
    ok.

init_fields(This) ->
    erlang:put({This, graphicsStrings}, 'GraphicsStrings':getInstance()),
    erlang:put({This, shapeTypeFactory}, 'ShapeTypeFactory':getInstance()),
    erlang:put({This, 'KEY_SVG'}, "svg"),
    erlang:put({This, 'KEY_X1'}, "x1"),
    erlang:put({This, 'KEY_Y1'}, "y1"),
    erlang:put({This, 'KEY_X2'}, "x2"),
    erlang:put({This, 'KEY_Y2'}, "y2"),
    erlang:put({This, 'KEY_CX'}, "cx"),
    erlang:put({This, 'KEY_CY'}, "cy"),
    erlang:put({This, 'KEY_R'}, "r"),
    erlang:put({This, 'KEY_X'}, erlang:get({'PositionStrings':getInstance(), 'X'})),
    erlang:put({This, 'KEY_Y'}, erlang:get({'PositionStrings':getInstance(), 'Y'})),
    erlang:put({This, 'ERROR_PARSE_SVG_JSON'}, "Unable to parse SVG JSON"),
    erlang:put({This, 'ERROR_MISSING_KEY_PREFIX'}, "Missing key: "),
    erlang:put({This, 'ERROR_INVALID_NUMBER_PREFIX'}, "Invalid number for key: "),
    erlang:put({This, 'ERROR_EXPECTED_OBJECT_PREFIX'}, "Expected object for: "),
    erlang:put({This, 'EMPTY_POINTS'}, 'PrimitiveIntUtil':getTwoDimensionalArrayInstance()),
    erlang:put({This, 'SHAPE_SEPARATOR'}, array:from_list([1000, 1000])),
    erlang:put({This, 'CIRCLE_SEGMENTS'}, 16),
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
        erlang:get(allbinary_java:static_key('SVGAsJSONSimpleLoader', instance)).

% throws Exception
load(This, SvgAsJson) when (is_list(SvgAsJson) orelse SvgAsJson =:= undefined) ->
        try
        case (SvgAsJson =:= undefined) of
            true ->
            throw({'$return', erlang:get({This, 'EMPTY_POINTS'})});
            false -> ok
        end,
        try
            Root = 'JSONObject':new(SvgAsJson),
            SvgValue = (erlang:get({Root, '$class'})):opt(Root, erlang:get({This, 'KEY_SVG'})),
            Svg = case (SvgValue =:= undefined) of true -> Root; false -> (erlang:get({This, '$class'})):asObject(This, SvgValue, erlang:get({This, 'KEY_SVG'})) end,
            PointVector = 'BasicArrayListD':new(),
            ObjectArray = (erlang:get({Svg, '$class'})):keysAsArray(Svg),
            Size = array:size(ObjectArray),
            lists:foreach(fun(Index) ->
                Key = array:get(Index, ObjectArray),
                Value = (erlang:get({Svg, '$class'})):opt(Svg, Key),
                case (fun(Target_N67308) -> (erlang:get({Target_N67308, '$class'})):equals(Target_N67308, Key) end)(erlang:get({erlang:get({This, shapeTypeFactory}), 'KEY_LINE'})) of
                    true ->
                    (erlang:get({This, '$class'})):addShapes(This, PointVector, Value, erlang:get({erlang:get({This, shapeTypeFactory}), 'LINE'}));
                    false ->
                    case (fun(Target_N67349) -> (erlang:get({Target_N67349, '$class'})):equals(Target_N67349, Key) end)(erlang:get({This, shapeTypeFactory})) of
                    true ->
                    (erlang:get({This, '$class'})):addShapes(This, PointVector, Value, erlang:get({erlang:get({This, shapeTypeFactory}), 'CIRCLE'}));
                    false ->
                    case ((fun(Target_N67386) -> (erlang:get({Target_N67386, '$class'})):equals(Target_N67386, Key) end)(erlang:get({erlang:get({This, shapeTypeFactory}), 'KEY_RECT'})) orelse (fun(Target_N67424) -> (erlang:get({Target_N67424, '$class'})):equals(Target_N67424, Key) end)(erlang:get({erlang:get({This, shapeTypeFactory}), 'KEY_RECTANGLE'}))) of
                    true ->
                    (erlang:get({This, '$class'})):addShapes(This, PointVector, Value, erlang:get({erlang:get({This, shapeTypeFactory}), 'RECTANGLE'}));
                    false -> ok
                end
                end
                end
            end, lists:seq(0, Size - 1)),
            throw({'$return', (erlang:get({This, '$class'})):toPoints(This, PointVector)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:error({'IllegalArgumentException', erlang:get({This, 'ERROR_PARSE_SVG_JSON'}), E})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
addShapes(This, PointVector, Value, ShapeType) ->
        case allbinary_java:instance_of(Value, 'JSONArray') of
            true ->
            Array = Value,
            Size = (erlang:get({Array, '$class'})):length(Array),
            lists:foreach(fun(Index) ->
                (erlang:get({This, '$class'})):addShape(This, PointVector, (erlang:get({Array, '$class'})):opt(Array, Index), ShapeType)
            end, lists:seq(0, Size - 1));
            false ->
            (erlang:get({This, '$class'})):addShape(This, PointVector, Value, ShapeType)
        end.

% throws Exception
addShape(This, PointVector, Value, ShapeType) ->
        Shape = (erlang:get({This, '$class'})):asObject(This, Value, (erlang:get({ShapeType, '$class'})):getName(ShapeType)),
        case (ShapeType =:= erlang:get({erlang:get({This, shapeTypeFactory}), 'LINE'})) of
            true ->
            (erlang:get({This, '$class'})):addLine(This, PointVector, Shape);
            false ->
            case (ShapeType =:= erlang:get({erlang:get({This, shapeTypeFactory}), 'CIRCLE'})) of
            true ->
            (erlang:get({This, '$class'})):addCircle(This, PointVector, Shape);
            false ->
            (erlang:get({This, '$class'})):addRectangle(This, PointVector, Shape)
        end
        end.

% throws Exception
addLine(This, PointVector, Line) ->
        (erlang:get({This, '$class'})):addPoint(This, PointVector, (erlang:get({This, '$class'})):readInt(This, Line, erlang:get({This, 'KEY_X1'})), (erlang:get({This, '$class'})):readInt(This, Line, erlang:get({This, 'KEY_Y1'}))),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, (erlang:get({This, '$class'})):readInt(This, Line, erlang:get({This, 'KEY_X2'})), (erlang:get({This, '$class'})):readInt(This, Line, erlang:get({This, 'KEY_Y2'}))),
        (erlang:get({This, '$class'})):addSeparator(This, PointVector).

% throws Exception
addCircle(This, PointVector, Circle) ->
        Cx = (erlang:get({This, '$class'})):readInt(This, Circle, erlang:get({This, 'KEY_CX'})),
        Cy = (erlang:get({This, '$class'})):readInt(This, Circle, erlang:get({This, 'KEY_CY'})),
        Radius = (erlang:get({This, '$class'})):readInt(This, Circle, erlang:get({This, 'KEY_R'})),
        lists:foreach(fun(Index) ->
            Angle = allbinary_java:divide((((erlang:get(allbinary_java:static_key('Math', 'PI')) * 2.0) * Index)), erlang:get({This, 'CIRCLE_SEGMENTS'})),
            X = trunc(erlang:round((Cx + ((math:cos(Angle) * Radius))))),
            Y = trunc(erlang:round((Cy + ((math:sin(Angle) * Radius))))),
            (erlang:get({This, '$class'})):addPoint(This, PointVector, X, Y)
        end, lists:seq(0, erlang:get({This, 'CIRCLE_SEGMENTS'}))),
        (erlang:get({This, '$class'})):addSeparator(This, PointVector).

% throws Exception
addRectangle(This, PointVector, Rectangle) ->
        X = (erlang:get({This, '$class'})):readInt(This, Rectangle, erlang:get({This, 'KEY_X'}), 0),
        Y = (erlang:get({This, '$class'})):readInt(This, Rectangle, erlang:get({This, 'KEY_Y'}), 0),
        Width = (erlang:get({This, '$class'})):readInt(This, Rectangle, erlang:get({erlang:get({This, graphicsStrings}), 'WIDTH'})),
        Height = (erlang:get({This, '$class'})):readInt(This, Rectangle, erlang:get({erlang:get({This, graphicsStrings}), 'HEIGHT'})),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, X, Y),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, (X + Width), Y),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, (X + Width), (Y + Height)),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, X, (Y + Height)),
        (erlang:get({This, '$class'})):addPoint(This, PointVector, X, Y),
        (erlang:get({This, '$class'})):addSeparator(This, PointVector).

addPoint(This, PointVector, X, Y) when is_integer(X), is_integer(Y) ->
        (erlang:get({PointVector, '$class'})):add(PointVector, array:from_list([X, Y])).

addSeparator(This, PointVector) ->
        (erlang:get({PointVector, '$class'})):add(PointVector, array:from_list([array:get(0, erlang:get({This, 'SHAPE_SEPARATOR'})), array:get(1, erlang:get({This, 'SHAPE_SEPARATOR'}))])).

% throws Exception
readInt(This, AnyType, Key) when (is_list(Key) orelse Key =:= undefined) ->
        Value = (erlang:get({AnyType, '$class'})):get(AnyType, Key),
        case (Value =:= undefined) of
            true ->
            erlang:error({'IllegalArgumentException', allbinary_java:string_concat([erlang:get({This, 'ERROR_MISSING_KEY_PREFIX'}), Key])});
            false -> ok
        end,
        (erlang:get({This, '$class'})):toInt(This, Value, Key).

readInt(This, AnyType, Key, DefaultValue) when (is_list(Key) orelse Key =:= undefined), is_integer(DefaultValue) ->
        try
        try
            case (erlang:get({AnyType, '$class'})):has(AnyType, Key) of
                true ->
                Value = (erlang:get({AnyType, '$class'})):get(AnyType, Key),
                throw({'$return', (erlang:get({This, '$class'})):toInt(This, Value, Key)});
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            io:format("~p~n", [E])
        end,
        DefaultValue
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toInt(This, Value, Key) when (is_list(Key) orelse Key =:= undefined) ->
        try
        case allbinary_java:instance_of(Value, 'Number') of
            true ->
            throw({'$return', trunc(erlang:round((erlang:get({(Value), '$class'})):doubleValue((Value))))});
            false -> ok
        end,
        case allbinary_java:instance_of(Value, 'String') of
            true ->
            throw({'$return', trunc(erlang:round(list_to_float(Value)))});
            false -> ok
        end,
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat([erlang:get({This, 'ERROR_INVALID_NUMBER_PREFIX'}), Key])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

asObject(This, Value, Name) when (is_list(Name) orelse Name =:= undefined) ->
        try
        case allbinary_java:instance_of(Value, 'JSONObject') of
            true ->
            throw({'$return', Value});
            false -> ok
        end,
        erlang:error({'IllegalArgumentException', allbinary_java:string_concat([erlang:get({This, 'ERROR_EXPECTED_OBJECT_PREFIX'}), Name])})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

toPoints(This, PointVector) ->
        try
        case ((erlang:get({PointVector, '$class'})):size(PointVector) =:= 0) of
            true ->
            throw({'$return', erlang:get({This, 'EMPTY_POINTS'})});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N71652', points}, array:new((erlang:get({PointVector, '$class'})):size(PointVector), {default, array:new(2, {default, 0})})),
        lists:foreach(fun(Index) ->
            Point = (erlang:get({PointVector, '$class'})):get(PointVector, Index),
            erlang:put({local, ?MODULE, 'N71652', points}, array:set(Index, Point, erlang:get({local, ?MODULE, 'N71652', points})))
        end, lists:seq(0, (erlang:get({PointVector, '$class'})):size(PointVector) - 1)),
        erlang:get({local, ?MODULE, 'N71652', points})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        SvgAsJson = allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat([allbinary_java:string_concat(["{\"svg\": {\n", "    \"rect\": {\n"]), "        \"width\": 20,\n"]), "        \"fill\": \"#008c00\",\n"]), "        \"height\": 20\n"]), "    },\n"]), "    \"xmlns\": \"http://www.w3.org/2000/svg\",\n"]), "    \"width\": 20,\n"]), "    \"height\": 20\n"]), "}}\n"]),
        Points = (fun(Target_N72193) -> (erlang:get({Target_N72193, '$class'})):load(Target_N72193, SvgAsJson) end)('SVGAsJSONSimpleLoader':getInstance()),
        StringBuilder = 'StringMaker':new(),
        Size = array:size(Points),
        lists:foreach(fun(Index) ->
            Size2 = array:size(array:get(Index, Points)),
            lists:foreach(fun(Index2) ->
                (erlang:get({StringBuilder, '$class'})):appendint(StringBuilder, trunc(array:get(Index2, array:get(Index, Points)))),
                (erlang:get({StringBuilder, '$class'})):append(StringBuilder, erlang:get({'CommonSeps':getInstance(), 'COMMA'}))
            end, lists:seq(0, Size2 - 1))
        end, lists:seq(0, Size - 1)),
        io:format("~ts~n", [allbinary_java:to_string((erlang:get({StringBuilder, '$class'})):toString(StringBuilder))]).

