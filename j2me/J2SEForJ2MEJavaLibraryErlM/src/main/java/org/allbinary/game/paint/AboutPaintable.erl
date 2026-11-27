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
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.displayable.CanvasStrings
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.Paintable

-module('AboutPaintable').
-allbinary_package('org.allbinary.game.paint').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['Paintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, 'ABOUT'}, erlang:get({'CanvasStrings':getInstance(), 'ABOUT'})),
    allbinary_java:init_field(This, info, undefined),
    allbinary_java:init_field(This, developers, undefined),
    erlang:put({This, paintableArray}, array:from_list([This])),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    allbinary_java:init_field(This, charHeight, 0),
    allbinary_java:init_field(This, aboutBeginWidth, 0),
    allbinary_java:init_field(This, infoBeginWidth, undefined),
    allbinary_java:init_field(This, developersBeginWidth, undefined),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.


getInstance(Info, Developers) when (is_tuple(Info) orelse Info =:= undefined), (is_tuple(Developers) orelse Developers =:= undefined) ->
        'AboutPaintable':new(Info, Developers);
getInstance(Argument1, Argument2) ->
    'Paintable':getInstance(Argument1, Argument2).

new(Info, Developers) when (is_tuple(Info) orelse Info =:= undefined), (is_tuple(Developers) orelse Developers =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Info, Developers),
    This.

'$init'(This, Info, Developers) when (is_tuple(Info) orelse Info =:= undefined), (is_tuple(Developers) orelse Developers =:= undefined) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, info}, Info),
        erlang:put({This, infoBeginWidth}, array:new(array:size(erlang:get({This, info})), {default, 0})),
        erlang:put({This, developers}, Developers),
        erlang:put({This, developersBeginWidth}, array:new(array:size(erlang:get({This, developers})), {default, 0})).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, aboutBeginWidth}, (((erlang:get({Font, '$class'})):stringWidth(Font, erlang:get({This, 'ABOUT'})) bsr 1))),
        InfoSize = array:size(erlang:get({This, info})),
        lists:foreach(fun(Index) ->
            erlang:put({This, infoBeginWidth}, array:set(Index, (((erlang:get({Font, '$class'})):stringWidth(Font, array:get(Index, erlang:get({This, info}))) bsr 1)), erlang:get({This, infoBeginWidth})))
        end, lists:seq(0, InfoSize - 1)),
        Size = array:size(erlang:get({This, developers})),
        lists:foreach(fun(Index) ->
            erlang:put({This, developersBeginWidth}, array:set(Index, (((erlang:get({Font, '$class'})):stringWidth(Font, array:get(Index, erlang:get({This, developers}))) bsr 1)), erlang:get({This, developersBeginWidth})))
        end, lists:seq(0, Size - 1)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

getPaintableArrayInstance(This) ->
        erlang:get({This, paintableArray}).

paint(This, Graphics) ->
        (fun(Target_N67383) -> (erlang:get({Target_N67383, '$class'})):process(Target_N67383, Graphics) end)(erlang:get({This, myFontProcessor})),
        HalfWidth = (fun(Target_N67432) -> (erlang:get({Target_N67432, '$class'})):getLastHalfWidth(Target_N67432) end)(erlang:get({This, displayInfoSingleton})),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'ABOUT'}), (HalfWidth - erlang:get({This, aboutBeginWidth})), (2 * erlang:get({This, charHeight})), erlang:get({This, anchor})),
        InfoSize = array:size(erlang:get({This, info})),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, info})), (HalfWidth - array:get(Index, erlang:get({This, infoBeginWidth}))), (((4 + Index)) * erlang:get({This, charHeight})), erlang:get({This, anchor}))
        end, lists:seq(0, InfoSize - 1)),
        Size = array:size(erlang:get({This, developers})),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, developers})), (HalfWidth - array:get(Index, erlang:get({This, developersBeginWidth}))), ((((5 + InfoSize) + Index)) * erlang:get({This, charHeight})), erlang:get({This, anchor}))
        end, lists:seq(0, Size - 1)).

