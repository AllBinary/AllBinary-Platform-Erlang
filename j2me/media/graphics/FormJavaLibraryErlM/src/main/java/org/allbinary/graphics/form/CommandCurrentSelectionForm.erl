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
% package org.allbinary.graphics.form
% import javax.microedition.lcdui.Command
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.animation.Animation
% import org.allbinary.animation.NullAnimationFactory
% import org.allbinary.animation.vector.RectangleAdjustedAnimation
% import org.allbinary.animation.vector.RectangleFilledAdjustedAnimation
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.form.item.CommandTextItem
% import org.allbinary.graphics.form.item.ABCustomItem

-module('CommandCurrentSelectionForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['ScrollCurrentSelectionForm']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ScrollCurrentSelectionForm', Function, Arguments).

init_fields(This) ->
    erlang:put({This, selectedAnimationArray}, array:new(16, {default, undefined})),
    erlang:put({This, unSelectedAnimationArray}, array:new(16, {default, undefined})),
    ok.


new(Title, Items, Border, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_boolean(MoveForSmallScreen) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, Border, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, Border, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_boolean(MoveForSmallScreen) ->
        'ScrollCurrentSelectionForm':'$init'(This, Title, Items, 'ItemPaintableFactory':getInstance(), Border, (-3), MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        (erlang:get({This, '$class'})):initAnimations(This),
        (erlang:get({This, '$class'})):addAll(This, Items).

updateMeasurement(This, Graphics) ->
        (erlang:get({This, '$class'})):updateAll(This, Graphics, (erlang:get({This, '$class'})):getAllitems(This)),
        'ScrollCurrentSelectionForm':updateMeasurement(This, Graphics).

initAnimations(This) ->
        NullAnimation = (fun(Target_N66520) -> (erlang:get({Target_N66520, '$class'})):getInstance(Target_N66520, 0) end)('NullAnimationFactory':getFactoryInstance()),
        erlang:put({local, ?MODULE, 'N66494', index}, array:size(erlang:get({This, selectedAnimationArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66494', index}, erlang:get({local, ?MODULE, 'N66494', index}) - 1), erlang:get({local, ?MODULE, 'N66494', index}) end >= 0) of true ->
            erlang:put({This, selectedAnimationArray}, array:set(erlang:get({local, ?MODULE, 'N66494', index}), NullAnimation, erlang:get({This, selectedAnimationArray}))),
            Loop();
        false -> ok end end)(),
        erlang:put({local, ?MODULE, 'N66494', index}, array:size(erlang:get({This, unSelectedAnimationArray}))),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66494', index}, erlang:get({local, ?MODULE, 'N66494', index}) - 1), erlang:get({local, ?MODULE, 'N66494', index}) end >= 0) of true ->
            erlang:put({This, unSelectedAnimationArray}, array:set(erlang:get({local, ?MODULE, 'N66494', index}), NullAnimation, erlang:get({This, unSelectedAnimationArray}))),
            Loop();
        false -> ok end end)().

addAll(This, Items) when (is_tuple(Items) orelse Items =:= undefined) ->
        erlang:put({local, ?MODULE, 'N66812', index}, array:size(Items)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N66812', index}, erlang:get({local, ?MODULE, 'N66812', index}) - 1), erlang:get({local, ?MODULE, 'N66812', index}) end >= 0) of true ->
            (erlang:get({This, '$class'})):addAt(This, erlang:get({local, ?MODULE, 'N66812', index}), array:get(erlang:get({local, ?MODULE, 'N66812', index}), Items)),
            Loop();
        false -> ok end end)();
addAll(This, Argument1) ->
    'ScrollCurrentSelectionForm':addAll(This, Argument1).

addAt(This, Index, Item) when is_integer(Index) ->
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        ButtonColor = erlang:get({BasicColorFactory, 'TRANSPARENT_GREY'}),
        SelectedButtonColor = erlang:get({BasicColorFactory, 'TRANSPARENT_RED'}),
        Width = (erlang:get({Item, '$class'})):getMinimumWidth(Item),
        Height = (erlang:get({Item, '$class'})):getMinimumHeight(Item),
        erlang:put({local, ?MODULE, 'N66986', adjustedBorder}, 3),
        Offset = (-(erlang:get({This, halfBorder}) + erlang:get({local, ?MODULE, 'N66986', adjustedBorder}))),
        RectWidth = ((Width + erlang:get({This, border})) - erlang:get({local, ?MODULE, 'N66986', adjustedBorder})),
        RectHeight = ((Height + erlang:get({This, border})) - erlang:get({local, ?MODULE, 'N66986', adjustedBorder})),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            erlang:put({This, selectedAnimationArray}, array:set(Index, 'RectangleAdjustedAnimation':new(RectWidth, RectHeight, Offset, Offset, SelectedButtonColor), erlang:get({This, selectedAnimationArray})));
            false ->
            erlang:put({This, selectedAnimationArray}, array:set(Index, 'RectangleFilledAdjustedAnimation':new(RectWidth, RectHeight, Offset, Offset, SelectedButtonColor), erlang:get({This, selectedAnimationArray})))
        end,
        erlang:put({local, ?MODULE, 'N66986', adjustedBorder}, 4),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            erlang:put({This, unSelectedAnimationArray}, array:set(Index, 'RectangleAdjustedAnimation':new(RectWidth, RectHeight, Offset, Offset, ButtonColor), erlang:get({This, unSelectedAnimationArray})));
            false ->
            erlang:put({This, unSelectedAnimationArray}, array:set(Index, 'RectangleFilledAdjustedAnimation':new(RectWidth, RectHeight, Offset, Offset, ButtonColor), erlang:get({This, unSelectedAnimationArray})))
        end;
addAt(This, Argument1, Argument2) ->
    'ScrollCurrentSelectionForm':addAt(This, Argument1, Argument2).

updateAll(This, Graphics, Items) when (is_tuple(Items) orelse Items =:= undefined) ->
        erlang:put({local, ?MODULE, 'N67997', index}, array:size(Items)),
        (fun Loop() -> case (begin erlang:put({local, ?MODULE, 'N67997', index}, erlang:get({local, ?MODULE, 'N67997', index}) - 1), erlang:get({local, ?MODULE, 'N67997', index}) end >= 0) of true ->
            (fun(Target_N68016) -> (erlang:get({Target_N68016, '$class'})):preMeasurement(Target_N68016, Graphics) end)(array:get(erlang:get({local, ?MODULE, 'N67997', index}), Items)),
            (erlang:get({This, '$class'})):updateAt(This, erlang:get({local, ?MODULE, 'N67997', index}), array:get(erlang:get({local, ?MODULE, 'N67997', index}), Items)),
            Loop();
        false -> ok end end)();
updateAll(This, Argument1, Argument2) ->
    'ScrollCurrentSelectionForm':updateAll(This, Argument1, Argument2).

updateAt(This, Index, Item) when is_integer(Index) ->
        BasicColorFactory = 'BasicColorFactory':getInstance(),
        ButtonColor = erlang:get({BasicColorFactory, 'TRANSPARENT_GREY'}),
        SelectedButtonColor = erlang:get({BasicColorFactory, 'TRANSPARENT_RED'}),
        Width = (erlang:get({Item, '$class'})):getMinimumWidth(Item),
        Height = (erlang:get({Item, '$class'})):getMinimumHeight(Item),
        erlang:put({local, ?MODULE, 'N68238', adjustedBorder}, 3),
        Offset = (-(erlang:get({This, halfBorder}) + erlang:get({local, ?MODULE, 'N68238', adjustedBorder}))),
        RectWidth = ((Width + erlang:get({This, border})) - erlang:get({local, ?MODULE, 'N68238', adjustedBorder})),
        RectHeight = ((Height + erlang:get({This, border})) - erlang:get({local, ?MODULE, 'N68238', adjustedBorder})),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            erlang:put({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}, array:get(Index, erlang:get({This, selectedAnimationArray}))),
            (fun(Target_N69064) -> (erlang:get({Target_N69064, '$class'})):setWidth(Target_N69064, RectWidth) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69095) -> (erlang:get({Target_N69095, '$class'})):setHeight(Target_N69095, RectHeight) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69126) -> (erlang:get({Target_N69126, '$class'})):setOffsetX(Target_N69126, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69157) -> (erlang:get({Target_N69157, '$class'})):setOffsetY(Target_N69157, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69188) -> (erlang:get({Target_N69188, '$class'})):setBasicColorP(Target_N69188, SelectedButtonColor) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}));
            false ->
            erlang:put({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}, array:get(Index, erlang:get({This, selectedAnimationArray}))),
            (fun(Target_N68833) -> (erlang:get({Target_N68833, '$class'})):setWidth(Target_N68833, RectWidth) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N68864) -> (erlang:get({Target_N68864, '$class'})):setHeight(Target_N68864, RectHeight) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):setOffsetX(Target_N68895, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N68926) -> (erlang:get({Target_N68926, '$class'})):setOffsetY(Target_N68926, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N68957) -> (erlang:get({Target_N68957, '$class'})):setBasicColorP(Target_N68957, SelectedButtonColor) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}))
        end,
        erlang:put({local, ?MODULE, 'N68238', adjustedBorder}, 4),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            erlang:put({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}, array:get(Index, erlang:get({This, unSelectedAnimationArray}))),
            (fun(Target_N69592) -> (erlang:get({Target_N69592, '$class'})):setWidth(Target_N69592, RectWidth) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69623) -> (erlang:get({Target_N69623, '$class'})):setHeight(Target_N69623, RectHeight) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69654) -> (erlang:get({Target_N69654, '$class'})):setOffsetX(Target_N69654, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69685) -> (erlang:get({Target_N69685, '$class'})):setOffsetY(Target_N69685, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69716) -> (erlang:get({Target_N69716, '$class'})):setBasicColorP(Target_N69716, ButtonColor) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}));
            false ->
            erlang:put({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}, array:get(Index, erlang:get({This, unSelectedAnimationArray}))),
            (fun(Target_N69361) -> (erlang:get({Target_N69361, '$class'})):setWidth(Target_N69361, RectWidth) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69392) -> (erlang:get({Target_N69392, '$class'})):setHeight(Target_N69392, RectHeight) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69423) -> (erlang:get({Target_N69423, '$class'})):setOffsetX(Target_N69423, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69454) -> (erlang:get({Target_N69454, '$class'})):setOffsetY(Target_N69454, Offset) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation})),
            (fun(Target_N69485) -> (erlang:get({Target_N69485, '$class'})):setBasicColorP(Target_N69485, ButtonColor) end)(erlang:get({local, ?MODULE, 'N68238', rectangleAdjustedAnimation}))
        end;
updateAt(This, Argument1, Argument2) ->
    'ScrollCurrentSelectionForm':updateAt(This, Argument1, Argument2).

getSelectedCommand(This) ->
        Index = 'ScrollCurrentSelectionForm':getSelectedIndex(This),
        CommandTextItem = (erlang:get({This, '$class'})):get(This, Index),
        (erlang:get({CommandTextItem, '$class'})):getCommand(CommandTextItem).

append(This, Item) ->
        Result = 'ScrollCurrentSelectionForm':append(This, Item),
        (erlang:get({This, '$class'})):addAt(This, Result, Item),
        Result.

delete(This, ItemNum) when is_integer(ItemNum) ->
        'ScrollCurrentSelectionForm':delete(This, ItemNum);
delete(This, Argument1) ->
    'ScrollCurrentSelectionForm':delete(This, Argument1).

deleteAll(This) ->
        (erlang:get({This, '$class'})):initAnimations(This),
        'ScrollCurrentSelectionForm':deleteAll(This).

insert(This, ItemNum, Item) when is_integer(ItemNum) ->
        'ScrollCurrentSelectionForm':insert(This, ItemNum, Item);
insert(This, Argument1, Argument2) ->
    'ScrollCurrentSelectionForm':insert(This, Argument1, Argument2).

set(This, ItemNum, Item) when is_integer(ItemNum) ->
        'ScrollCurrentSelectionForm':set(This, ItemNum, Item);
set(This, Argument1, Argument2) ->
    'ScrollCurrentSelectionForm':set(This, Argument1, Argument2).

paint(This, Graphics) ->
        (fun(Target_N70525) -> (erlang:get({Target_N70525, '$class'})):process(Target_N70525, Graphics) end)(erlang:get({This, myFontProcessor})),
        'ScrollCurrentSelectionForm':paint(This, Graphics).

% throws Exception
paintItem(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        (fun(Target_N70648) -> (erlang:get({Target_N70648, '$class'})):paintXY(Target_N70648, Graphics, X, Y) end)(array:get(Index, erlang:get({This, selectedAnimationArray}))),
        'ScrollCurrentSelectionForm':paintItem(This, Graphics, Index, Item, X, Y);
paintItem(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollCurrentSelectionForm':paintItem(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
paintUnselectedItem(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        (fun(Target_N70927) -> (erlang:get({Target_N70927, '$class'})):paintXY(Target_N70927, Graphics, X, Y) end)(array:get(Index, erlang:get({This, unSelectedAnimationArray}))),
        'ScrollCurrentSelectionForm':paintUnselectedItem(This, Graphics, Index, Item, X, Y);
paintUnselectedItem(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollCurrentSelectionForm':paintUnselectedItem(This, Argument1, Argument2, Argument3, Argument4, Argument5).

