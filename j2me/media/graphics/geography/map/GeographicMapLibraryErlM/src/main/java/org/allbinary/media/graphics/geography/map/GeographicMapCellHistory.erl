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
% package org.allbinary.media.graphics.geography.map
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.string.CommonStrings
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.animation.Animation
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.text.TextAnimation
% import org.allbinary.game.layer.AllBinaryTiledLayer
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.logic.math.BasicDecimal

-module('GeographicMapCellHistory').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_implements(['UpdateMyFontInterface']).

static_init() ->
    erlang:put({?MODULE, 'NULL_GEOGRPAHIC_MAP_HISTORY_ARRAY'}, array:new(0, {default, undefined})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, booleanFactory}, 'BooleanFactory':getInstance()),
    allbinary_java:init_field(This, list, undefined),
    allbinary_java:init_field(This, visitedList, undefined),
    erlang:put({This, 'MISSED_INFO'}, "Missed"),
    erlang:put({This, animation}, 'TextAnimation':new(erlang:get({This, 'MISSED_INFO'}), 'AnimationBehavior':getInstance())),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, totalVisited, 0),
    erlang:put({This, halfWidth}, 0),
    erlang:put({This, fontHeight}, 0),
    erlang:put({This, 'RED'}, (fun(Target_N71119) -> (erlang:get({Target_N71119, '$class'})):intValue(Target_N71119) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, list}, 'BasicArrayListD':new()),
        erlang:put({This, visitedList}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):init(This).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

getTotalVisited(This) ->
        erlang:get({This, totalVisited}).

getTotalNotVisited(This) ->
        ((erlang:get({This, '$class'})):getSize(This) - erlang:get({This, totalVisited})).

getSize(This) ->
        (fun(Target_N66961) -> (erlang:get({Target_N66961, '$class'})):size(Target_N66961) end)(erlang:get({This, list})).

trackAll(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        (fun(Target_N67056) -> (erlang:get({Target_N67056, '$class'})):ensureCapacity(Target_N67056, Size) end)(erlang:get({This, list})),
        (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):ensureCapacity(Target_N67090, Size) end)(erlang:get({This, visitedList})),
        erlang:put({local, ?MODULE, 'N66999', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66999', geographicMapCellPosition}, (erlang:get({List, '$class'})):get(List, Index)),
            (erlang:get({This, '$class'})):track(This, erlang:get({local, ?MODULE, 'N66999', geographicMapCellPosition}))
        end, lists:seq(0, Size - 1)).

track(This, GeographicMapCellPosition) ->
        case (not (fun(Target_N67363) -> (erlang:get({Target_N67363, '$class'})):contains(Target_N67363, GeographicMapCellPosition) end)(erlang:get({This, list}))) of
            true ->
            (fun(Target_N67402) -> (erlang:get({Target_N67402, '$class'})):add(Target_N67402, GeographicMapCellPosition) end)(erlang:get({This, list})),
            (fun(Target_N67436) -> (erlang:get({Target_N67436, '$class'})):add(Target_N67436, erlang:get({erlang:get({This, booleanFactory}), 'FALSE'})) end)(erlang:get({This, visitedList}));
            false -> ok
        end.

getTracked(This) ->
        erlang:get({This, list}).

getVisited(This) ->
        erlang:get({This, visitedList}).

getAfterIfNotLast(This, GeographicMapCellPosition) ->
        try
        LocalList = erlang:get({This, list}),
        Index = (erlang:get({LocalList, '$class'})):indexOf(LocalList, GeographicMapCellPosition),
        case ((erlang:get({LocalList, '$class'})):size(LocalList) > (Index + 1)) of
            true ->
            throw({'$return', (erlang:get({LocalList, '$class'})):get(LocalList, (Index + 1))});
            false -> ok
        end,
        GeographicMapCellPosition
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFirstUnvisited(This) ->
        try
        LocalList = erlang:get({This, list}),
        LocalVisitedList = erlang:get({This, visitedList}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        erlang:put({local, ?MODULE, 'N67888', value}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67888', value}, (fun(Target_N68085) -> (erlang:get({Target_N68085, '$class'})):get(Target_N68085, Index) end)(erlang:get({This, visitedList}))),
            case (erlang:get({local, ?MODULE, 'N67888', value}) =:= erlang:get({erlang:get({This, booleanFactory}), 'FALSE'})) of
                true ->
                throw({'$return', (erlang:get({LocalList, '$class'})):get(LocalList, Index)});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (erlang:get({LocalList, '$class'})):get(LocalList, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFirstUnvisitedIndex(This) ->
        try
        LocalVisitedList = erlang:get({This, visitedList}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        erlang:put({local, ?MODULE, 'N68339', value}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68339', value}, (fun(Target_N68477) -> (erlang:get({Target_N68477, '$class'})):get(Target_N68477, Index) end)(erlang:get({This, visitedList}))),
            case (erlang:get({local, ?MODULE, 'N68339', value}) =:= erlang:get({erlang:get({This, booleanFactory}), 'FALSE'})) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInPathButNotTracked(This, PathList) ->
        InPathButNotTrackedList = 'BasicArrayListD':new(),
        LocalList = erlang:get({This, list}),
        Size = (erlang:get({PathList, '$class'})):size(PathList),
        erlang:put({local, ?MODULE, 'N68665', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68665', geographicMapCellPosition}, (erlang:get({PathList, '$class'})):get(PathList, Index)),
            case (not (erlang:get({LocalList, '$class'})):contains(LocalList, erlang:get({local, ?MODULE, 'N68665', geographicMapCellPosition}))) of
                true ->
                (erlang:get({InPathButNotTrackedList, '$class'})):add(InPathButNotTrackedList, erlang:get({local, ?MODULE, 'N68665', geographicMapCellPosition}));
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        InPathButNotTrackedList.

isVisited(This, GeographicMapCellPosition) ->
        try
        Index = (fun(Target_N69114) -> (erlang:get({Target_N69114, '$class'})):indexOf(Target_N69114, GeographicMapCellPosition) end)(erlang:get({This, list})),
        case (Index =/= (-1)) of
            true ->
            Value = (fun(Target_N69203) -> (erlang:get({Target_N69203, '$class'})):get(Target_N69203, Index) end)(erlang:get({This, visitedList})),
            case (Value =:= erlang:get({erlang:get({This, booleanFactory}), 'TRUE'})) of
                true ->
                throw({'$return', true});
                false -> ok
            end;
            false ->
            ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

visit(This, GeographicMapCellPosition) ->
        try
        Index = (fun(Target_N69391) -> (erlang:get({Target_N69391, '$class'})):indexOf(Target_N69391, GeographicMapCellPosition) end)(erlang:get({This, list})),
        erlang:put({local, ?MODULE, 'N69365', value}, undefined),
        case (Index =/= (-1)) of
            true ->
            erlang:put({local, ?MODULE, 'N69365', value}, (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):get(Target_N69511, Index) end)(erlang:get({This, visitedList}))),
            TRUE = erlang:get({erlang:get({This, booleanFactory}), 'TRUE'}),
            case (erlang:get({local, ?MODULE, 'N69365', value}) =/= TRUE) of
                true ->
                (fun(Target_N69630) -> (erlang:get({Target_N69630, '$class'})):set(Target_N69630, Index, TRUE) end)(erlang:get({This, visitedList})),
                erlang:put({This, totalVisited}, erlang:get({This, totalVisited}) + 1),
                throw({'$return', true});
                false -> ok
            end;
            false ->
            ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isAllVisited(This) ->
        try
        case (erlang:get({This, totalVisited}) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isAllVisited2(This) ->
        try
        case (erlang:get({This, totalVisited}) =:= (erlang:get({This, '$class'})):getSize(This)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isPortionVisited(This, BasicDecimal) ->
        try
        Size = (erlang:get({This, '$class'})):getSize(This),
        NumberRequired = (((Size bsl (erlang:get({BasicDecimal, '$class'})):getScaledFactor(BasicDecimal))) div trunc((erlang:get({BasicDecimal, '$class'})):getUnscaled(BasicDecimal))),
        NumberNotVisited = (((erlang:get({This, '$class'})):getSize(This) - 1) - erlang:get({This, totalVisited})),
        case ((Size - NumberNotVisited) > NumberRequired) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
reset(This) ->
        LocalVisitedList = erlang:get({This, visitedList}),
        LocalFalseBoolean = erlang:get({erlang:get({This, booleanFactory}), 'FALSE'}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        lists:foreach(fun(Index) ->
            (erlang:get({LocalVisitedList, '$class'})):set(LocalVisitedList, Index, LocalFalseBoolean)
        end, lists:seq((Size - 1), 0, -1)),
        erlang:put({This, totalVisited}, 0).

paintNotVisitedRelativeToPoint(This, Graphics, TiledLayer, Point) ->
        X = ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({TiledLayer, '$class'})):getXP(TiledLayer)),
        Y = ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({TiledLayer, '$class'})):getYP(TiledLayer)),
        case (erlang:get({This, halfWidth}) =:= 0) of
            true ->
            erlang:put({This, halfWidth}, (((fun(Target_N70818) -> (erlang:get({Target_N70818, '$class'})):stringWidth(Target_N70818, erlang:get({This, 'MISSED_INFO'})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)));
            false -> ok
        end,
        Height = (2 * erlang:get({This, fontHeight})),
        (fun(Target_N70924) -> (erlang:get({Target_N70924, '$class'})):paintXY(Target_N70924, Graphics, (X + erlang:get({This, halfWidth})), (Y + (Height))) end)(erlang:get({This, animation})).

paintNotVisited(This, Graphics, GeographicMapInterface) ->
        try
            (fun(Target_N71181) -> (erlang:get({Target_N71181, '$class'})):process(Target_N71181, Graphics) end)(erlang:get({This, myFontProcessor})),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'RED'})),
            LocalVisitedList = erlang:get({This, visitedList}),
            Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
            erlang:put({local, ?MODULE, 'N71162', geographicMapCellPosition}, undefined),
            erlang:put({local, ?MODULE, 'N71162', isCellVisitedBoolean}, undefined),
            erlang:put({local, ?MODULE, 'N71162', index}, Size),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N71162', index}, erlang:get({local, ?MODULE, 'N71162', index}) - 1), erlang:get({local, ?MODULE, 'N71162', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N71162', geographicMapCellPosition}, (fun(Target_N71421) -> (erlang:get({Target_N71421, '$class'})):get(Target_N71421, erlang:get({local, ?MODULE, 'N71162', index})) end)(erlang:get({This, list}))),
                erlang:put({local, ?MODULE, 'N71162', isCellVisitedBoolean}, (erlang:get({LocalVisitedList, '$class'})):get(LocalVisitedList, erlang:get({local, ?MODULE, 'N71162', index}))),
                case (not (fun(Target_N71525) -> (erlang:get({Target_N71525, '$class'})):booleanValue(Target_N71525) end)(erlang:get({local, ?MODULE, 'N71162', isCellVisitedBoolean}))) of
                    true ->
                    (erlang:get({This, '$class'})):paintNotVisitedRelativeToPoint(This, Graphics, (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface), (fun(Target_N71586) -> (erlang:get({Target_N71586, '$class'})):getPoint(Target_N71586) end)(erlang:get({local, ?MODULE, 'N71162', geographicMapCellPosition})));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N71732) -> (erlang:get({Target_N71732, '$class'})):put(Target_N71732, erlang:get({CommonStrings, 'EXCEPTION'}), This, "paintNotVisited", E) end)(erlang:get({This, logUtil}))
        end.

init(This) ->
        (fun(Target_N71887) -> (erlang:get({Target_N71887, '$class'})):clear(Target_N71887) end)(erlang:get({This, list})),
        (fun(Target_N71910) -> (erlang:get({Target_N71910, '$class'})):clear(Target_N71910) end)(erlang:get({This, visitedList})),
        erlang:put({This, totalVisited}, 0).

