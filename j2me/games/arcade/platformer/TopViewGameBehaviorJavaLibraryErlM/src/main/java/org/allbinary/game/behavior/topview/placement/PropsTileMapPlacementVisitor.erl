% 
% AllBinary Open License Version 1 
% Copyright (c) 2022 AllBinary 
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
% package org.allbinary.game.behavior.topview.placement
% import org.allbinary.game.rand.MyRandomFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings
% import org.mapeditor.core.TileLayer
% import org.mapeditor.core.TiledMap

-module('PropsTileMapPlacementVisitor').
-allbinary_package('org.allbinary.game.behavior.topview.placement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['TileMapPlacementVisitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('TileMapPlacementVisitor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, randomFactory}, 'MyRandomFactory':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'TileMapPlacementVisitor':'$init'(This),
    init_fields(This).


visit(This, LastMap, MapData) when (is_tuple(MapData) orelse MapData =:= undefined) ->
        erlang:put({local, ?MODULE, 'N65848', mapData}, MapData),
        LayerIndex = 0,
        TileLayer = ((erlang:get({LastMap, '$class'})):getLayer(LastMap, LayerIndex)),
        MapArray = (erlang:get({TileLayer, '$class'})):getMapArray(TileLayer),
        Size = array:size(erlang:get({local, ?MODULE, 'N65848', mapData})),
        Size2 = array:size(array:get(0, erlang:get({local, ?MODULE, 'N65848', mapData}))),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(Index2) ->
                case (array:get(Index2, array:get(Index, MapArray)) =:= 14) of
                    true ->
                    ok;
                    false ->
                    (erlang:get({This, '$class'})):visit2(This, MapArray, erlang:get({local, ?MODULE, 'N65848', mapData}), Index, Index2)
                end,
                case ((Index rem 7) =:= 0) of
                    true ->
                    case (array:get(Index2, array:get(Index, MapArray)) =:= 19) of
                        true ->
                        erlang:put({local, ?MODULE, 'N65848', randomInt}, (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):getAbsoluteNextIntAllowZero(Target_N66676, 3) end)(erlang:get({This, randomFactory}))),
                        case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 0) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 1, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 1) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 81, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 2) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 97, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false -> ok
                        end
                        end
                        end;
                        false ->
                        case (array:get(Index2, array:get(Index, MapArray)) =:= 17) of
                        true ->
                        erlang:put({local, ?MODULE, 'N65848', randomInt}, (fun(Target_N66393) -> (erlang:get({Target_N66393, '$class'})):getAbsoluteNextIntAllowZero(Target_N66393, 3) end)(erlang:get({This, randomFactory}))),
                        case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 0) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 17, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 1) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 81, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 2) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 97, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false -> ok
                        end
                        end
                        end;
                        false -> ok
                    end
                    end;
                    false -> ok
                end,
                case ((Index2 rem 7) =:= 0) of
                    true ->
                    case (array:get(Index2, array:get(Index, MapArray)) =:= 34) of
                        true ->
                        erlang:put({local, ?MODULE, 'N65848', randomInt}, (fun(Target_N67040) -> (erlang:get({Target_N67040, '$class'})):getAbsoluteNextIntAllowZero(Target_N67040, 4) end)(erlang:get({This, randomFactory}))),
                        case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 0) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 33, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 1) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 65, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 2) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 81, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false ->
                            case (erlang:get({local, ?MODULE, 'N65848', randomInt}) =:= 3) of
                            true ->
                            erlang:put({local, ?MODULE, 'N65848', mapData}, array:set(Index, array:set(Index2, 97, array:get(Index, erlang:get({local, ?MODULE, 'N65848', mapData}))), erlang:get({local, ?MODULE, 'N65848', mapData})));
                            false -> ok
                        end
                        end
                        end
                        end;
                        false -> ok
                    end;
                    false -> ok
                end
            end, lists:seq(0, Size2 - 1))
        end, lists:seq(0, Size - 1));
visit(This, Argument1, Argument2) ->
    'TileMapPlacementVisitor':visit(This, Argument1, Argument2).

visit2(This, MapArray, MapData, Index, Index2) when (is_tuple(MapArray) orelse MapArray =:= undefined), (is_tuple(MapData) orelse MapData =:= undefined), is_integer(Index), is_integer(Index2) ->
        try
        CommonStrings = 'CommonStrings':getInstance(),
        erlang:put({local, ?MODULE, 'N67593', countX}, 0),
        erlang:put({local, ?MODULE, 'N67593', countY}, 0),
        erlang:put({local, ?MODULE, 'N67593', index3}, (Index - 1)),
        lists:foreach(fun(Index4) ->
            erlang:put({local, ?MODULE, 'N67593', index3}, erlang:get({local, ?MODULE, 'N67593', index3}) - 1),
            case ((erlang:get({local, ?MODULE, 'N67593', index3}) < 0) orelse (Index4 < 0)) of
                true ->
                throw({'$return', ok});
                false -> ok
            end,
            case ((array:get(Index4, array:get(erlang:get({local, ?MODULE, 'N67593', index3}), MapArray)) =/= 14) orelse (array:get(Index4, array:get(erlang:get({local, ?MODULE, 'N67593', index3}), MapData)) =/= 0)) of
                true ->
                case ((erlang:get({local, ?MODULE, 'N67593', countX}) > 10) andalso (erlang:get({local, ?MODULE, 'N67593', countY}) > 10)) of
                    true ->
                    lists:foreach(fun(Index5) ->
                        lists:foreach(fun(Index6) ->
                            case ((array:get(Index6, array:get(Index5, MapArray)) =/= 14) orelse (array:get(Index6, array:get(Index5, MapData)) =/= 0)) of
                                true ->
                                throw({'$return', ok});
                                false -> ok
                            end
                        end, lists:seq((Index4 + 1), (Index2 - 1) - 1))
                    end, lists:seq((erlang:get({local, ?MODULE, 'N67593', index3}) + 1), (Index - 1) - 1)),
                    X = (Index - ((erlang:get({local, ?MODULE, 'N67593', countX}) div 2))),
                    Y = (Index2 - ((erlang:get({local, ?MODULE, 'N67593', countY}) div 2))),
                    case ((((X >= 0) andalso (Y >= 0)) andalso (X < array:size(MapData))) andalso (Y < array:size(array:get(0, MapData)))) of
                        true ->
                        ok;
                        false -> ok
                    end;
                    false -> ok
                end,
                throw({'$return', ok});
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67593', countY}, erlang:get({local, ?MODULE, 'N67593', countY}) + 1),
            erlang:put({local, ?MODULE, 'N67593', countX}, erlang:get({local, ?MODULE, 'N67593', countX}) + 1)
        end, lists:seq((Index2 - 1), 0 + 1, -1))
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
visit2(This, Argument1, Argument2, Argument3, Argument4) ->
    'TileMapPlacementVisitor':visit2(This, Argument1, Argument2, Argument3, Argument4).

