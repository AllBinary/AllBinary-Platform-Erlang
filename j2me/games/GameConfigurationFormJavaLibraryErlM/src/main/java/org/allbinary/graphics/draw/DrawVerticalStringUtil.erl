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

-module('DrawVerticalStringUtil').
-allbinary_package('org.allbinary.graphics.draw').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'DrawVerticalStringUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, 'EMPTY_STRING'}, erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})),
    erlang:put({This, anchor}, erlang:get(allbinary_java:static_key('Anchor', 'TOP_LEFT'))),
    allbinary_java:init_field(This, charHeight, 0),
    allbinary_java:init_field(This, offsetY, 0),
    erlang:put({This, offsetXArray}, erlang:get({'NullUtil':getInstance(), 'NULL_INT_ARRAY'})),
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
        erlang:get(allbinary_java:static_key('DrawVerticalStringUtil', instance)).

updateMeasurement(This, Graphics, String) when (is_list(String) orelse String =:= undefined) ->
        OpenGLFeatureUtil = 'OpenGLFeatureUtil':getInstance(),
        Font = (erlang:get({Graphics, '$class'})):getFont(Graphics),
        erlang:put({This, charHeight}, (erlang:get({Font, '$class'})):getHeight(Font)),
        erlang:put({This, offsetY}, 0),
        case 'J2MEUtil':isHTML() of
            true ->
            erlang:put({This, charHeight}, (erlang:get({This, charHeight}) + 1));
            false ->
            case (erlang:get({OpenGLFeatureUtil, '$class'})):isAnyThreed(OpenGLFeatureUtil) of
            true ->
            erlang:put({This, charHeight}, (erlang:get({This, charHeight}) + 2)),
            case 'AndroidUtil':isAndroid() of
                true ->
                ok;
                false ->
                erlang:put({This, offsetY}, (2 + (((erlang:get({This, charHeight}) * 2) div 3))))
            end;
            false -> ok
        end
        end,
        Size = string:length(String),
        erlang:put({local, ?MODULE, 'N66168', aChar}, 0),
        erlang:put({local, ?MODULE, 'N66168', offsetXArray}, array:new(Size, {default, 0})),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66168', aChar}, lists:nth((Index) + 1, String)),
            case (erlang:get({OpenGLFeatureUtil, '$class'})):isAnyThreed(OpenGLFeatureUtil) of
                true ->
                erlang:put({local, ?MODULE, 'N66168', offsetXArray}, array:set(Index, allbinary_java:divide((erlang:get({Font, '$class'})):charWidth(Font, erlang:get({local, ?MODULE, 'N66168', aChar})), 2), erlang:get({local, ?MODULE, 'N66168', offsetXArray})));
                false -> ok
            end
        end, lists:seq((Size - 1), 0, -1)),
        erlang:put({This, offsetXArray}, erlang:get({local, ?MODULE, 'N66168', offsetXArray})).

paintVerticle(This, Graphics, String, X, Y, Anchor) when (is_list(String) orelse String =:= undefined), is_integer(X), is_integer(Y), is_integer(Anchor) ->
        Size = string:length(String),
        erlang:put({local, ?MODULE, 'N66966', aChar}, 0),
        lists:foreach(fun(Index) ->
            erlang:put({local, ?MODULE, 'N66966', aChar}, lists:nth((Index) + 1, String)),
            (erlang:get({Graphics, '$class'})):drawChar(Graphics, erlang:get({local, ?MODULE, 'N66966', aChar}), (X + array:get(Index, erlang:get({This, offsetXArray}))), ((Y + ((erlang:get({This, charHeight}) * Index))) + erlang:get({This, offsetY})), Anchor)
        end, lists:seq((Size - 1), 0, -1)).

drawCenterString(This, Graphics, String, Offset, Length, X, Y) when (is_list(String) orelse String =:= undefined), is_integer(Offset), is_integer(Length), is_integer(X), is_integer(Y) ->
        Width = (((fun(Target_N67463) -> (erlang:get({Target_N67463, '$class'})):substringWidth(Target_N67463, String, Offset, Length) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)) bsr 1)),
        try
            (erlang:get({Graphics, '$class'})):drawSubstring(Graphics, String, Offset, Length, (X - Width), Y, erlang:get({This, anchor}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':put((fun(Target_N67663) -> (erlang:get({Target_N67663, '$class'})):toString(Target_N67663) end)((fun(Target_N67670) -> (erlang:get({Target_N67670, '$class'})):appendint(Target_N67670, Length) end)((fun(Target_N67677) -> (erlang:get({Target_N67677, '$class'})):append(Target_N67677, " currentLength: ") end)((fun(Target_N67684) -> (erlang:get({Target_N67684, '$class'})):appendint(Target_N67684, Offset) end)((fun(Target_N67691) -> (erlang:get({Target_N67691, '$class'})):append(Target_N67691, " offset: ") end)((fun(Target_N67698) -> (erlang:get({Target_N67698, '$class'})):appendint(Target_N67698, string:length(String)) end)((fun(Target_N67705) -> (erlang:get({Target_N67705, '$class'})):append(Target_N67705, "Exception: stringLength: ") end)('StringMaker':new()))))))), This, "drawCenterString")
        end.

drawCenterStrings(This, Graphics, StringArray, MaxWidth, X, Y) when (is_tuple(StringArray) orelse StringArray =:= undefined), is_integer(MaxWidth), is_integer(X), is_integer(Y) ->
        erlang:put({local, ?MODULE, 'N67952', extraLines}, 0),
        lists:foreach(fun(Index) ->
            String = array:get(Index, StringArray),
            case (String =/= erlang:get({This, 'EMPTY_STRING'})) of
                true ->
                Width = (fun(Target_N68085) -> (erlang:get({Target_N68085, '$class'})):stringWidth(Target_N68085, String) end)((erlang:get({Graphics, '$class'})):getFont(Graphics)),
                erlang:put({local, ?MODULE, 'N67952', minTotalLines}, 1),
                case (Width > MaxWidth) of
                    true ->
                    erlang:put({local, ?MODULE, 'N67952', minTotalLines}, (((Width div MaxWidth)) + 1));
                    false -> ok
                end,
                LinePortion = (string:length(String) div erlang:get({local, ?MODULE, 'N67952', minTotalLines})),
                erlang:put({local, ?MODULE, 'N67952', offset}, 0),
                erlang:put({local, ?MODULE, 'N67952', currentLength}, LinePortion),
                Size = string:length(String),
                (fun Loop() -> case (erlang:get({local, ?MODULE, 'N67952', offset}) < Size) of true ->
                    case ((erlang:get({local, ?MODULE, 'N67952', offset}) + erlang:get({local, ?MODULE, 'N67952', currentLength})) > Size) of
                        true ->
                        erlang:put({local, ?MODULE, 'N67952', currentLength}, (Size - erlang:get({local, ?MODULE, 'N67952', offset})));
                        false -> ok
                    end,
                    case ((erlang:get({local, ?MODULE, 'N67952', offset}) + erlang:get({local, ?MODULE, 'N67952', currentLength})) =/= Size) of
                        true ->
                        (fun Loop() -> case ((erlang:get({local, ?MODULE, 'N67952', currentLength}) > 0) andalso ((fun(Target_N68584) -> (erlang:get({Target_N68584, '$class'})):charAt(Target_N68584, (erlang:get({local, ?MODULE, 'N67952', offset}) + erlang:get({local, ?MODULE, 'N67952', currentLength}))) end)(array:get(Index, StringArray)) =/= $\s)) of true ->
                            erlang:put({local, ?MODULE, 'N67952', currentLength}, erlang:get({local, ?MODULE, 'N67952', currentLength}) - 1),
                            Loop();
                        false -> ok end end)(),
                        case (erlang:get({local, ?MODULE, 'N67952', currentLength}) =< 4) of
                            true ->
                            erlang:put({local, ?MODULE, 'N67952', currentLength}, LinePortion);
                            false -> ok
                        end;
                        false -> ok
                    end,
                    (erlang:get({This, '$class'})):drawCenterString(This, Graphics, String, erlang:get({local, ?MODULE, 'N67952', offset}), erlang:get({local, ?MODULE, 'N67952', currentLength}), X, (Y + ((((Index + allbinary_java:first(erlang:get({local, ?MODULE, 'N67952', extraLines}), erlang:put({local, ?MODULE, 'N67952', extraLines}, erlang:get({local, ?MODULE, 'N67952', extraLines}) + 1)))) * erlang:get({This, charHeight}))))),
                    erlang:put({local, ?MODULE, 'N67952', offset}, (erlang:get({local, ?MODULE, 'N67952', offset}) + erlang:get({local, ?MODULE, 'N67952', currentLength}))),
                    erlang:put({local, ?MODULE, 'N67952', currentLength}, LinePortion),
                    Loop();
                false -> ok end end)(),
                erlang:put({local, ?MODULE, 'N67952', extraLines}, erlang:get({local, ?MODULE, 'N67952', extraLines}) - 1);
                false -> ok
            end
        end, lists:seq(0, array:size(StringArray) - 1)).

