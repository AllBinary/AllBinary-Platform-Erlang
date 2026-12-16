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
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.direction.Direction
% import org.allbinary.direction.DirectionFactory
% import org.allbinary.graphics.CellPosition

-module('GeographicMapDirectionUtil').
-allbinary_package('org.allbinary.media.graphics.geography.map').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'GeographicMapDirectionUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MESSAGE_pGeographicMapDirectionUtil'}, "Cell Position should have been cached!!!"),
    erlang:put({This, 'ERROR_pGeographicMapDirectionUtil'}, "Error: "),
    erlang:put({This, 'EQUAL_pGeographicMapDirectionUtil'}, " == "),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('GeographicMapDirectionUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

% throws Exception
getDirectionFromCellPositionToAdjacentCellPosition(This, FromGeographicMapCellPosition, ToGeographicMapCellPosition) ->
        try
        FromColumn = (erlang:get({FromGeographicMapCellPosition, '$class'})):getColumn(FromGeographicMapCellPosition),
        FromRow = (erlang:get({FromGeographicMapCellPosition, '$class'})):getRow(FromGeographicMapCellPosition),
        GoColumn = (erlang:get({ToGeographicMapCellPosition, '$class'})):getColumn(ToGeographicMapCellPosition),
        GoRow = (erlang:get({ToGeographicMapCellPosition, '$class'})):getRow(ToGeographicMapCellPosition),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case ((FromColumn - 1) =:= GoColumn) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'LEFT'})});
            false ->
            case ((FromColumn + 1) =:= GoColumn) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'RIGHT'})});
            false ->
            case ((FromRow - 1) =:= GoRow) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'UP'})});
            false ->
            case ((FromRow + 1) =:= GoRow) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'DOWN'})});
            false ->
            case (FromGeographicMapCellPosition =:= ToGeographicMapCellPosition) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'NO_DIRECTION'})});
            false ->
            case ((FromRow =:= GoRow) andalso (FromColumn =:= GoColumn)) of
            true ->
            erlang:error({'Exception', erlang:get({This, 'MESSAGE_pGeographicMapDirectionUtil'})});
            false -> ok
        end
        end
        end
        end
        end
        end,
        erlang:get({DirectionFactory, 'NOT_BORDERED_WITH'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getEightDirectionFromCellPositionToAdjacentCellPosition(This, FromGeographicMapCellPosition, ToGeographicMapCellPosition) ->
        try
        FromColumn = (erlang:get({FromGeographicMapCellPosition, '$class'})):getColumn(FromGeographicMapCellPosition),
        FromRow = (erlang:get({FromGeographicMapCellPosition, '$class'})):getRow(FromGeographicMapCellPosition),
        GoColumn = (erlang:get({ToGeographicMapCellPosition, '$class'})):getColumn(ToGeographicMapCellPosition),
        GoRow = (erlang:get({ToGeographicMapCellPosition, '$class'})):getRow(ToGeographicMapCellPosition),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (FromRow =:= GoRow) of
            true ->
            case ((FromColumn - 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'LEFT'})});
                false ->
                case ((FromColumn + 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'RIGHT'})});
                false -> ok
            end
            end;
            false ->
            case ((FromRow - 1) =:= GoRow) of
            true ->
            case (FromColumn =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP'})});
                false -> ok
            end,
            case ((FromColumn - 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP_LEFT'})});
                false ->
                case ((FromColumn + 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP_RIGHT'})});
                false -> ok
            end
            end;
            false ->
            case ((FromRow + 1) =:= GoRow) of
            true ->
            case (FromColumn =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN'})});
                false -> ok
            end,
            case ((FromColumn - 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN_LEFT'})});
                false ->
                case ((FromColumn + 1) =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN_RIGHT'})});
                false -> ok
            end
            end;
            false ->
            case (FromGeographicMapCellPosition =:= ToGeographicMapCellPosition) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'NO_DIRECTION'})});
            false ->
            case ((FromRow =:= GoRow) andalso (FromColumn =:= GoColumn)) of
            true ->
            erlang:error({'Exception', erlang:get({This, 'MESSAGE_pGeographicMapDirectionUtil'})});
            false -> ok
        end
        end
        end
        end
        end,
        erlang:get({DirectionFactory, 'NOT_BORDERED_WITH'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getDirectionFromCellPositionToCellPosition(This, FromGeographicMapCellPosition, ToGeographicMapCellPosition) ->
        try
        FromColumn = (erlang:get({FromGeographicMapCellPosition, '$class'})):getColumn(FromGeographicMapCellPosition),
        FromRow = (erlang:get({FromGeographicMapCellPosition, '$class'})):getRow(FromGeographicMapCellPosition),
        GoColumn = (erlang:get({ToGeographicMapCellPosition, '$class'})):getColumn(ToGeographicMapCellPosition),
        GoRow = (erlang:get({ToGeographicMapCellPosition, '$class'})):getRow(ToGeographicMapCellPosition),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (FromColumn > GoColumn) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'LEFT'})});
            false ->
            case (FromColumn < GoColumn) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'RIGHT'})});
            false ->
            case (FromRow > GoRow) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'UP'})});
            false ->
            case (FromRow < GoRow) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'DOWN'})});
            false -> ok
        end
        end
        end
        end,
        StringMaker = 'StringMaker':new(),
        String = (fun(Target_N68055) -> (erlang:get({Target_N68055, '$class'})):toString(Target_N68055) end)((fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):append(Target_N68062, 'CellPosition':toStringCellPosition(ToGeographicMapCellPosition)) end)((fun(Target_N68069) -> (erlang:get({Target_N68069, '$class'})):append(Target_N68069, " == ") end)((erlang:get({StringMaker, '$class'})):append(StringMaker, 'CellPosition':toStringCellPosition(FromGeographicMapCellPosition))))),
        (erlang:get({StringMaker, '$class'})):delete(StringMaker, 0, (erlang:get({StringMaker, '$class'})):length(StringMaker)),
        erlang:error({'Exception', (fun(Target_N68237) -> (erlang:get({Target_N68237, '$class'})):toString(Target_N68237) end)((fun(Target_N68244) -> (erlang:get({Target_N68244, '$class'})):append(Target_N68244, String) end)((erlang:get({StringMaker, '$class'})):append(StringMaker, "Error: ")))})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getEightDirectionFromCellPositionToCellPosition(This, FromGeographicMapCellPosition, ToGeographicMapCellPosition) ->
        try
        FromColumn = (erlang:get({FromGeographicMapCellPosition, '$class'})):getColumn(FromGeographicMapCellPosition),
        FromRow = (erlang:get({FromGeographicMapCellPosition, '$class'})):getRow(FromGeographicMapCellPosition),
        GoColumn = (erlang:get({ToGeographicMapCellPosition, '$class'})):getColumn(ToGeographicMapCellPosition),
        GoRow = (erlang:get({ToGeographicMapCellPosition, '$class'})):getRow(ToGeographicMapCellPosition),
        DirectionFactory = 'DirectionFactory':getInstance(),
        case (FromGeographicMapCellPosition =:= ToGeographicMapCellPosition) of
            true ->
            throw({'$return', erlang:get({DirectionFactory, 'NO_DIRECTION'})});
            false ->
            case (FromRow =:= GoRow) of
            true ->
            case (FromColumn > GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'LEFT'})});
                false ->
                case (FromColumn < GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'RIGHT'})});
                false -> ok
            end
            end;
            false ->
            case (FromRow > GoRow) of
            true ->
            case (FromColumn > GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP_LEFT'})});
                false ->
                case (FromColumn < GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP_RIGHT'})});
                false ->
                case (FromColumn =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'UP'})});
                false -> ok
            end
            end
            end;
            false ->
            case (FromRow < GoRow) of
            true ->
            case (FromColumn > GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN_LEFT'})});
                false ->
                case (FromColumn < GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN_RIGHT'})});
                false ->
                case (FromColumn =:= GoColumn) of
                true ->
                throw({'$return', erlang:get({DirectionFactory, 'DOWN'})});
                false -> ok
            end
            end
            end;
            false -> ok
        end
        end
        end
        end,
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'ERROR_pGeographicMapDirectionUtil'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'CellPosition':toStringCellPosition(FromGeographicMapCellPosition)),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({This, 'EQUAL_pGeographicMapDirectionUtil'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, 'CellPosition':toStringCellPosition(ToGeographicMapCellPosition)),
        erlang:error({'Exception', (erlang:get({StringBuffer, '$class'})):toString(StringBuffer)})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

