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
% package org.allbinary.game.score
% import javax.microedition.lcdui.MidpCanvas
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.game.input.event.GameKeyEventHandler
% import org.allbinary.game.input.event.GameKeyEventUtil
% import org.allbinary.game.score.displayable.HighScoresCanvas
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.util.BasicArrayList

-module('HighScoresCanvasLevelChangeInputProcessor').
-allbinary_package('org.allbinary.game.score').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['HighScoresCanvasInputProcessor']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HighScoresCanvasInputProcessor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, displayInfoSingleton}, 'DisplayInfoSingleton':getInstance()),
    erlang:put({This, 'INSTRUCTIONS'}, "(Right = Next Track, Left = Previous Track)"),
    erlang:put({This, myFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    erlang:put({This, fontHeight}, 0),
    ok.


new(HighScoresCanvas) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, HighScoresCanvas),
    This.

'$init'(This, HighScoresCanvas) ->
        'HighScoresCanvasInputProcessor':'$init'(This, HighScoresCanvas),
        init_fields(This).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

open(This) ->
        (fun(Target_N66439) -> (erlang:get({Target_N66439, '$class'})):addListener(Target_N66439, This) end)('GameKeyEventHandler':getInstance()).

close(This) ->
        (fun(Target_N66513) -> (erlang:get({Target_N66513, '$class'})):removeListener(Target_N66513, This) end)('GameKeyEventHandler':getInstance()).

update(This) ->
        List = (erlang:get({This, '$class'})):getGameKeyEventList(This),
        Size = (erlang:get({List, '$class'})):size(List),
        lists:foreach(fun(Index) ->
            AnyType = array:get(Index, erlang:get({List, objectArray})),
            Key = 'GameKeyEventUtil':getKey(AnyType),
            case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'RIGHT'))) of
                true ->
                (fun(Target_N66919) -> (erlang:get({Target_N66919, '$class'})):nextGameLevel(Target_N66919) end)((fun(Target_N66926) -> (erlang:get({Target_N66926, '$class'})):getGameInfo(Target_N66926) end)((erlang:get({This, '$class'})):getHighScoresCanvas(This)));
                false ->
                case (Key =:= erlang:get(allbinary_java:static_key('MidpCanvas', 'LEFT'))) of
                true ->
                (fun(Target_N66876) -> (erlang:get({Target_N66876, '$class'})):previousGameLevel(Target_N66876) end)((fun(Target_N66883) -> (erlang:get({Target_N66883, '$class'})):getGameInfo(Target_N66883) end)((erlang:get({This, '$class'})):getHighScoresCanvas(This)));
                false -> ok
            end
            end,
            (fun(Target_N66957) -> (erlang:get({Target_N66957, '$class'})):executeUpdate(Target_N66957) end)((erlang:get({This, '$class'})):getHighScoresCanvas(This))
        end, lists:seq(0, Size - 1)),
        (erlang:get({List, '$class'})):clear(List).

paint(This, Graphics) ->
        (fun(Target_N67106) -> (erlang:get({Target_N67106, '$class'})):process(Target_N67106, Graphics) end)(erlang:get({This, myFontProcessor})),
        Width = (fun(Target_N67155) -> (erlang:get({Target_N67155, '$class'})):getLastWidth(Target_N67155) end)(erlang:get({This, displayInfoSingleton})),
        TopScoresWidth = (((fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):stringWidth(Target_N67215, erlang:get({This, 'INSTRUCTIONS'})) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        (erlang:get({Graphics, '$class'})):drawString(Graphics, erlang:get({This, 'INSTRUCTIONS'}), (((Width bsr 1)) - TopScoresWidth), (erlang:get({This, fontHeight}) * 2), erlang:get({This, anchor})).

