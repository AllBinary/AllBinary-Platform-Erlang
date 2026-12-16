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
% import javax.microedition.lcdui.MidpFont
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
    erlang:put({This, 'booleanFactory_pGeographicMapCellHistory'}, 'BooleanFactory':getInstance()),
    allbinary_java:init_field(This, 'list_pGeographicMapCellHistory', undefined),
    allbinary_java:init_field(This, 'visitedList_pGeographicMapCellHistory', undefined),
    erlang:put({This, 'MISSED_INFO_pGeographicMapCellHistory'}, "Missed"),
    erlang:put({This, 'animation_pGeographicMapCellHistory'}, 'TextAnimation':new(erlang:get({This, 'MISSED_INFO_pGeographicMapCellHistory'}), 'AnimationBehavior':getInstance())),
    erlang:put({This, 'myFontProcessor_pGeographicMapCellHistory'}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, 'totalVisited_pGeographicMapCellHistory', 0),
    erlang:put({This, 'halfWidth_pGeographicMapCellHistory'}, 0),
    erlang:put({This, 'fontHeight_pGeographicMapCellHistory'}, 0),
    erlang:put({This, 'RED_pGeographicMapCellHistory'}, (fun(Target_N71121) -> (erlang:get({Target_N71121, '$class'})):intValue(Target_N71121) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        erlang:put({This, 'list_pGeographicMapCellHistory'}, 'BasicArrayListD':new()),
        erlang:put({This, 'visitedList_pGeographicMapCellHistory'}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):init(This).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, 'fontHeight_pGeographicMapCellHistory'}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, 'myFontProcessor_pGeographicMapCellHistory'}, 'MyFontProcessor':getInstance()).

getTotalVisited(This) ->
        erlang:get({This, 'totalVisited_pGeographicMapCellHistory'}).

getTotalNotVisited(This) ->
        ((erlang:get({This, '$class'})):getSize(This) - erlang:get({This, 'totalVisited_pGeographicMapCellHistory'})).

getSize(This) ->
        (fun(Target_N66963) -> (erlang:get({Target_N66963, '$class'})):size(Target_N66963) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})).

trackAll(This, List) ->
        Size = (erlang:get({List, '$class'})):size(List),
        (fun(Target_N67058) -> (erlang:get({Target_N67058, '$class'})):ensureCapacity(Target_N67058, Size) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})),
        (fun(Target_N67092) -> (erlang:get({Target_N67092, '$class'})):ensureCapacity(Target_N67092, Size) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'})),
        erlang:put({local, ?MODULE, 'N67001', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67001', geographicMapCellPosition}, (erlang:get({List, '$class'})):get(List, Index)),
            (erlang:get({This, '$class'})):track(This, erlang:get({local, ?MODULE, 'N67001', geographicMapCellPosition}))
        end, allbinary_java:seq(0, Size - 1)).

track(This, GeographicMapCellPosition) ->
        case (not (fun(Target_N67365) -> (erlang:get({Target_N67365, '$class'})):contains(Target_N67365, GeographicMapCellPosition) end)(erlang:get({This, 'list_pGeographicMapCellHistory'}))) of
            true ->
            (fun(Target_N67404) -> (erlang:get({Target_N67404, '$class'})):add(Target_N67404, GeographicMapCellPosition) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})),
            (fun(Target_N67438) -> (erlang:get({Target_N67438, '$class'})):add(Target_N67438, erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'FALSE'})) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'}));
            false -> ok
        end.

getTracked(This) ->
        erlang:get({This, 'list_pGeographicMapCellHistory'}).

getVisited(This) ->
        erlang:get({This, 'visitedList_pGeographicMapCellHistory'}).

getAfterIfNotLast(This, GeographicMapCellPosition) ->
        try
        LocalList = erlang:get({This, 'list_pGeographicMapCellHistory'}),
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
        LocalList = erlang:get({This, 'list_pGeographicMapCellHistory'}),
        LocalVisitedList = erlang:get({This, 'visitedList_pGeographicMapCellHistory'}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        erlang:put({local, ?MODULE, 'N67890', value}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67890', value}, (fun(Target_N68087) -> (erlang:get({Target_N68087, '$class'})):get(Target_N68087, Index) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'}))),
            case (erlang:get({local, ?MODULE, 'N67890', value}) =:= erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'FALSE'})) of
                true ->
                throw({'$return', (erlang:get({LocalList, '$class'})):get(LocalList, Index)});
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        (erlang:get({LocalList, '$class'})):get(LocalList, 0)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getFirstUnvisitedIndex(This) ->
        try
        LocalVisitedList = erlang:get({This, 'visitedList_pGeographicMapCellHistory'}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        erlang:put({local, ?MODULE, 'N68341', value}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68341', value}, (fun(Target_N68479) -> (erlang:get({Target_N68479, '$class'})):get(Target_N68479, Index) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'}))),
            case (erlang:get({local, ?MODULE, 'N68341', value}) =:= erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'FALSE'})) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        0
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getInPathButNotTracked(This, PathList) ->
        InPathButNotTrackedList = 'BasicArrayListD':new(),
        LocalList = erlang:get({This, 'list_pGeographicMapCellHistory'}),
        Size = (erlang:get({PathList, '$class'})):size(PathList),
        erlang:put({local, ?MODULE, 'N68667', geographicMapCellPosition}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N68667', geographicMapCellPosition}, (erlang:get({PathList, '$class'})):get(PathList, Index)),
            case (not (erlang:get({LocalList, '$class'})):contains(LocalList, erlang:get({local, ?MODULE, 'N68667', geographicMapCellPosition}))) of
                true ->
                (erlang:get({InPathButNotTrackedList, '$class'})):add(InPathButNotTrackedList, erlang:get({local, ?MODULE, 'N68667', geographicMapCellPosition}));
                false -> ok
            end
        end, allbinary_java:seq(0, Size - 1)),
        InPathButNotTrackedList.

isVisited(This, GeographicMapCellPosition) ->
        try
        Index = (fun(Target_N69116) -> (erlang:get({Target_N69116, '$class'})):indexOf(Target_N69116, GeographicMapCellPosition) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})),
        case (Index =/= (-1)) of
            true ->
            Value = (fun(Target_N69205) -> (erlang:get({Target_N69205, '$class'})):get(Target_N69205, Index) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'})),
            case (Value =:= erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'TRUE'})) of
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
        Index = (fun(Target_N69393) -> (erlang:get({Target_N69393, '$class'})):indexOf(Target_N69393, GeographicMapCellPosition) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})),
        erlang:put({local, ?MODULE, 'N69367', value}, undefined),
        case (Index =/= (-1)) of
            true ->
            erlang:put({local, ?MODULE, 'N69367', value}, (fun(Target_N69513) -> (erlang:get({Target_N69513, '$class'})):get(Target_N69513, Index) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'}))),
            TRUE = erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'TRUE'}),
            case (erlang:get({local, ?MODULE, 'N69367', value}) =/= TRUE) of
                true ->
                (fun(Target_N69632) -> (erlang:get({Target_N69632, '$class'})):set(Target_N69632, Index, TRUE) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'})),
                erlang:put({This, 'totalVisited_pGeographicMapCellHistory'}, erlang:get({This, 'totalVisited_pGeographicMapCellHistory'}) + 1),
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
        case (erlang:get({This, 'totalVisited_pGeographicMapCellHistory'}) =:= ((erlang:get({This, '$class'})):getSize(This) - 1)) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
isAllVisited2(This) ->
        try
        case (erlang:get({This, 'totalVisited_pGeographicMapCellHistory'}) =:= (erlang:get({This, '$class'})):getSize(This)) of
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
        NumberNotVisited = (((erlang:get({This, '$class'})):getSize(This) - 1) - erlang:get({This, 'totalVisited_pGeographicMapCellHistory'})),
        case ((Size - NumberNotVisited) > NumberRequired) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
reset(This) ->
        LocalVisitedList = erlang:get({This, 'visitedList_pGeographicMapCellHistory'}),
        LocalFalseBoolean = erlang:get({erlang:get({This, 'booleanFactory_pGeographicMapCellHistory'}), 'FALSE'}),
        Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
        lists:foreach(fun(Index) ->
            (erlang:get({LocalVisitedList, '$class'})):set(LocalVisitedList, Index, LocalFalseBoolean)
        end, allbinary_java:seq((Size - 1), 0, -1)),
        erlang:put({This, 'totalVisited_pGeographicMapCellHistory'}, 0).

paintNotVisitedRelativeToPoint(This, Graphics, TiledLayer, Point) ->
        X = ((erlang:get({Point, '$class'})):getX(Point) - (erlang:get({TiledLayer, '$class'})):getXP(TiledLayer)),
        Y = ((erlang:get({Point, '$class'})):getY(Point) - (erlang:get({TiledLayer, '$class'})):getYP(TiledLayer)),
        case (erlang:get({This, 'halfWidth_pGeographicMapCellHistory'}) =:= 0) of
            true ->
            erlang:put({This, 'halfWidth_pGeographicMapCellHistory'}, (((fun(Target_N70820) -> (erlang:get({Target_N70820, '$class'})):stringWidth(Target_N70820, erlang:get({This, 'MISSED_INFO_pGeographicMapCellHistory'})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)));
            false -> ok
        end,
        Height = (2 * erlang:get({This, 'fontHeight_pGeographicMapCellHistory'})),
        (fun(Target_N70926) -> (erlang:get({Target_N70926, '$class'})):paintXY(Target_N70926, Graphics, (X + erlang:get({This, 'halfWidth_pGeographicMapCellHistory'})), (Y + (Height))) end)(erlang:get({This, 'animation_pGeographicMapCellHistory'})).

paintNotVisited(This, Graphics, GeographicMapInterface) ->
        try
            (fun(Target_N71183) -> (erlang:get({Target_N71183, '$class'})):process(Target_N71183, Graphics) end)(erlang:get({This, 'myFontProcessor_pGeographicMapCellHistory'})),
            (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'RED_pGeographicMapCellHistory'})),
            LocalVisitedList = erlang:get({This, 'visitedList_pGeographicMapCellHistory'}),
            Size = (erlang:get({LocalVisitedList, '$class'})):size(LocalVisitedList),
            erlang:put({local, ?MODULE, 'N71164', geographicMapCellPosition}, undefined),
            erlang:put({local, ?MODULE, 'N71164', isCellVisitedBoolean}, undefined),
            erlang:put({local, ?MODULE, 'N71164', index}, Size),
            (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N71164', index}, erlang:get({local, ?MODULE, 'N71164', index}) - 1), erlang:get({local, ?MODULE, 'N71164', index}) end >= 0) of true ->
                erlang:put({local, ?MODULE, 'N71164', geographicMapCellPosition}, (fun(Target_N71423) -> (erlang:get({Target_N71423, '$class'})):get(Target_N71423, erlang:get({local, ?MODULE, 'N71164', index})) end)(erlang:get({This, 'list_pGeographicMapCellHistory'}))),
                erlang:put({local, ?MODULE, 'N71164', isCellVisitedBoolean}, (erlang:get({LocalVisitedList, '$class'})):get(LocalVisitedList, erlang:get({local, ?MODULE, 'N71164', index}))),
                case (not (fun(Target_N71527) -> (erlang:get({Target_N71527, '$class'})):booleanValue(Target_N71527) end)(erlang:get({local, ?MODULE, 'N71164', isCellVisitedBoolean}))) of
                    true ->
                    (erlang:get({This, '$class'})):paintNotVisitedRelativeToPoint(This, Graphics, (erlang:get({GeographicMapInterface, '$class'})):getAllBinaryTiledLayer(GeographicMapInterface), (fun(Target_N71588) -> (erlang:get({Target_N71588, '$class'})):getPoint(Target_N71588) end)(erlang:get({local, ?MODULE, 'N71164', geographicMapCellPosition})));
                    false -> ok
                end,
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N71734) -> (erlang:get({Target_N71734, '$class'})):put(Target_N71734, erlang:get({CommonStrings, 'EXCEPTION'}), This, "paintNotVisited", E) end)(erlang:get({This, logUtil}))
        end.

init(This) ->
        (fun(Target_N71889) -> (erlang:get({Target_N71889, '$class'})):clear(Target_N71889) end)(erlang:get({This, 'list_pGeographicMapCellHistory'})),
        (fun(Target_N71912) -> (erlang:get({Target_N71912, '$class'})):clear(Target_N71912) end)(erlang:get({This, 'visitedList_pGeographicMapCellHistory'})),
        erlang:put({This, 'totalVisited_pGeographicMapCellHistory'}, 0).

