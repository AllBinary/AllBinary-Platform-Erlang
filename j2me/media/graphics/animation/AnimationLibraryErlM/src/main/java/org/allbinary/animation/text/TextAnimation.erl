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
% package org.allbinary.animation.text
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.animation.AnimationBehavior
% import org.allbinary.animation.IndexedAnimation
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.font.MyFontProcessor
% import org.allbinary.graphics.font.UpdateMyFontInterface
% import org.allbinary.graphics.font.UpdateMyFontProcessor
% import org.allbinary.graphics.threed.SWTJOGLProcessor
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD

-module('TextAnimation').
-allbinary_package('org.allbinary.animation.text').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements UpdateMyFontInterface
-allbinary_super(['IndexedAnimation']).
-allbinary_implements(['UpdateMyFontInterface']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('IndexedAnimation', Function, Arguments).

init_fields(This) ->
    erlang:put({This, updateMyFontProcessor}, 'UpdateMyFontProcessor':new(This)),
    erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor})),
    erlang:put({This, textArrayP}, erlang:get({'StringUtil':getInstance(), 'ONE_EMPTY_STRING_ARRAY'})),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    erlang:put({This, fontHeight}, 0),
    erlang:put({This, offsetY}, 0),
    erlang:put({This, textChangeListener}, 'TextChangeListener':getInstance()),
    ok.


new(Text, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Text, AnimationBehavior),
    This.

'$init'(This, Text, AnimationBehavior) when (is_list(Text) orelse Text =:= undefined) ->
        'IndexedAnimation':'$init'(This, AnimationBehavior),
        init_fields(This),
        (erlang:get({This, '$class'})):setText(This, Text).

updateMeasurement(This, Graphics) ->
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, fontHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        AdjustedFontHeight = trunc((-(float(erlang:get({This, fontHeight})) * 2.00))),
        erlang:put({This, offsetY}, case (fun(Target_N66567) -> (erlang:get({Target_N66567, '$class'})):isJOGL(Target_N66567) end)('SWTJOGLProcessor':getInstance()) of true -> AdjustedFontHeight; false -> 0 end),
        (fun(Target_N66609) -> (erlang:get({Target_N66609, '$class'})):onMeasure(Target_N66609) end)(erlang:get({This, textChangeListener})),
        erlang:put({This, textChangeListener}, 'TextChangeListener':getInstance()),
        erlang:put({This, myFontProcessor}, 'MyFontProcessor':getInstance()).

% throws Exception
nextFrame(This) ->
        ok.

paintXY(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66810) -> (erlang:get({Target_N66810, '$class'})):process(Target_N66810, Graphics) end)(erlang:get({This, myFontProcessor})),
        (erlang:get({This, '$class'})):paintXYNoUpdate(This, Graphics, X, Y);
paintXY(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXY(This, Argument1, Argument2, Argument3).

paintXYNoUpdate(This, Graphics, X, Y) when is_integer(X), is_integer(Y) ->
        (fun(Target_N66968) -> (erlang:get({Target_N66968, '$class'})):setBasicColorP3(Target_N66968, Graphics, (erlang:get({This, '$class'})):getBasicColorP(This), (erlang:get({This, '$class'})):getColor(This)) end)(erlang:get({This, basicSetColorUtil})),
        Size = array:size(erlang:get({This, textArrayP})),
        lists:foreach(fun(Index) ->
            (erlang:get({Graphics, '$class'})):drawString(Graphics, array:get(Index, erlang:get({This, textArrayP})), X, ((Y + erlang:get({This, offsetY})) + ((Index * erlang:get({This, fontHeight})))), erlang:get({This, anchor}))
        end, lists:seq(0, Size - 1));
paintXYNoUpdate(This, Argument1, Argument2, Argument3) ->
    'IndexedAnimation':paintXYNoUpdate(This, Argument1, Argument2, Argument3).

setTextWithOnMeasure(This, Text, TextChangeListener) when (is_list(Text) orelse Text =:= undefined) ->
        (erlang:get({This, '$class'})):setText(This, Text),
        erlang:put({This, textChangeListener}, TextChangeListener);
setTextWithOnMeasure(This, Argument1, Argument2) ->
    'IndexedAnimation':setTextWithOnMeasure(This, Argument1, Argument2).

setText(This, Text) when (is_list(Text) orelse Text =:= undefined) ->
        List = 'BasicArrayListD':new(),
        case (string:length(Text) > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67463', index}, 0),
            erlang:put({local, ?MODULE, 'N67463', startIndex}, 0),
            erlang:put({local, ?MODULE, 'N67463', endIndex}, 0),
            try (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67463', index}) >= 0) of true ->
                erlang:put({local, ?MODULE, 'N67463', startIndex}, erlang:get({local, ?MODULE, 'N67463', index})),
                erlang:put({local, ?MODULE, 'N67463', index}, (erlang:get({Text, '$class'})):indexOf(Text, $\n, erlang:get({local, ?MODULE, 'N67463', startIndex}))),
                erlang:put({local, ?MODULE, 'N67463', endIndex}, erlang:get({local, ?MODULE, 'N67463', index})),
                case (erlang:get({local, ?MODULE, 'N67463', index}) < 0) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67463', endIndex}, string:length(Text));
                    false -> ok
                end,
                (erlang:get({List, '$class'})):add(List, string:slice(Text, erlang:get({local, ?MODULE, 'N67463', startIndex}), (erlang:get({local, ?MODULE, 'N67463', endIndex})) - (erlang:get({local, ?MODULE, 'N67463', startIndex})))),
                case (erlang:get({local, ?MODULE, 'N67463', index}) < 0) of
                    true ->
                    throw('$break');
                    false -> ok
                end,
                erlang:put({local, ?MODULE, 'N67463', index}, erlang:get({local, ?MODULE, 'N67463', index}) + 1),
                Loop();
            false -> ok end end)() catch throw:'$break' -> ok end;
            false -> ok
        end,
        case ((erlang:get({List, '$class'})):size(List) > 0) of
            true ->
            erlang:put({local, ?MODULE, 'N67463', textArray}, array:new((erlang:get({List, '$class'})):size(List), {default, undefined})),
            Size = (erlang:get({List, '$class'})):size(List),
            lists:foreach(fun(Index) ->
                erlang:put({local, ?MODULE, 'N67463', textArray}, array:set(Index, (erlang:get({List, '$class'})):get(List, Index), erlang:get({local, ?MODULE, 'N67463', textArray})))
            end, lists:seq(0, Size - 1)),
            erlang:put({This, textArrayP}, erlang:get({local, ?MODULE, 'N67463', textArray}));
            false ->
            erlang:put({This, textArrayP}, erlang:get({'StringUtil':getInstance(), 'ONE_EMPTY_STRING_ARRAY'}))
        end,
        erlang:put({This, myFontProcessor}, erlang:get({This, updateMyFontProcessor}));
setText(This, Argument1) ->
    'IndexedAnimation':setText(This, Argument1).

getTextArray(This) ->
        erlang:get({This, textArrayP}).

getFontHeight(This) ->
        erlang:get({This, fontHeight}).

