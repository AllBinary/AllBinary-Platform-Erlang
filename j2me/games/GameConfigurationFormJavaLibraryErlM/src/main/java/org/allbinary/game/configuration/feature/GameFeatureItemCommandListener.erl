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
% package org.allbinary.game.configuration.feature
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.MidpItem
% import javax.microedition.lcdui.ItemCommandListener
% import org.allbinary.game.configuration.GameConfigurationGauge
% import org.allbinary.game.configuration.GameConfigurationUtil
% import org.allbinary.game.configuration.GameOptionsForm
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.midlet.MidletStrings
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonStrings

-module('GameFeatureItemCommandListener').
-allbinary_package('org.allbinary.game.configuration.feature').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ItemCommandListener
-allbinary_implements(['ItemCommandListener']).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, gameOptionsForm, undefined),
    ok.


new(GameOptionsForm) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, GameOptionsForm),
    This.

'$init'(This, GameOptionsForm) ->
    init_fields(This),
        erlang:put({This, gameOptionsForm}, GameOptionsForm).

commandAction(This, Command, Item) ->
        try
            ItemLabel = (erlang:get({Item, '$class'})):getLabel(Item),
            (fun(Target_N66121) -> (erlang:get({Target_N66121, '$class'})):putF(Target_N66121, (fun(Target_N66141) -> (erlang:get({Target_N66141, '$class'})):toString(Target_N66141) end)((fun(Target_N66148) -> (erlang:get({Target_N66148, '$class'})):append(Target_N66148, ItemLabel) end)((fun(Target_N66155) -> (erlang:get({Target_N66155, '$class'})):append(Target_N66155, erlang:get({'CommonLabels':getInstance(), 'ITEM_LABEL'})) end)('StringMaker':new()))), This, erlang:get({'MidletStrings':getInstance(), 'COMMAND_ACTION'})) end)(erlang:get({This, logUtil})),
            case allbinary_java:instance_of(Item, 'GameConfigurationGauge') of
                true ->
                (fun(Target_N66276) -> (erlang:get({Target_N66276, '$class'})):change(Target_N66276, erlang:get({This, gameOptionsForm}), Item) end)('GameConfigurationUtil':getInstance());
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66403) -> (erlang:get({Target_N66403, '$class'})):put(Target_N66403, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({'MidletStrings':getInstance(), 'COMMAND_ACTION'}), E) end)(erlang:get({This, logUtil}))
        end.

