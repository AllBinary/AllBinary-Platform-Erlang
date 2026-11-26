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
% package org.allbinary.graphics.pipeline
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.PointFactory
% import org.allbinary.math.Angle
% import org.allbinary.math.NoDecimalTrigTable
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('BasicGraphicsPipeline').
-allbinary_package('org.allbinary.graphics.pipeline').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, pointBasicArrayList, undefined),
    erlang:put({This, noDecimalTrigTable}, 'NoDecimalTrigTable':getInstance()),
    ok.


new(Points) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Points),
    This.

'$init'(This, Points) ->
    init_fields(This),
        erlang:put({This, pointBasicArrayList}, Points).

setInitMatrix(This, Points) ->
        erlang:put({This, pointBasicArrayList}, Points).

createMatrix(This) ->
        ok.

% throws Exception
translate(This, X, Y) when is_integer(X), is_integer(Y) ->
        NewBasicArrayList = 'BasicArrayListD':new(),
        Size = (fun(Target_N65989) -> (erlang:get({Target_N65989, '$class'})):size(Target_N65989) end)(erlang:get({This, pointBasicArrayList})),
        PointFactory = 'PointFactory':getInstance(),
        erlang:put({local, ?MODULE, 'N65931', secondPoint}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N65931', secondPoint}, array:get(Index, erlang:get({erlang:get({This, pointBasicArrayList}), objectArray}))),
            case ((fun(Target_N66165) -> (erlang:get({Target_N66165, '$class'})):getX(Target_N66165) end)(erlang:get({local, ?MODULE, 'N65931', secondPoint})) =/= 1000) of
                true ->
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, ((fun(Target_N66270) -> (erlang:get({Target_N66270, '$class'})):getX(Target_N66270) end)(erlang:get({local, ?MODULE, 'N65931', secondPoint})) + X), ((fun(Target_N66299) -> (erlang:get({Target_N66299, '$class'})):getY(Target_N66299) end)(erlang:get({local, ?MODULE, 'N65931', secondPoint})) + Y)));
                false ->
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, erlang:get({local, ?MODULE, 'N65931', secondPoint}))
            end
        end, lists:seq(0, Size - 1)),
        erlang:put({This, pointBasicArrayList}, NewBasicArrayList).

% throws Exception
rotateToAngle(This, Angle) ->
        (erlang:get({This, '$class'})):rotate(This, trunc((erlang:get({Angle, '$class'})):getValue(Angle))).

% throws Exception
rotate(This, Angle) when is_integer(Angle) ->
        NewBasicArrayList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N66635', secondPoint}, undefined),
        erlang:put({local, ?MODULE, 'N66635', y}, 0),
        erlang:put({local, ?MODULE, 'N66635', secondX}, 0),
        erlang:put({local, ?MODULE, 'N66635', secondY}, 0),
        erlang:put({local, ?MODULE, 'N66635', point}, undefined),
        PointFactory = 'PointFactory':getInstance(),
        Size = (fun(Target_N66859) -> (erlang:get({Target_N66859, '$class'})):size(Target_N66859) end)(erlang:get({This, pointBasicArrayList})),
        erlang:put({local, ?MODULE, 'N66635', sin}, 0),
        erlang:put({local, ?MODULE, 'N66635', cos}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66635', secondPoint}, array:get(Index, erlang:get({erlang:get({This, pointBasicArrayList}), objectArray}))),
            case ((fun(Target_N67011) -> (erlang:get({Target_N67011, '$class'})):getX(Target_N67011) end)(erlang:get({local, ?MODULE, 'N66635', secondPoint})) =/= 1000) of
                true ->
                erlang:put({local, ?MODULE, 'N66635', sin}, (fun(Target_N67090) -> (erlang:get({Target_N67090, '$class'})):sin(Target_N67090, Angle) end)(erlang:get({This, noDecimalTrigTable}))),
                erlang:put({local, ?MODULE, 'N66635', cos}, (fun(Target_N67137) -> (erlang:get({Target_N67137, '$class'})):cos(Target_N67137, Angle) end)(erlang:get({This, noDecimalTrigTable}))),
                erlang:put({local, ?MODULE, 'N66635', y}, ((fun(Target_N67188) -> (erlang:get({Target_N67188, '$class'})):getY(Target_N67188) end)(erlang:get({local, ?MODULE, 'N66635', secondPoint})) * erlang:get({local, ?MODULE, 'N66635', sin}))),
                erlang:put({local, ?MODULE, 'N66635', secondX}, ((((fun(Target_N67241) -> (erlang:get({Target_N67241, '$class'})):getX(Target_N67241) end)(erlang:get({local, ?MODULE, 'N66635', secondPoint})) * erlang:get({local, ?MODULE, 'N66635', cos}))) - erlang:get({local, ?MODULE, 'N66635', y}))),
                erlang:put({local, ?MODULE, 'N66635', secondY}, ((((fun(Target_N67304) -> (erlang:get({Target_N67304, '$class'})):getX(Target_N67304) end)(erlang:get({local, ?MODULE, 'N66635', secondPoint})) * erlang:get({local, ?MODULE, 'N66635', sin}))) + (((fun(Target_N67337) -> (erlang:get({Target_N67337, '$class'})):getY(Target_N67337) end)(erlang:get({local, ?MODULE, 'N66635', secondPoint})) * erlang:get({local, ?MODULE, 'N66635', cos}))))),
                erlang:put({local, ?MODULE, 'N66635', point}, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, (erlang:get({local, ?MODULE, 'N66635', secondX}) div 10000), (erlang:get({local, ?MODULE, 'N66635', secondY}) div 10000))),
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, erlang:get({local, ?MODULE, 'N66635', point}));
                false ->
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, erlang:get({local, ?MODULE, 'N66635', secondPoint}))
            end
        end, lists:seq(0, Size - 1)),
        erlang:put({This, pointBasicArrayList}, NewBasicArrayList).

% throws Exception
mirror(This, Width) when is_integer(Width) ->
        PointFactory = 'PointFactory':getInstance(),
        HalfWidth = ((Width bsr 1)),
        NewBasicArrayList = 'BasicArrayListD':new(),
        erlang:put({local, ?MODULE, 'N67636', secondPoint}, undefined),
        erlang:put({local, ?MODULE, 'N67636', newX}, 0),
        erlang:put({local, ?MODULE, 'N67636', point}, undefined),
        Size = (fun(Target_N67886) -> (erlang:get({Target_N67886, '$class'})):size(Target_N67886) end)(erlang:get({This, pointBasicArrayList})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67636', secondPoint}, array:get(Index, erlang:get({erlang:get({This, pointBasicArrayList}), objectArray}))),
            case ((fun(Target_N67992) -> (erlang:get({Target_N67992, '$class'})):getX(Target_N67992) end)(erlang:get({local, ?MODULE, 'N67636', secondPoint})) =/= 1000) of
                true ->
                erlang:put({local, ?MODULE, 'N67636', newX}, 0),
                case ((fun(Target_N68084) -> (erlang:get({Target_N68084, '$class'})):getX(Target_N68084) end)(erlang:get({local, ?MODULE, 'N67636', secondPoint})) > HalfWidth) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67636', newX}, (HalfWidth - (((fun(Target_N68218) -> (erlang:get({Target_N68218, '$class'})):getX(Target_N68218) end)(erlang:get({local, ?MODULE, 'N67636', secondPoint})) - HalfWidth))));
                    false ->
                    erlang:put({local, ?MODULE, 'N67636', newX}, (HalfWidth + ((HalfWidth - (fun(Target_N68156) -> (erlang:get({Target_N68156, '$class'})):getX(Target_N68156) end)(erlang:get({local, ?MODULE, 'N67636', secondPoint}))))))
                end,
                erlang:put({local, ?MODULE, 'N67636', point}, (erlang:get({PointFactory, '$class'})):createXY(PointFactory, erlang:get({local, ?MODULE, 'N67636', newX}), (fun(Target_N68290) -> (erlang:get({Target_N68290, '$class'})):getY(Target_N68290) end)(erlang:get({local, ?MODULE, 'N67636', secondPoint})))),
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, erlang:get({local, ?MODULE, 'N67636', point}));
                false ->
                (erlang:get({NewBasicArrayList, '$class'})):add(NewBasicArrayList, erlang:get({local, ?MODULE, 'N67636', secondPoint}))
            end
        end, lists:seq(0, Size - 1)),
        erlang:put({This, pointBasicArrayList}, NewBasicArrayList).

getMatrix(This) ->
        erlang:get({This, pointBasicArrayList}).

