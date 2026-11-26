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
% package org.allbinary.game.layer.weapon
% import org.allbinary.util.CircularIndexUtil

-module('WeaponLayerArrayLayerCircularStaticPool').
-allbinary_package('org.allbinary.game.layer.weapon').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'WeaponLayerArrayLayerCircularStaticPool':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'MAX'}, 5),
    erlang:put({This, circularIndexUtil}, 'CircularIndexUtil':createInstance(erlang:get({This, 'MAX'}))),
    erlang:put({This, 'WEAPONLAYER_ARRAY'}, array:new((erlang:get({This, 'MAX'}) * 2), {default, undefined})),
    erlang:put({This, 'TWO_WEAPONLAYER_ARRAY'}, array:new(erlang:get({This, 'MAX'}), {default, undefined})),
    erlang:put({This, 'THREE_WEAPONLAYER_ARRAY'}, array:new(erlang:get({This, 'MAX'}), {default, undefined})),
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
        erlang:get(allbinary_java:static_key('WeaponLayerArrayLayerCircularStaticPool', instance)).

init(This) ->
        lists:foreach(fun(Index) ->
            erlang:put({This, 'WEAPONLAYER_ARRAY'}, array:set(Index, array:new(1, {default, undefined}), erlang:get({This, 'WEAPONLAYER_ARRAY'}))),
            erlang:put({This, 'TWO_WEAPONLAYER_ARRAY'}, array:set(Index, array:new(2, {default, undefined}), erlang:get({This, 'TWO_WEAPONLAYER_ARRAY'}))),
            erlang:put({This, 'THREE_WEAPONLAYER_ARRAY'}, array:set(Index, array:new(3, {default, undefined}), erlang:get({This, 'THREE_WEAPONLAYER_ARRAY'})))
        end, lists:seq(0, erlang:get({This, 'MAX'}) - 1)),
        erlang:put({This, 'WEAPONLAYER_ARRAY'}, erlang:get({This, 'WEAPONLAYER_ARRAY'})),
        erlang:put({This, 'TWO_WEAPONLAYER_ARRAY'}, erlang:get({This, 'TWO_WEAPONLAYER_ARRAY'})),
        erlang:put({This, 'THREE_WEAPONLAYER_ARRAY'}, erlang:get({This, 'THREE_WEAPONLAYER_ARRAY'})).

getWeaponLayerArrays(This, Size) when is_integer(Size) ->
        try
        case (Size =:= 1) of
            true ->
            throw({'$return', erlang:get({This, 'WEAPONLAYER_ARRAY'})});
            false ->
            case (Size =:= 2) of
            true ->
            throw({'$return', erlang:get({This, 'TWO_WEAPONLAYER_ARRAY'})});
            false ->
            case (Size =:= 3) of
            true ->
            throw({'$return', erlang:get({This, 'THREE_WEAPONLAYER_ARRAY'})});
            false -> ok
        end
        end
        end,
        erlang:error({'RuntimeException'})
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getInstanceArray(This, Size) when is_integer(Size) ->
        WeaponLayerArray = array:get((fun(Target_N66631) -> (erlang:get({Target_N66631, '$class'})):getIndex(Target_N66631) end)(erlang:get({This, circularIndexUtil})), (erlang:get({This, '$class'})):getWeaponLayerArrays(This, Size)),
        (fun(Target_N66697) -> (erlang:get({Target_N66697, '$class'})):next(Target_N66697) end)(erlang:get({This, circularIndexUtil})),
        WeaponLayerArray.

