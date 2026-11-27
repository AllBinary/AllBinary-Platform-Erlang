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
% package org.allbinary.game.displayable.canvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.canvas.GameStatisticsFactory
% import org.allbinary.graphics.color.BasicColorFactory
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.paint.InitUpdatePaintable

-module('GamePerformanceInitUpdatePaintable').
-allbinary_package('org.allbinary.game.displayable.canvas').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['InitUpdatePaintable']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('InitUpdatePaintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, halfHeight}, (fun(Target_N65889) -> (erlang:get({Target_N65889, '$class'})):getLastHalfHeight(Target_N65889) end)('DisplayInfoSingleton':getInstance())),
    erlang:put({This, yArray}, array:from_list([(erlang:get({This, halfHeight}) + 30), (erlang:get({This, halfHeight}) + 30), ((erlang:get({This, halfHeight}) + 30) + 15), ((erlang:get({This, halfHeight}) + 30) + 15), ((erlang:get({This, halfHeight}) + 30) + 30), ((erlang:get({This, halfHeight}) + 30) + 30), ((erlang:get({This, halfHeight}) + 30) + 45), ((erlang:get({This, halfHeight}) + 30) + 45)])),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, baseRefreshHelperCharArray}, array:new(0, {default, array:new(0, {default, 0})})),
    allbinary_java:init_field(This, defaultStringWidth, 0),
    erlang:put({This, 'RED'}, (fun(Target_N66657) -> (erlang:get({Target_N66657, '$class'})):intValue(Target_N66657) end)(erlang:get({'BasicColorFactory':getInstance(), 'RED'}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'InitUpdatePaintable':'$init'(This),
    init_fields(This).


updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, defaultStringWidth}, 'MyFontProcessor':defaultStringWidth(Font, 2)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

init(This) ->
        ok.

update(This) ->
        erlang:put({This, baseRefreshHelperCharArray}, (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):to2DCharArray(Target_N66580) end)('GameStatisticsFactory':getInstance())).

paint(This, Graphics) ->
        (fun(Target_N66711) -> (erlang:get({Target_N66711, '$class'})):process(Target_N66711, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({Graphics, '$class'})):setColor(Graphics, erlang:get({This, 'RED'})),
        erlang:put({local, ?MODULE, 'N66700', charArray}, undefined),
        erlang:put({local, ?MODULE, 'N66700', charArray2}, undefined),
        erlang:put({local, ?MODULE, 'N66700', size2}, 0),
        erlang:put({local, ?MODULE, 'N66700', size3}, 0),
        Size = (array:size(erlang:get({This, baseRefreshHelperCharArray})) - 2),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66700', charArray}, array:get(Index, erlang:get({This, baseRefreshHelperCharArray}))),
            erlang:put({local, ?MODULE, 'N66700', charArray2}, array:get((Index + 1), erlang:get({This, baseRefreshHelperCharArray}))),
            erlang:put({local, ?MODULE, 'N66700', size2}, array:size(erlang:get({local, ?MODULE, 'N66700', charArray}))),
            erlang:put({local, ?MODULE, 'N66700', size3}, array:size(erlang:get({local, ?MODULE, 'N66700', charArray2}))),
            (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({local, ?MODULE, 'N66700', charArray}), 0, erlang:get({local, ?MODULE, 'N66700', size2}), 0, array:get(Index, erlang:get({This, yArray})), 0),
            (erlang:get({Graphics, '$class'})):drawChars(Graphics, erlang:get({local, ?MODULE, 'N66700', charArray2}), 0, erlang:get({local, ?MODULE, 'N66700', size3}), (erlang:get({local, ?MODULE, 'N66700', size2}) * erlang:get({This, defaultStringWidth})), array:get((Index + 1), erlang:get({This, yArray})), 0)
        end, lists:seq(Size, 0, -2)).

