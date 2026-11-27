% Generated Code Do Not Modify
% package org.allbinary.graphics.form
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.item.ABCustomItem
% import org.allbinary.graphics.paint.NullPaintable
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker

-module('MultipleScrollSelectionHorizontalForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['ScrollSelectionForm']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ScrollSelectionForm', Function, Arguments).

init_fields(This) ->
    erlang:put({This, rectPaintable}, 'NullPaintable':getInstance()),
    erlang:put({This, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable}, 'ItemIndexPaintable':getInstance()),
    erlang:put({This, backgroundColor}, (fun(Target_N66501) -> (erlang:get({Target_N66501, '$class'})):intValue(Target_N66501) end)(erlang:get({'BasicColorFactory':getInstance(), 'TRANSPARENT_GREY'}))),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, logged}, false),
    erlang:put({This, fontHeight}, 0),
    ok.


% throws Exception
createForm(Title, Items, Rectangle, FormType, Border, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border) ->
        ScrollSelectionForm = 'MultipleScrollSelectionHorizontalForm':new(Title, Items, 'ItemPaintableFactory':getInstance(), Border, BackgroundBasicColor, ForegroundBasicColor),
        (erlang:get({ScrollSelectionForm, '$class'})):init(ScrollSelectionForm, Rectangle, FormType),
        ScrollSelectionForm;
createForm(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7) ->
    'ScrollSelectionForm':createForm(Argument1, Argument2, Argument3, Argument4, Argument5, Argument6, Argument7).

new(Title, Items, FormPaintableFactory, Border, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, FormPaintableFactory, Border, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, FormPaintableFactory, Border, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border) ->
        'ScrollSelectionForm':'$init'(This, Title, Items, FormPaintableFactory, Border, 3, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        case ('J2MEUtil':isJ2ME() orelse 'J2MEUtil':isHTML()) of
            true ->
            ok;
            false ->
            erlang:put({This, rectPaintable}, 'MultipleScrollSelectionFormRectPaintable':new(This))
        end.

fillRect(This, Graphics) ->
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, backgroundColor})),
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, erlang:get({This, x}), erlang:get({This, y}), (fun(Target_N67066) -> (erlang:get({Target_N67066, '$class'})):getWidth(Target_N67066) end)(erlang:get({This, rectangle})), (fun(Target_N67085) -> (erlang:get({Target_N67085, '$class'})):getHeight(Target_N67085) end)(erlang:get({This, rectangle}))).

% throws Exception
init(This, Rectangle, FormType) ->
        'ScrollSelectionForm':init(This, Rectangle, FormType),
        FormTypeFactory = 'FormTypeFactory':getInstance(),
        case (FormType =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) of
            true ->
            erlang:put({This, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable}, 'MultipleScrollSelectionFormHorizontalPaintable':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
            true ->
            erlang:put({This, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable}, 'MultipleScrollSelectionFormVerticalPaintable':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'NULL_FORM_TYPE'})) of
            true ->
            ok;
            false ->
            erlang:error({'Exception', erlang:get({FormTypeFactory, 'UNK'})})
        end
        end
        end.

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

% throws Exception
paintHorizontal(This, Graphics, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        erlang:put({local, ?MODULE, 'N67751', dx}, Dx),
        Dx2 = ((erlang:get({This, '$class'})):paintItem(This, Graphics, Index, Item, erlang:get({local, ?MODULE, 'N67751', dx}), Dy) + erlang:get({This, border})),
        (fun(Target_N67855) -> (erlang:get({Target_N67855, '$class'})):paint(Target_N67855, Graphics, Index, erlang:get({local, ?MODULE, 'N67751', dx}), Dy) end)(erlang:get({This, paintable})),
        erlang:put({local, ?MODULE, 'N67751', dx}, Dx2),
        erlang:get({local, ?MODULE, 'N67751', dx});
paintHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollSelectionForm':paintHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
paintVertical(This, Graphics, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):paintItem(This, Graphics, Index, Item, Dx, Dy),
        (fun(Target_N68146) -> (erlang:get({Target_N68146, '$class'})):paint(Target_N68146, Graphics, Index, Dx, Dy) end)(erlang:get({This, paintable})),
        Dx;
paintVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollSelectionForm':paintVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getStartIndex(This) ->
        (erlang:get({This, '$class'})):getSelectedIndex(This).

paint(This, Graphics) ->
        try
            (fun(Target_N68425) -> (erlang:get({Target_N68425, '$class'})):process(Target_N68425, Graphics) end)(erlang:get({This, myFontProcessor})),
            Start = (erlang:get({This, '$class'})):getStartIndex(This),
            Size = (erlang:get({This, '$class'})):size(This),
            erlang:put({local, ?MODULE, 'N68406', dx}, erlang:get({This, x})),
            Dy = erlang:get({This, y}),
            (fun(Target_N68616) -> (erlang:get({Target_N68616, '$class'})):paint(Target_N68616, Graphics) end)(erlang:get({This, rectPaintable})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getTitle(This), erlang:get({This, x}), (erlang:get({This, y}) - erlang:get({This, fontHeight})), 0),
            erlang:put({local, ?MODULE, 'N68406', item}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68406', item}, (erlang:get({This, '$class'})):get(This, Index)),
                case (erlang:get({local, ?MODULE, 'N68406', dx}) >= (fun(Target_N68812) -> (erlang:get({Target_N68812, '$class'})):getMaxX(Target_N68812) end)(erlang:get({This, rectangle}))) of
                    true ->
                    case erlang:get({This, logged}) of
                        true ->
                        ok;
                        false ->
                        erlang:put({This, logged}, true),
                        'PreLogUtil':put((fun(Target_N68900) -> (erlang:get({Target_N68900, '$class'})):toString(Target_N68900) end)((fun(Target_N68907) -> (erlang:get({Target_N68907, '$class'})):appendint(Target_N68907, trunc((fun(Target_N68943) -> (erlang:get({Target_N68943, '$class'})):getMaxX(Target_N68943) end)(erlang:get({This, rectangle})))) end)((fun(Target_N68914) -> (erlang:get({Target_N68914, '$class'})):append(Target_N68914, "painting beyond maxx: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}))
                    end;
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68406', dx}, (fun(Target_N69014) -> (erlang:get({Target_N69014, '$class'})):paint(Target_N69014, Graphics, Index, erlang:get({local, ?MODULE, 'N68406', item}), erlang:get({local, ?MODULE, 'N68406', dx}), Dy) end)(erlang:get({This, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable})))
            end, lists:seq(Start, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}))
        end.

