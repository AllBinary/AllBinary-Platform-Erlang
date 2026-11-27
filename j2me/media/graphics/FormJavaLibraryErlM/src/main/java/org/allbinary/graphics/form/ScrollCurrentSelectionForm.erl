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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.canvas.Processor
% import org.allbinary.graphics.GameRectangle
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.form.item.ABCustomItem

-module('ScrollCurrentSelectionForm').
-allbinary_package('org.allbinary.graphics.form').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['ScrollSelectionForm']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('ScrollSelectionForm', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, moveForSmallScreen, false),
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, processor}, 'Processor':getInstance()),
    erlang:put({This, preItemIndexDx}, 'ItemIndexDx':getInstance()),
    allbinary_java:init_field(This, dx, 0),
    allbinary_java:init_field(This, dy, 0),
    erlang:put({This, maxWidth}, 0),
    ok.


new(Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_integer(AdjustedExtraBorder), is_boolean(MoveForSmallScreen) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor),
    This.

'$init'(This, Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, MoveForSmallScreen, BackgroundBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined), (is_tuple(Items) orelse Items =:= undefined), is_integer(Border), is_integer(AdjustedExtraBorder), is_boolean(MoveForSmallScreen) ->
        'ScrollSelectionForm':'$init'(This, Title, Items, FormPaintableFactory, Border, AdjustedExtraBorder, BackgroundBasicColor, ForegroundBasicColor),
        init_fields(This),
        erlang:put({This, moveForSmallScreen}, MoveForSmallScreen).

% throws Exception
init(This, Rectangle, FormType) ->
        'ScrollSelectionForm':init(This, Rectangle, FormType),
        FormTypeFactory = 'FormTypeFactory':getInstance(),
        case (FormType =:= erlang:get({FormTypeFactory, 'TEMP_HORIZONTAL_FORM'})) of
            true ->
            erlang:put({This, processor}, 'TempHorizontalFormProcessor':new(This)),
            erlang:put({This, preItemIndexDx}, 'TempHorizontalItemIndexDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) of
            true ->
            erlang:put({This, processor}, 'HorizontalFormProcessor':new(This)),
            erlang:put({This, preItemIndexDx}, 'HorizontalItemIndexDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
            true ->
            erlang:put({This, processor}, 'VerticalFormProcessor':new(This)),
            erlang:put({This, preItemIndexDx}, 'VerticalItemIndexDx':new(This));
            false ->
            case (FormType =:= erlang:get({FormTypeFactory, 'NULL_FORM_TYPE'})) of
            true ->
            ok;
            false ->
            (fun(Target_N66671) -> (erlang:get({Target_N66671, '$class'})):putF(Target_N66671, erlang:get({FormTypeFactory, 'UNK'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'})) end)(erlang:get({This, logUtil}))
        end
        end
        end
        end,
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})).

updateMeasurement(This, Graphics) ->
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

processTempHorizontalForm(This) ->
        erlang:put({This, dx}, ((erlang:get({This, x}) - 30) + (((fun(Target_N67268) -> (erlang:get({Target_N67268, '$class'})):getWidth(Target_N67268) end)(erlang:get({This, rectangle})) bsr 1)))),
        erlang:put({This, dy}, erlang:get({This, y})).

processHorizontalForm(This) ->
        Size = (erlang:get({This, '$class'})):size(This),
        erlang:put({local, ?MODULE, 'N67337', totalWidth}, 0),
        erlang:put({local, ?MODULE, 'N67337', item}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67337', item}, (erlang:get({This, '$class'})):get(This, Index)),
            erlang:put({local, ?MODULE, 'N67337', totalWidth}, (erlang:get({local, ?MODULE, 'N67337', totalWidth}) + ((fun(Target_N67506) -> (erlang:get({Target_N67506, '$class'})):getMinimumWidth(Target_N67506) end)(erlang:get({local, ?MODULE, 'N67337', item})) + erlang:get({This, border}))))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, dx}, ((erlang:get({This, x}) + (((fun(Target_N67646) -> (erlang:get({Target_N67646, '$class'})):getWidth(Target_N67646) end)(erlang:get({This, rectangle})) bsr 1))) - ((erlang:get({local, ?MODULE, 'N67337', totalWidth}) bsr 1)))),
        erlang:put({This, dy}, (erlang:get({This, y}) + (((fun(Target_N67736) -> (erlang:get({Target_N67736, '$class'})):getHeight(Target_N67736) end)(erlang:get({This, rectangle})) bsr 1)))),
        case erlang:get({This, moveForSmallScreen}) of
            true ->
            MaxTitleHeight = 175,
            case (erlang:get({This, dy}) < MaxTitleHeight) of
                true ->
                erlang:put({This, dy}, MaxTitleHeight);
                false -> ok
            end;
            false -> ok
        end.

processVerticalForm(This) ->
        erlang:put({local, ?MODULE, 'N67894', totalHeight}, 0),
        Size = (erlang:get({This, '$class'})):size(This),
        erlang:put({local, ?MODULE, 'N67894', item2}, undefined),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N67894', item2}, (erlang:get({This, '$class'})):get(This, Index)),
            case (erlang:get({This, maxWidth}) < (fun(Target_N68062) -> (erlang:get({Target_N68062, '$class'})):getMinimumWidth(Target_N68062) end)(erlang:get({local, ?MODULE, 'N67894', item2}))) of
                true ->
                erlang:put({This, maxWidth}, (fun(Target_N68102) -> (erlang:get({Target_N68102, '$class'})):getMinimumWidth(Target_N68102) end)(erlang:get({local, ?MODULE, 'N67894', item2})));
                false -> ok
            end,
            erlang:put({local, ?MODULE, 'N67894', totalHeight}, (erlang:get({local, ?MODULE, 'N67894', totalHeight}) + ((fun(Target_N68142) -> (erlang:get({Target_N68142, '$class'})):getMinimumHeight(Target_N68142) end)(erlang:get({local, ?MODULE, 'N67894', item2})) + erlang:get({This, border}))))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, dx}, (allbinary_java:divide((((fun(Target_N68270) -> (erlang:get({Target_N68270, '$class'})):getWidth(Target_N68270) end)(erlang:get({This, rectangle})) - erlang:get({This, maxWidth}))), 2))),
        case ((erlang:get({This, '$class'})):size(This) > 0) of
            true ->
            erlang:put({This, dy}, (erlang:get({This, y}) + (allbinary_java:divide((((fun(Target_N68427) -> (erlang:get({Target_N68427, '$class'})):getHeight(Target_N68427) end)(erlang:get({This, rectangle})) - erlang:get({local, ?MODULE, 'N67894', totalHeight}))), 2)))),
            case erlang:get({This, moveForSmallScreen}) of
                true ->
                MaxTitleHeight = 175,
                case (erlang:get({This, dy}) < MaxTitleHeight) of
                    true ->
                    erlang:put({This, dy}, MaxTitleHeight);
                    false -> ok
                end;
                false -> ok
            end;
            false ->
            erlang:put({This, dy}, erlang:get({This, y}))
        end.

getXTempHorizontalForm(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        (erlang:get({This, '$class'})):getDiffX(This, Item);
getXTempHorizontalForm(This, Argument1, Argument2, Argument3, Argument4) ->
    'ScrollSelectionForm':getXTempHorizontalForm(This, Argument1, Argument2, Argument3, Argument4).

getXHorizontalForm(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        0;
getXHorizontalForm(This, Argument1, Argument2, Argument3, Argument4) ->
    'ScrollSelectionForm':getXHorizontalForm(This, Argument1, Argument2, Argument3, Argument4).

getXVerticalForm(This, Index, Item, Dx, Dy) when is_integer(Index), is_integer(Dx), is_integer(Dy) ->
        ((erlang:get({This, '$class'})):getDiffX(This, Item) + erlang:get({This, halfBorder}));
getXVerticalForm(This, Argument1, Argument2, Argument3, Argument4) ->
    'ScrollSelectionForm':getXVerticalForm(This, Argument1, Argument2, Argument3, Argument4).

getDiffX(This, Item) ->
        ((((erlang:get({This, maxWidth}) - (erlang:get({Item, '$class'})):getMinimumWidth(Item))) bsr 1)).

getDx(This) ->
        erlang:get({This, dx}).

getDy(This) ->
        erlang:get({This, dy}).

paint(This, Graphics) ->
        try
            (fun(Target_N69220) -> (erlang:get({Target_N69220, '$class'})):process(Target_N69220) end)(erlang:get({This, processor})),
            erlang:put({local, ?MODULE, 'N69201', delta}, 0),
            erlang:put({local, ?MODULE, 'N69201', deltaX}, (erlang:get({This, '$class'})):getDx(This)),
            erlang:put({local, ?MODULE, 'N69201', deltaY}, (erlang:get({This, '$class'})):getDy(This)),
            Size = (erlang:get({This, '$class'})):size(This),
            FormTypeFactory = 'FormTypeFactory':getInstance(),
            erlang:put({local, ?MODULE, 'N69201', item}, undefined),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N69201', item}, (erlang:get({This, '$class'})):get(This, Index)),
                DiffX = (fun(Target_N69511) -> (erlang:get({Target_N69511, '$class'})):getDx(Target_N69511, Index, erlang:get({local, ?MODULE, 'N69201', item}), erlang:get({This, dx}), erlang:get({This, dy})) end)(erlang:get({This, preItemIndexDx})),
                case (Index =:= (erlang:get({This, '$class'})):getSelectedIndex(This)) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69201', delta}, (erlang:get({This, '$class'})):paintItem(This, Graphics, Index, erlang:get({local, ?MODULE, 'N69201', item}), (erlang:get({local, ?MODULE, 'N69201', deltaX}) + DiffX), erlang:get({local, ?MODULE, 'N69201', deltaY}))),
                    (fun(Target_N69864) -> (erlang:get({Target_N69864, '$class'})):paint(Target_N69864, Graphics, Index, (erlang:get({local, ?MODULE, 'N69201', deltaX}) + DiffX), erlang:get({local, ?MODULE, 'N69201', deltaY})) end)(erlang:get({This, paintable}));
                    false ->
                    erlang:put({local, ?MODULE, 'N69201', delta}, (erlang:get({This, '$class'})):paintUnselectedItem(This, Graphics, Index, erlang:get({local, ?MODULE, 'N69201', item}), (erlang:get({local, ?MODULE, 'N69201', deltaX}) + DiffX), erlang:get({local, ?MODULE, 'N69201', deltaY}))),
                    (fun(Target_N69702) -> (erlang:get({Target_N69702, '$class'})):paint(Target_N69702, Graphics, Index, (erlang:get({local, ?MODULE, 'N69201', deltaX}) + DiffX), erlang:get({local, ?MODULE, 'N69201', deltaY})) end)(erlang:get({This, paintable}))
                end,
                case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'TEMP_HORIZONTAL_FORM'})) of
                    true ->
                    ok;
                    false ->
                    case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'HORIZONTAL_FORM'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69201', deltaX}, erlang:get({local, ?MODULE, 'N69201', delta}));
                    false ->
                    case (erlang:get({This, formType}) =:= erlang:get({FormTypeFactory, 'VERTICAL_CENTER_FORM'})) of
                    true ->
                    erlang:put({local, ?MODULE, 'N69201', deltaY}, erlang:get({local, ?MODULE, 'N69201', delta}));
                    false ->
                    erlang:error({'Exception', erlang:get({FormTypeFactory, 'UNK'})})
                end
                end
                end
            end, lists:seq(0, Size - 1))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N70233) -> (erlang:get({Target_N70233, '$class'})):put(Target_N70233, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, canvasStrings}), 'PAINT'}), E) end)(erlang:get({This, logUtil}))
        end.

