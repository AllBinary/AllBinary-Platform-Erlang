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
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.GPoint
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.math.RectangleCollisionUtil
% import org.allbinary.string.CommonLabels
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings

-module('ScrollSelectionForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['PaintableForm']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('PaintableForm', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'NULL_SCROLL_SELECTION_FORM'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    erlang:put({?MODULE, 'INSIDE_FORM'}, " inside form"),
    erlang:put({?MODULE, 'IS_IN_FORM'}, "isInForm"),
    erlang:put({?MODULE, 'GET_SELECTED_INDEX'}, "getSelectedIndexForPoint"),
    ok.

init_fields(This) ->
    erlang:put({This, rectangleCollisionUtil}, 'RectangleCollisionUtil':getInstance()),
    allbinary_java:init_field(This, border, 0),
    allbinary_java:init_field(This, halfBorder, 0),
    allbinary_java:init_field(This, buttonBasicColor, undefined),
    erlang:put({This, scrollSelectionFormFormTypeItemIndexPaintable}, 'ItemIndexPaintable':getInstance()),
    erlang:put({This, formTypeItemIndexDx}, 'ItemIndexDx':getInstance()),
    erlang:put({This, paintable}, 'ItemPaintableFactory':getInstance()),
    allbinary_java:init_field(This, adjustedExtraBorder, 0),
    ok.


createForm(Title, Items, FormPaintableFactory, Border, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border) ->
        try
        try
            case (FormPaintableFactory =:= 'ItemPaintableFactory':getInstance()) of
                true ->
                throw({'$return', 'ScrollSelectionForm':new(Title, Items, FormPaintableFactory, Border, (-3), BackgroundBasicColor, ForegroundBasicColor)});
                false ->
                erlang:put({local, ?MODULE, 'N66011', commonStrings}, 'CommonStrings':getInstance()),
                erlang:put({local, ?MODULE, 'N66011', logUtil}, 'LogUtil':getInstance()),
                (fun(Target_N66171) -> (erlang:get({Target_N66171, '$class'})):putF(Target_N66171, erlang:get({erlang:get({local, ?MODULE, 'N66011', commonStrings}), 'EXCEPTION'}), erlang:get({local, ?MODULE, 'N66011', logUtil}), erlang:get({erlang:get({local, ?MODULE, 'N66011', commonStrings}), 'EXCEPTION'})) end)(erlang:get({local, ?MODULE, 'N66011', logUtil})),
                throw({'$return', 'PaintableForm':getNullPaintableForm()})
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            erlang:put({local, ?MODULE, 'N66011', commonStrings}, 'CommonStrings':getInstance()),
            erlang:put({local, ?MODULE, 'N66011', logUtil}, 'LogUtil':getInstance()),
            (fun(Target_N66456) -> (erlang:get({Target_N66456, '$class'})):put(Target_N66456, erlang:get({erlang:get({local, ?MODULE, 'N66011', commonStrings}), 'EXCEPTION'}), erlang:get({local, ?MODULE, 'N66011', logUtil}), erlang:get({erlang:get({local, ?MODULE, 'N66011', commonStrings}), 'EXCEPTION'}), E) end)(erlang:get({local, ?MODULE, 'N66011', logUtil})),
            throw({'$return', 'PaintableForm':getNullPaintableForm()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
createForm(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6) ->
    'PaintableForm':createForm(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6).

getNullScrollSelectionForm() ->
        case (erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM'), 'ScrollSelectionForm':createForm(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), array:new(0, {default, undefined}), 'ItemPaintableFactory':getInstance(), 0, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_FORM')).

getNullScrollSelectionFormHorizontal() ->
        case (erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM')) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM'), 'ScrollSelectionForm':createForm(erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), array:new(0, {default, undefined}), 'ItemPaintableFactory':getInstance(), 0, erlang:get({'BasicColorFactory':getInstance(), 'BLACK'}), erlang:get({'BasicColorFactory':getInstance(), 'WHITE'})));
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'NULL_SCROLL_SELECTION_HORIZONTAL_FORM')).

new(Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_integer(AdjustedExtraBorder) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_integer(AdjustedExtraBorder) ->
        'PaintableForm':'$init'(This, Title, Items, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        erlang:put({This, adjustedExtraBorder}, AdjustedExtraBorder),
        erlang:put({This, buttonBasicColor}, ForegroundBasicColor),
        erlang:put({This, border}, Border),
        erlang:put({This, halfBorder}, ((Border bsr 1))),
        erlang:put({This, paintable}, (erlang:get({FormPaintableFactory, '$class'})):getInstanceItemPaintable(FormPaintableFactory, This)).

% throws Exception
init(This, Rectangle, FormType) ->
        'PaintableForm':init(This, Rectangle, FormType),
        FormTypeFactory = 'FormTypeFactory':getInstance(),
        case (FormType =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) of
            true ->
            erlang:put({This, scrollSelectionFormFormTypeItemIndexPaintable}, 'ScrollSelectionFormHorizontalPaintable':new(This)),
            erlang:put({This, formTypeItemIndexDx}, 'ScrollSelectionFormHorizontalDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
            true ->
            erlang:put({This, scrollSelectionFormFormTypeItemIndexPaintable}, 'ScrollSelectionFormVerticalPaintable':new(This)),
            erlang:put({This, formTypeItemIndexDx}, 'ScrollSelectionFormVericalDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'TEMP_HORIZONTAL_FORM'})) of
            true ->
            erlang:put({This, scrollSelectionFormFormTypeItemIndexPaintable}, 'ScrollSelectionFormTempHorizontalPaintable':new(This)),
            erlang:put({This, formTypeItemIndexDx}, 'ScrollSelectionFormTempHorizontalDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'NULL_FORM_TYPE'})) of
            true ->
            ok;
            false ->
            erlang:error({'Exception', erlang:get({FormTypeFactory, 'UNK'})})
        end
        end
        end
        end.

paintItemHorizontal(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        Width = (erlang:get({Item, '$class'})):getMinimumWidth(Item),
        ((X + Width) + erlang:get({This, border}));
paintItemHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PaintableForm':paintItemHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5).

paintItemVertical(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        Height = (erlang:get({Item, '$class'})):getMinimumHeight(Item),
        ((Y + Height) + erlang:get({This, border}));
paintItemVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PaintableForm':paintItemVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5).

paintItemTempHorizontal(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        0;
paintItemTempHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PaintableForm':paintItemTempHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getSelectedIndexForPointHorizontalDx(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (Dx - erlang:get({This, halfBorder}));
getSelectedIndexForPointHorizontalDx(This, Argument1, Argument2, Argument3, Argument4) ->
    'PaintableForm':getSelectedIndexForPointHorizontalDx(This, Argument1, Argument2, Argument3, Argument4).

getSelectedIndexForPointVerticalDx(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (Dx + (erlang:get({This, '$class'})):getDiffX(This, Item));
getSelectedIndexForPointVerticalDx(This, Argument1, Argument2, Argument3, Argument4) ->
    'PaintableForm':getSelectedIndexForPointVerticalDx(This, Argument1, Argument2, Argument3, Argument4).

getSelectedIndexForPointTempHorizontalDx(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (Dx + (erlang:get({This, '$class'})):getDiffX(This, Item));
getSelectedIndexForPointTempHorizontalDx(This, Argument1, Argument2, Argument3, Argument4) ->
    'PaintableForm':getSelectedIndexForPointTempHorizontalDx(This, Argument1, Argument2, Argument3, Argument4).

append(This, Item) ->
        'PaintableForm':append(This, Item).

% throws Exception
getSelectedItem(This, Point) ->
        try
        Index = (erlang:get({This, '$class'})):getSelectedIndexForPoint(This, Point),
        case (Index =/= (-1)) of
            true ->
            throw({'$return', (erlang:get({This, '$class'})):get(This, Index)});
            false ->
            throw({'$return', 'ABCustomItem':getNullInstance()})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
getItemIndex(This, Item) ->
        try
        erlang:put({local, ?MODULE, 'N70149', nextItem}, undefined),
        Size = (erlang:get({This, '$class'})):size(This),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70149', nextItem}, (erlang:get({This, '$class'})):get(This, Index)),
            case (erlang:get({local, ?MODULE, 'N70149', nextItem}) =:= Item) of
                true ->
                throw({'$return', Index});
                false -> ok
            end
        end, lists:seq(0, Size - 1)),
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

getStartIndex(This) ->
        0.

% throws Exception
getSelectedIndexForPoint(This, Point) ->
        try
        Start = (erlang:get({This, '$class'})):getStartIndex(This),
        Size = (erlang:get({This, '$class'})):size(This),
        erlang:put({local, ?MODULE, 'N70539', dx}, (erlang:get({This, '$class'})):getDx(This)),
        erlang:put({local, ?MODULE, 'N70539', dy}, (erlang:get({This, '$class'})):getDy(This)),
        FormTypeFactory = 'FormTypeFactory':getInstance(),
        CommonLabels = 'CommonLabels':getInstance(),
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'START_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Start),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'TOTAL_LABEL'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Size),
        (fun(Target_N71033) -> (erlang:get({Target_N71033, '$class'})):putF(Target_N71033, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'GET_SELECTED_INDEX'))) end)(erlang:get({This, logUtil})),
        erlang:put({local, ?MODULE, 'N70539', item}, undefined),
        erlang:put({local, ?MODULE, 'N70539', width}, 0),
        erlang:put({local, ?MODULE, 'N70539', height}, 0),
        erlang:put({local, ?MODULE, 'N70539', diffX}, 0),
        try lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N70539', item}, (erlang:get({This, '$class'})):get(This, Index)),
            erlang:put({local, ?MODULE, 'N70539', width}, (fun(Target_N71249) -> (erlang:get({Target_N71249, '$class'})):getMinimumWidth(Target_N71249) end)(erlang:get({local, ?MODULE, 'N70539', item}))),
            erlang:put({local, ?MODULE, 'N70539', height}, (fun(Target_N71282) -> (erlang:get({Target_N71282, '$class'})):getMinimumHeight(Target_N71282) end)(erlang:get({local, ?MODULE, 'N70539', item}))),
            erlang:put({local, ?MODULE, 'N70539', diffX}, (fun(Target_N71315) -> (erlang:get({Target_N71315, '$class'})):getDx(Target_N71315, Index, erlang:get({local, ?MODULE, 'N70539', item}), erlang:get({local, ?MODULE, 'N70539', dx}), erlang:get({local, ?MODULE, 'N70539', dy})) end)(erlang:get({This, formTypeItemIndexDx}))),
            case (fun(Target_N71378) -> (erlang:get({Target_N71378, '$class'})):isInside(Target_N71378, erlang:get({local, ?MODULE, 'N70539', diffX}), (erlang:get({local, ?MODULE, 'N70539', dy}) - erlang:get({This, halfBorder})), ((erlang:get({local, ?MODULE, 'N70539', diffX}) + erlang:get({local, ?MODULE, 'N70539', width})) + erlang:get({This, border})), (((erlang:get({local, ?MODULE, 'N70539', dy}) + erlang:get({local, ?MODULE, 'N70539', height})) + erlang:get({This, halfBorder})) + 1), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, rectangleCollisionUtil})) of
                true ->
                (erlang:get({StringBuffer, '$class'})):delete(StringBuffer, 0, (erlang:get({StringBuffer, '$class'})):length(StringBuffer)),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'ITEM_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, (fun(Target_N71654) -> (erlang:get({Target_N71654, '$class'})):getLabel(Target_N71654) end)(erlang:get({local, ?MODULE, 'N70539', item}))),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({'CommonSeps':getInstance(), 'SPACE'})),
                (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonLabels, 'INDEX_LABEL'})),
                (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, Index),
                (fun(Target_N71793) -> (erlang:get({Target_N71793, '$class'})):putF(Target_N71793, (erlang:get({StringBuffer, '$class'})):toString(StringBuffer), This, erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'GET_SELECTED_INDEX'))) end)(erlang:get({This, logUtil})),
                throw({'$return', Index});
                false -> ok
            end,
            case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) of
                true ->
                erlang:put({local, ?MODULE, 'N70539', dx}, ((erlang:get({local, ?MODULE, 'N70539', dx}) + erlang:get({local, ?MODULE, 'N70539', width})) + erlang:get({This, border}))),
                case (erlang:get({local, ?MODULE, 'N70539', dx}) > (fun(Target_N72203) -> (erlang:get({Target_N72203, '$class'})):getMaxX(Target_N72203) end)(erlang:get({This, rectangle}))) of
                    true ->
                    throw('$break');
                    false -> ok
                end;
                false ->
                case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
                true ->
                erlang:put({local, ?MODULE, 'N70539', dy}, ((erlang:get({local, ?MODULE, 'N70539', dy}) + erlang:get({local, ?MODULE, 'N70539', height})) + erlang:get({This, border}))),
                case (erlang:get({local, ?MODULE, 'N70539', dy}) > (fun(Target_N72095) -> (erlang:get({Target_N72095, '$class'})):getMaxY(Target_N72095) end)(erlang:get({This, rectangle}))) of
                    true ->
                    throw('$break');
                    false -> ok
                end;
                false ->
                case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'NULL_FORM_TYPE'})) of
                true ->
                ok;
                false ->
                erlang:error({'Exception', erlang:get({FormTypeFactory, 'UNK'})})
            end
            end
            end
        end, lists:seq(Start, Size - 1)) catch throw:'$break' -> ok end,
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
processInputKey(This, GameKeyCode) when is_integer(GameKeyCode) ->
        try
        FormTypeFactory = 'FormTypeFactory':getInstance(),
        case ((erlang:get({This, '$class'})):size(This) =:= 0) of
            true ->
            throw({'$return', (-1)});
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N72380', index}, (erlang:get({This, '$class'})):getSelectedIndex(This)),
        case ((erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) orelse (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'TEMP_HORIZONTAL_FORM'}))) of
            true ->
            case (GameKeyCode =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72380', index}, erlang:get({local, ?MODULE, 'N72380', index}) + 1);
                false ->
                case (GameKeyCode =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72380', index}, erlang:get({local, ?MODULE, 'N72380', index}) - 1);
                false -> ok
            end
            end;
            false ->
            case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
            true ->
            case (GameKeyCode =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'DOWN'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72380', index}, erlang:get({local, ?MODULE, 'N72380', index}) + 1);
                false ->
                case (GameKeyCode =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'UP'))) of
                true ->
                erlang:put({local, ?MODULE, 'N72380', index}, erlang:get({local, ?MODULE, 'N72380', index}) - 1);
                false -> ok
            end
            end;
            false ->
            case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'NULL_FORM_TYPE'})) of
            true ->
            ok;
            false ->
            erlang:error({'Exception', erlang:get({FormTypeFactory, 'UNK'})})
        end
        end
        end,
        Max = ((erlang:get({This, '$class'})):size(This) - 1),
        case (erlang:get({local, ?MODULE, 'N72380', index}) < 0) of
            true ->
            (erlang:get({This, '$class'})):setSelectedIndex(This, 0);
            false ->
            case (erlang:get({local, ?MODULE, 'N72380', index}) > Max) of
            true ->
            (erlang:get({This, '$class'})):setSelectedIndex(This, Max);
            false ->
            (erlang:get({This, '$class'})):setSelectedIndex(This, erlang:get({local, ?MODULE, 'N72380', index}))
        end
        end,
        (-1)
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
processInputKey(This, Argument1) ->
    'PaintableForm':processInputKey(This, Argument1).

isInForm(This, Point) ->
        try
        case (fun(Target_N73227) -> (erlang:get({Target_N73227, '$class'})):isInside(Target_N73227, erlang:get({This, x}), (erlang:get({This, y}) - erlang:get({This, halfBorder})), ((fun(Target_N73289) -> (erlang:get({Target_N73289, '$class'})):getMaxX(Target_N73289) end)(erlang:get({This, rectangle})) + erlang:get({This, border})), ((fun(Target_N73324) -> (erlang:get({Target_N73324, '$class'})):getMaxY(Target_N73324) end)(erlang:get({This, rectangle})) + erlang:get({This, border})), (erlang:get({Point, '$class'})):getX(Point), (erlang:get({Point, '$class'})):getY(Point)) end)(erlang:get({This, rectangleCollisionUtil})) of
            true ->
            (fun(Target_N73397) -> (erlang:get({Target_N73397, '$class'})):putF(Target_N73397, (fun(Target_N73417) -> (erlang:get({Target_N73417, '$class'})):toString(Target_N73417) end)((fun(Target_N73424) -> (erlang:get({Target_N73424, '$class'})):append(Target_N73424, erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'INSIDE_FORM'))) end)((fun(Target_N73431) -> (erlang:get({Target_N73431, '$class'})):append(Target_N73431, (fun(Target_N73452) -> (erlang:get({Target_N73452, '$class'})):toString(Target_N73452, Point) end)('StringUtil':getInstance())) end)('StringMaker':new()))), This, erlang:get(allbinary_java:static_key('ScrollSelectionForm', 'IS_IN_FORM'))) end)(erlang:get({This, logUtil})),
            throw({'$return', true});
            false -> ok
        end,
        false
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

% throws Exception
paintItem(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        (erlang:get({Item, '$class'})):paintXY(Item, Graphics, X, Y),
        Width = (erlang:get({Item, '$class'})):getMinimumWidth(Item),
        Height = (erlang:get({Item, '$class'})):getMinimumHeight(Item),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N73767) -> (erlang:get({Target_N73767, '$class'})):intValue(Target_N73767) end)((erlang:get({This, '$class'})):getButtonBasicColor(This))),
        AdjustedBorder = 3,
        (erlang:get({Graphics, '$class'})):drawRect(Graphics, ((X - erlang:get({This, halfBorder})) - AdjustedBorder), ((Y - erlang:get({This, halfBorder})) - AdjustedBorder), ((Width + erlang:get({This, border})) + erlang:get({This, adjustedExtraBorder})), ((Height + erlang:get({This, border})) + erlang:get({This, adjustedExtraBorder}))),
        (fun(Target_N74011) -> (erlang:get({Target_N74011, '$class'})):paint(Target_N74011, Graphics, Index, Item, X, Y) end)(erlang:get({This, scrollSelectionFormFormTypeItemIndexPaintable}));
paintItem(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PaintableForm':paintItem(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
paintUnselectedItem(This, Graphics, Index, Item, X, Y) when is_integer(Index), is_integer(X), is_integer(Y) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, (fun(Target_N74242) -> (erlang:get({Target_N74242, '$class'})):intValue(Target_N74242) end)((erlang:get({This, '$class'})):getButtonBasicColor(This))),
        (erlang:get({Item, '$class'})):paintUnselected(Item, Graphics, X, Y),
        (fun(Target_N74318) -> (erlang:get({Target_N74318, '$class'})):paint(Target_N74318, Graphics, Index, Item, X, Y) end)(erlang:get({This, scrollSelectionFormFormTypeItemIndexPaintable}));
paintUnselectedItem(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'PaintableForm':paintUnselectedItem(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getDiffX(This, Item) ->
        0.

getDx(This) ->
        erlang:get({This, x}).

getDy(This) ->
        erlang:get({This, y}).

setButtonBasicColor(This, ButtonBasicColor) ->
        erlang:put({This, buttonBasicColor}, ButtonBasicColor).

getButtonBasicColor(This) ->
        erlang:get({This, buttonBasicColor}).

