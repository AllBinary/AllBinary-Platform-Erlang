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
% package org.allbinary.game.collision.layer
% import org.allbinary.game.collision.CollidableInterfaceCompositeInterface
% import org.allbinary.game.layer.CollidableCompositeLayer
% import org.allbinary.layer.AllBinaryLayer
% import org.allbinary.layer.AllBinaryLayerManager
% import org.allbinary.layer.LayerProcessor

-module('CollidableInterfaceLayerProcessor').
-allbinary_package('org.allbinary.game.collision.layer').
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
        'LayerProcessor':'$init'(This, 'CollidableInterfaceLayerManager':new()),
        init_fields(This).

% throws Exception
processAt(This, AllBinaryLayerManager, LayerInterface, Index) when is_integer(Index) ->
        CollidableInterfaceCompositeInterface = LayerInterface,
        case (fun(Target_N65838) -> (erlang:get({Target_N65838, '$class'})):isCollidable(Target_N65838, CollidableInterfaceCompositeInterface) end)((erlang:get({CollidableInterfaceCompositeInterface, '$class'})):getCollidableInferface(CollidableInterfaceCompositeInterface)) of
            true ->
            (fun(Target_N65893) -> (erlang:get({Target_N65893, '$class'})):process(Target_N65893, (erlang:get({This, '$class'})):getLayerManager(This), CollidableInterfaceCompositeInterface, Index) end)('AllBinaryCollisionManager':getInstance());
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

