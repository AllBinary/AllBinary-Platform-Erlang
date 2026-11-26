% Generated Code Do Not Modify
% package org.allbinary.graphics.form
% import javax.microedition.lcdui.Font
% import javax.microedition.lcdui.Graphics
% import org.allbinary.J2MEUtil
% import org.allbinary.graphics.Rectangle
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
    erlang:put({This, backgroundColor}, (fun(Target_N66498) -> (erlang:get({Target_N66498, '$class'})):intValue(Target_N66498) end)(erlang:get({'BasicColorFactory':getInstance(), 'TRANSPARENT_GREY'}))),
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
        (erlang:get({Graphics, '$class'})):fillRect(Graphics, erlang:get({This, x}), erlang:get({This, y}), (fun(Target_N67063) -> (erlang:get({Target_N67063, '$class'})):getWidth(Target_N67063) end)(erlang:get({This, rectangle})), (fun(Target_N67082) -> (erlang:get({Target_N67082, '$class'})):getHeight(Target_N67082) end)(erlang:get({This, rectangle}))).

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
        erlang:put({local, ?MODULE, 'N67746', dx}, Dx),
        Dx2 = ((erlang:get({This, '$class'})):paintItem(This, Graphics, Index, Item, erlang:get({local, ?MODULE, 'N67746', dx}), Dy) + erlang:get({This, border})),
        (fun(Target_N67850) -> (erlang:get({Target_N67850, '$class'})):paint(Target_N67850, Graphics, Index, erlang:get({local, ?MODULE, 'N67746', dx}), Dy) end)(erlang:get({This, paintable})),
        erlang:put({local, ?MODULE, 'N67746', dx}, Dx2),
        erlang:get({local, ?MODULE, 'N67746', dx});
paintHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollSelectionForm':paintHorizontal(This, Argument1, Argument2, Argument3, Argument4, Argument5).

% throws Exception
paintVertical(This, Graphics, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):paintItem(This, Graphics, Index, Item, Dx, Dy),
        (fun(Target_N68141) -> (erlang:get({Target_N68141, '$class'})):paint(Target_N68141, Graphics, Index, Dx, Dy) end)(erlang:get({This, paintable})),
        Dx;
paintVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5) ->
    'ScrollSelectionForm':paintVertical(This, Argument1, Argument2, Argument3, Argument4, Argument5).

getStartIndex(This) ->
        (erlang:get({This, '$class'})):getSelectedIndex(This).

paint(This, Graphics) ->
        try
            (fun(Target_N68420) -> (erlang:get({Target_N68420, '$class'})):process(Target_N68420, Graphics) end)(erlang:get({This, myFontProcessor})),
            Start = (erlang:get({This, '$class'})):getStartIndex(This),
            Size = (erlang:get({This, '$class'})):size(This),
            erlang:put({local, ?MODULE, 'N68401', dx}, erlang:get({This, x})),
            Dy = erlang:get({This, y}),
            (fun(Target_N68611) -> (erlang:get({Target_N68611, '$class'})):paint(Target_N68611, Graphics) end)(erlang:get({This, rectPaintable})),
            (erlang:get({Graphics, '$class'})):drawString(Graphics, (erlang:get({This, '$class'})):getTitle(This), erlang:get({This, x}), (erlang:get({This, y}) - erlang:get({This, fontHeight})), 0),
            erlang:put({local, ?MODULE, 'N68401', item}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N68401', item}, (erlang:get({This, '$class'})):get(This, Index)),
                case (erlang:get({local, ?MODULE, 'N68401', dx}) >= (fun(Target_N68807) -> (erlang:get({Target_N68807, '$class'})):getMaxX(Target_N68807) end)(erlang:get({This, rectangle}))) of
                    true ->
                    case erlang:get({This, logged}) of
                        true ->
                        ok;
                        false ->
                        erlang:put({This, logged}, true),
                        'PreLogUtil':put((fun(Target_N68895) -> (erlang:get({Target_N68895, '$class'})):toString(Target_N68895) end)((fun(Target_N68902) -> (erlang:get({Target_N68902, '$class'})):appendint(Target_N68902, trunc((fun(Target_N68938) -> (erlang:get({Target_N68938, '$class'})):getMaxX(Target_N68938) end)(erlang:get({This, rectangle})))) end)((fun(Target_N68909) -> (erlang:get({Target_N68909, '$class'})):append(Target_N68909, "painting beyond maxx: ") end)('StringMaker':new()))), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}))
                    end;
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N68401', dx}, (fun(Target_N69009) -> (erlang:get({Target_N69009, '$class'})):paint(Target_N69009, Graphics, Index, erlang:get({local, ?MODULE, 'N68401', item}), erlang:get({local, ?MODULE, 'N68401', dx}), Dy) end)(erlang:get({This, multipleScrollSelectionHorizontalFormTypeItemIndexPaintable})))
            end, lists:seq(Start, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':put(erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}))
        end.

