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
% package org.allbinary.game.paint
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.ColorChangeEventHandler
% import org.allbinary.graphics.color.ColorChangeListener
% import org.allbinary.graphics.form.FormPaintable
% import org.allbinary.graphics.form.ScrollSelectionForm
% import org.allbinary.graphics.form.item.ABStringComponent
% import org.allbinary.graphics.form.item.ABTextItem
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.util.event.AllBinaryEventObject

-module('GameScrollMenuPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements ColorChangeListener
-allbinary_super(['BasicGameDemoPaintable']).
-allbinary_implements(['ColorChangeListener']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BasicGameDemoPaintable', Function, Arguments).

init_fields(This) ->
    ok.


new(MainDemoStatePaintable, OwnershipPaintable, HelpPaintableInterface, BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, MainDemoStatePaintable, OwnershipPaintable, HelpPaintableInterface, BasicColor),
    This.

'$init'(This, MainDemoStatePaintable, OwnershipPaintable, HelpPaintableInterface, BasicColor) ->
        'BasicGameDemoPaintable':'$init'(This, MainDemoStatePaintable, OwnershipPaintable, HelpPaintableInterface),
        init_fields(This),
        (erlang:get({This, '$class'})):setColor(This, BasicColor),
        (fun(Target_N65959) -> (erlang:get({Target_N65959, '$class'})):addListenerInterface(Target_N65959, This) end)('ColorChangeEventHandler':getInstance()).

setState(This, State) when is_integer(State) ->
        (erlang:get({This, '$class'})):setCurrentStatePaintable(This, (erlang:get({This, '$class'})):getMainDemoStatePaintable(This));
setState(This, Argument1) ->
    'BasicGameDemoPaintable':setState(This, Argument1).

onEvent(This, EventObject) ->
        ok.

setColor(This, BasicColor) ->
        MainGameDemoStatePaintable = (erlang:get({This, '$class'})):getMainDemoStatePaintable(This),
        FormPaintable = (erlang:get({MainGameDemoStatePaintable, '$class'})):getMenuPaintableInterface(MainGameDemoStatePaintable),
        ScrollSelectionForm = (erlang:get({FormPaintable, '$class'})):getForm(FormPaintable),
        (fun(Target_N66450) -> (erlang:get({Target_N66450, '$class'})):setBasicColorP(Target_N66450, BasicColor) end)((erlang:get({MainGameDemoStatePaintable, '$class'})):getOwnershipPaintableInterface(MainGameDemoStatePaintable)),
        (erlang:get({ScrollSelectionForm, '$class'})):setButtonBasicColor(ScrollSelectionForm, BasicColor),
        erlang:put({local, ?MODULE, 'N66258', item}, undefined),
        erlang:put({local, ?MODULE, 'N66258', stringComponent}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66258', item}, (erlang:get({ScrollSelectionForm, '$class'})):get(ScrollSelectionForm, Index)),
            erlang:put({local, ?MODULE, 'N66258', stringComponent}, (fun(Target_N66650) -> (erlang:get({Target_N66650, '$class'})):getLabelStringComponent(Target_N66650) end)(erlang:get({local, ?MODULE, 'N66258', item}))),
            case (erlang:get({local, ?MODULE, 'N66258', stringComponent}) =/= undefined) of
                true ->
                (fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):setForegroundBasicColor(Target_N66695, BasicColor) end)(erlang:get({local, ?MODULE, 'N66258', stringComponent}));
                false -> ok
            end
        end, lists:seq(((erlang:get({ScrollSelectionForm, '$class'})):size(ScrollSelectionForm) - 1), 0, -1)).

