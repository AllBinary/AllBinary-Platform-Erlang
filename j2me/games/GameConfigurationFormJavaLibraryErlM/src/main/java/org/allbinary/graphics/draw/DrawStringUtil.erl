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
% package org.allbinary.graphics.draw
% import javax.microedition.lcdui.MidpFont
% import javax.microedition.lcdui.Graphics
% import org.allbinary.AndroidUtil
% import org.allbinary.J2MEUtil
% import org.allbinary.graphics.Anchor
% import org.allbinary.graphics.opengles.OpenGLFeatureUtil
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.string.StringUtil

-module('DrawStringUtil').
-allbinary_package('org.allbinary.graphics.draw').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DrawStringUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('DrawStringUtil', instance)).

drawCenterString(This, Graphics, String, Offset, Length, X, Y) when (is_list(String) orelse String =:= undefined), is_integer(Offset), is_integer(Length), is_integer(X), is_integer(Y) ->
        Width = (((fun(Target_N66094) -> (erlang:get({Target_N66094, '$class'})):substringWidth(Target_N66094, String, Offset, Length) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        try
            (erlang:get({Graphics, '$class'})):drawSubstring(Graphics, String, Offset, Length, (X - Width), Y, erlang:get({This, anchor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':put((fun(Target_N66294) -> (erlang:get({Target_N66294, '$class'})):toString(Target_N66294) end)((fun(Target_N66301) -> (erlang:get({Target_N66301, '$class'})):appendint(Target_N66301, Length) end)((fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):append(Target_N66308, " currentLength: ") end)((fun(Target_N66315) -> (erlang:get({Target_N66315, '$class'})):appendint(Target_N66315, Offset) end)((fun(Target_N66322) -> (erlang:get({Target_N66322, '$class'})):append(Target_N66322, " offset: ") end)((fun(Target_N66329) -> (erlang:get({Target_N66329, '$class'})):appendint(Target_N66329, string:length(String)) end)((fun(Target_N66336) -> (erlang:get({Target_N66336, '$class'})):append(Target_N66336, "Exception: stringLength: ") end)('StringMaker':new()))))))), This, "drawCenterString")
        end.

drawCenterStrings(This, Graphics, StringArray, MaxWidth, CharHeight, X, Y) when (is_tuple(StringArray) orelse StringArray =:= undefined), is_integer(MaxWidth), is_integer(CharHeight), is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N66583', extraLines}, 0),
        lists:foreach(fun(Index) ->
            String = array:get(Index, StringArray),
            case (String =/= erlang:get({This, 'EMPTY_STRING'})) of
                true ->
                Width = (fun(Target_N66716) -> (erlang:get({Target_N66716, '$class'})):stringWidth(Target_N66716, String) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
                erlang:put({local, ?MODULE, 'N66583', minTotalLines}, 1),
                case (Width > MaxWidth) of
                    true ->
                    erlang:put({local, ?MODULE, 'N66583', minTotalLines}, (((Width div MaxWidth)) + 1));
                    false -> ok
                end,
                LinePortion = (string:length(String) div erlang:get({local, ?MODULE, 'N66583', minTotalLines})),
                erlang:put({local, ?MODULE, 'N66583', offset}, 0),
                erlang:put({local, ?MODULE, 'N66583', currentLength}, LinePortion),
                Size = string:length(String),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N66583', offset}) < Size) of true ->
                    case ((erlang:get({local, ?MODULE, 'N66583', offset}) + erlang:get({local, ?MODULE, 'N66583', currentLength})) > Size) of
                        true ->
                        erlang:put({local, ?MODULE, 'N66583', currentLength}, (Size - erlang:get({local, ?MODULE, 'N66583', offset})));
                        false -> ok
                    end,
                    case ((erlang:get({local, ?MODULE, 'N66583', offset}) + erlang:get({local, ?MODULE, 'N66583', currentLength})) =/= Size) of
                        true ->
                        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N66583', currentLength}) > 0) andalso ((fun(Target_N67215) -> (erlang:get({Target_N67215, '$class'})):charAt(Target_N67215, (erlang:get({local, ?MODULE, 'N66583', offset}) + erlang:get({local, ?MODULE, 'N66583', currentLength}))) end)(array:get(Index, StringArray)) =/= $\s)) of true ->
                            erlang:put({local, ?MODULE, 'N66583', currentLength}, erlang:get({local, ?MODULE, 'N66583', currentLength}) - 1),
                            Loop();
                        false -> ok end end)(),
                        case (erlang:get({local, ?MODULE, 'N66583', currentLength}) =< 4) of
                            true ->
                            erlang:put({local, ?MODULE, 'N66583', currentLength}, LinePortion);
                            false -> ok
                        end;
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):drawCenterString(This, Graphics, String, erlang:get({local, ?MODULE, 'N66583', offset}), erlang:get({local, ?MODULE, 'N66583', currentLength}), X, (Y + ((((Index + allbinary_java:first(erlang:get({local, ?MODULE, 'N66583', extraLines}), erlang:put({local, ?MODULE, 'N66583', extraLines}, erlang:get({local, ?MODULE, 'N66583', extraLines}) + 1)))) * CharHeight)))),
                    erlang:put({local, ?MODULE, 'N66583', offset}, (erlang:get({local, ?MODULE, 'N66583', offset}) + erlang:get({local, ?MODULE, 'N66583', currentLength}))),
                    erlang:put({local, ?MODULE, 'N66583', currentLength}, LinePortion),
                    Loop();
                false -> ok end end)(),
                erlang:put({local, ?MODULE, 'N66583', extraLines}, erlang:get({local, ?MODULE, 'N66583', extraLines}) - 1);
                false -> ok
            end
        end, lists:seq(0, array:size(StringArray) - 1)).

