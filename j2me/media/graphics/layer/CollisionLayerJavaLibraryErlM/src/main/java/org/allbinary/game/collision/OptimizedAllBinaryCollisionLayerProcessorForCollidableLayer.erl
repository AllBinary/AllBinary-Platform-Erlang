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
% package org.allbinary.game.collision
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.LayerManager
% import org.allbinary.layer.LayerProcessor

-module('OptimizedAllBinaryCollisionLayerProcessorForCollidableLayer').
-allbinary_package('org.allbinary.game.collision').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['LayerProcessor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('LayerProcessor', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'LayerProcessor':'$init'(This, 'OptimizedAllBinaryCollisionLayerManager':new()),
        init_fields(This).

% throws Exception
processAt(This, AllBinaryLayerManager, LayerInterface, StartIndex) when is_integer(StartIndex) ->
        CollidableInterfaceCompositeInterface = LayerInterface,
        CollidableBase = (erlang:get({CollidableInterfaceCompositeInterface, '$class'})):getCollidableInferface(CollidableInterfaceCompositeInterface),
        case (erlang:get({CollidableBase, '$class'})):isCollidable(CollidableBase, CollidableInterfaceCompositeInterface) of
            true ->
            LayerManager = (erlang:get({This, '$class'})):getLayerManager(This),
            Size = (erlang:get({LayerManager, '$class'})):getSize(LayerManager),
            erlang:put({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2}, undefined),
            erlang:put({local, ?MODULE, 'N65770', collidableBase2}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2}, (erlang:get({LayerManager, '$class'})):getLayerAt(LayerManager, Index)),
                erlang:put({local, ?MODULE, 'N65770', collidableBase2}, (fun(Target_N66131) -> (erlang:get({Target_N66131, '$class'})):getCollidableInferface(Target_N66131) end)(erlang:get({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2}))),
                case ((fun(Target_N66156) -> (erlang:get({Target_N66156, '$class'})):isCollidable(Target_N66156, CollidableInterfaceCompositeInterface) end)(erlang:get({local, ?MODULE, 'N65770', collidableBase2})) andalso (erlang:get({CollidableBase, '$class'})):isCollision(CollidableBase, CollidableInterfaceCompositeInterface, erlang:get({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2}))) of
                    true ->
                    (erlang:get({CollidableBase, '$class'})):collide(CollidableBase, CollidableInterfaceCompositeInterface, erlang:get({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2})),
                    (fun(Target_N66266) -> (erlang:get({Target_N66266, '$class'})):collide(Target_N66266, erlang:get({local, ?MODULE, 'N65770', collidableInterfaceCompositeInterface2}), CollidableInterfaceCompositeInterface) end)(erlang:get({local, ?MODULE, 'N65770', collidableBase2}));
                    false -> ok
                end
            end, lists:seq((StartIndex + 1), Size - 1));
            false -> ok
        end;
processAt(This, Argument1, Argument2, Argument3) ->
    'LayerProcessor':processAt(This, Argument1, Argument2, Argument3).

isProcessorLayer(This, LayerInterface) ->
        try
        case (erlang:get({LayerInterface, '$class'})):implmentsCollidableInterface(LayerInterface) of
            true ->
            throw({'$return', true});
            false ->
            throw({'$return', false})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

