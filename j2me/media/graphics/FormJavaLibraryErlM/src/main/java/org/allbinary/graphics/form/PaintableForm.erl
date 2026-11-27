% Generated Code Do Not Modify
% package org.allbinary.graphics.form
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.RectangleFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.string.StringUtil

-module('PaintableForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['ABCustomForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ABCustomForm', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_PAINTABLE_FORM'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, canvasStrings}, 'CanvasStrings':getInstance()),
    erlang:put({This, rectangle}, erlang:get(allbinary_java:static_key('RectangleFactory', 'SINGLETON'))),
    allbinary_java:init_field(This, x, 0),
    allbinary_java:init_field(This, y, 0),
    erlang:put({This, formType}, erlang:get({'FormTypeFactory':getInstance(), 'NULL_FORM_TYPE'})),
    ok.


getNullPaintableForm() ->
        case (erlang:get(allbinary_java:static_key('PaintableForm', 'NULL_PAINTABLE_FORM')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('PaintableForm', 'NULL_PAINTABLE_FORM'), 'PaintableForm':new(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), array:new(0, {default, undefined}), erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('PaintableForm', 'NULL_PAINTABLE_FORM')).

new(Title, Items, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined) ->
        'ABCustomForm':'$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        (erlang:get({This, '$class'})):setSelectedIndex(This, 0).

% throws Exception
init(This, Rectangle, FormType) ->
        erlang:put({This, rectangle}, Rectangle),
        Point = (fun(Target_N66610) -> (erlang:get({Target_N66610, '$class'})):getPoint(Target_N66610) end)(erlang:get({This, rectangle})),
        erlang:put({This, x}, (erlang:get({Point, '$class'})):getX(Point)),
        erlang:put({This, y}, (erlang:get({Point, '$class'})):getY(Point)),
        erlang:put({This, formType}, FormType).

getWidth(This) ->
        (fun(Target_N66836) -> (erlang:get({Target_N66836, '$class'})):getWidth(Target_N66836) end)(erlang:get({This, rectangle})).

