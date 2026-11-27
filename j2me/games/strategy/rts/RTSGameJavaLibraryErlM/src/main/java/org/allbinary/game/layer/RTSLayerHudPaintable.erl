% 
% AllBinary Open License Version 1 
% Copyright (c) 2003 AllBinary 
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
% package org.allbinary.game.layer
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.AndroidUtil
% import org.allbinary.game.layer.special.CollidableDestroyableDamageableLayer
% import org.allbinary.game.part.weapon.BasicWeaponPart
% import org.allbinary.graphics.font.UpdateMyFontInterface

-module('RTSLayerHudPaintable').
-allbinary_package('org.allbinary.game.layer').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['SelectionHudPaintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('SelectionHudPaintable', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, instance}, 'RTSLayerHudPaintable':new()),
    ok.

init_fields(This) ->
    erlang:put({This, weaponProperties}, (fun(Target_N65933) -> (erlang:get({Target_N65933, '$class'})):getArrayInstance(Target_N65933) end)('StringUtil':getInstance())),
    erlang:put({This, rtsLayer}, 'CollidableDestroyableDamageableLayer':getNullInstance()),
    allbinary_java:init_field(This, costY, 0),
    allbinary_java:init_field(This, costY1, 0),
    allbinary_java:init_field(This, fontHeight, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('RTSLayerHudPaintable', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'SelectionHudPaintable':'$init'(This),
    init_fields(This),
        ok.

updateMeasurement(This, Graphics) ->
        'SelectionHudPaintable':updateMeasurement(This, Graphics),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, costY1}, ((erlang:get({This, y}) + ((((array:size(erlang:get({This, weaponProperties})) + 1)) * erlang:get({This, fontHeight})))))),
        case (not 'AndroidUtil':isAndroid()) of
            true ->
            erlang:put({This, costY}, erlang:get({This, costY1}));
            false ->
            erlang:put({This, costY}, ((erlang:get({This, y}) + ((((array:size(erlang:get({This, weaponProperties})) + 2)) * erlang:get({This, fontHeight}))))))
        end.

updateSelectionInfo(This) ->
        (erlang:get({This, '$class'})):setName(This, (fun(Target_N66572) -> (erlang:get({Target_N66572, '$class'})):getName(Target_N66572) end)((erlang:get({This, '$class'})):getRtsLayer(This))),
        PartInterface = array:get(0, (fun(Target_N66622) -> (erlang:get({Target_N66622, '$class'})):getPartInterfaceArray(Target_N66622) end)((erlang:get({This, '$class'})):getRtsLayer(This))),
        erlang:put({This, weaponProperties}, (fun(Target_N66685) -> (erlang:get({Target_N66685, '$class'})):toStringArray(Target_N66685) end)((erlang:get({PartInterface, '$class'})):getWeaponProperties(PartInterface))),
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

paint(This, Graphics) ->
        'SelectionHudPaintable':paint(This, Graphics),
        Size = array:size(erlang:get({This, weaponProperties})),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, weaponProperties})), erlang:get({This, textX}), (erlang:get({This, y}) + ((((Index + 1)) * erlang:get({This, fontHeight})))), 0)
        end, lists:seq(0, Size - 1)).

setRtsLayer(This, RtsLayer) ->
        erlang:put({This, rtsLayer}, RtsLayer).

getRtsLayer(This) ->
        erlang:get({This, rtsLayer}).

