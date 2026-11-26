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
% package org.allbinary.game.ag.layer.weapon.mine
% import org.allbinary.game.layer.resources.BasicGameResources
% import org.allbinary.logic.NullUtil

-module('MineWeaponResources').
-allbinary_package('org.allbinary.game.ag.layer.weapon.mine').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BasicGameResources']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGameResources', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, 'DROP_TEXT_RESOURCE'}, "/mine_drop_text_20_by_20.png"),
    erlang:put({This, 'DROP_RESOURCE'}, "/mine_drop_20_by_20.png"),
    erlang:put({This, 'DROP_ICON_RESOURCE'}, "/mine_drop_icon_20_by_20.png"),
    ok.


getInstance() ->
        case (erlang:get(allbinary_java:static_key('MineWeaponResources', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('MineWeaponResources', instance), 'MineWeaponResources':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('MineWeaponResources', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BasicGameResources':'$init'(This),
    init_fields(This),
        ROOT = "/mine",
        SMALL = "_20_by_20.png",
        MEDIUM = SMALL,
        SIZE_FOUR = SMALL,
        SIZE_FIVE = SMALL,
        SIZE_SIX = SMALL,
        SIZE = array:from_list([SMALL, MEDIUM, SIZE_FOUR, SIZE_FIVE, SIZE_SIX]),
        'BasicGameResources':init(This, ROOT, SIZE).

