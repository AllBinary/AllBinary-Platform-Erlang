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
% package org.allbinary.logic.visual.dhtml.html.select
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.io.LineReader
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.HtmlTag

-module('HtmlSelect').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.select').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HtmlTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HtmlTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'STARTSELECT'}, "<SELECT "),
    erlang:put({This, 'ENDSELECT'}, "</SELECT>"),
    erlang:put({This, 'SIZE'}, "SIZE=\""),
    erlang:put({This, 'NAME'}, "NAME=\""),
    erlang:put({This, 'STARTOPTION'}, "<OPTION"),
    erlang:put({This, 'SELETED'}, "SELECTED"),
    erlang:put({This, 'ENDOPTION'}, "</OPTION>"),
    allbinary_java:init_field(This, before, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, 'after', undefined),
    allbinary_java:init_field(This, size, undefined),
    allbinary_java:init_field(This, selected, undefined),
    allbinary_java:init_field(This, options, undefined),
    erlang:put({This, multiple}, "multiple"),
    erlang:put({This, isMultipleSelect}, false),
    ok.


new(Before, Size, Name, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Size) orelse Size =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(After) orelse After =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Before, Size, Name, After),
    This.

'$init'(This, Before, Size, Name, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Size) orelse Size =:= undefined), (is_list(Name) orelse Name =:= undefined), (is_list(After) orelse After =:= undefined) ->
    'HtmlTag':'$init'(This),
    init_fields(This),
        erlang:put({This, before}, Before),
        erlang:put({This, size}, Size),
        erlang:put({This, name}, Name),
        erlang:put({This, 'after'}, After),
        erlang:put({This, options}, 'BasicArrayListD':new()).

addOption(This, Key) when (is_list(Key) orelse Key =:= undefined) ->
        (fun(Target_N66580) -> (erlang:get({Target_N66580, '$class'})):add(Target_N66580, Key) end)(erlang:get({This, options}));
addOption(This, Argument1) ->
    'HtmlTag':addOption(This, Argument1).

addOptions(This, FileName) when (is_list(FileName) orelse FileName =:= undefined) ->
        try
            LineReader = 'LineReader':new(FileName),
            (fun Loop() -> case (erlang:get({LineReader, '$class'})):hasNext(LineReader) of true ->
                Option = (erlang:get({LineReader, '$class'})):next(LineReader),
                (erlang:get({This, '$class'})):addOption(This, Option),
                Loop();
            false -> ok end end)()
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):addOption(This, "Error")
        end;
addOptions(This, Argument1) ->
    'HtmlTag':addOptions(This, Argument1).

setSelected(This, Selected) when (is_list(Selected) orelse Selected =:= undefined) ->
        erlang:put({This, selected}, Selected);
setSelected(This, Argument1) ->
    'HtmlTag':setSelected(This, Argument1).

isMultiple(This) ->
        erlang:get({This, isMultipleSelect}).

setMultiple(This, Value) when is_boolean(Value) ->
        erlang:put({This, isMultipleSelect}, Value);
setMultiple(This, Argument1) ->
    'HtmlTag':setMultiple(This, Argument1).

getOptions(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67086', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        OptionsArray = (fun(Target_N67198) -> (erlang:get({Target_N67198, '$class'})):toArray(Target_N67198) end)(erlang:get({This, options})),
        OptionsSize = array:size(OptionsArray),
        lists:foreach(fun(I) ->
            Value = array:get(I, OptionsArray),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67086', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67086', result}), erlang:get({This, 'STARTOPTION'})])),
                erlang:put({local, ?MODULE, 'N67086', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67086', result}), erlang:get({This, 'END'})])),
                erlang:put({local, ?MODULE, 'N67086', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67086', result}), Value])),
                erlang:put({local, ?MODULE, 'N67086', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67086', result}), erlang:get({This, 'ENDOPTION'})]));
                false -> ok
            end
        end, lists:seq(0, OptionsSize - 1)),
        erlang:get({local, ?MODULE, 'N67086', result}).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67629', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        AttributeKeys = (fun(Target_N67741) -> (erlang:get({Target_N67741, '$class'})):toArray(Target_N67741) end)((fun(Target_N67748) -> (erlang:get({Target_N67748, '$class'})):keySet(Target_N67748) end)(erlang:get({This, otherAttributes}))),
        AttributeSize = array:size(AttributeKeys),
        erlang:put({local, ?MODULE, 'N67629', result}, erlang:get({This, before})),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'STARTSELECT'})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'NAME'})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, name})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), "\" "])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'SIZE'})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, size})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), "\" "])),
        lists:foreach(fun(I) ->
            Key = array:get(I, AttributeKeys),
            Value = (fun(Target_N68119) -> (erlang:get({Target_N68119, '$class'})):get(Target_N68119, Key) end)(erlang:get({This, otherAttributes})),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), Key])),
                erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), "=\""])),
                erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), Value])),
                erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), "\" "]));
                false -> ok
            end
        end, lists:seq(0, AttributeSize - 1)),
        case (erlang:get({This, '$class'})):isMultiple(This) of
            true ->
            erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), allbinary_java:string_concat([allbinary_java:string_concat([" ", erlang:get({This, multiple})]), " "])]));
            false -> ok
        end,
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'END'})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), (erlang:get({This, '$class'})):getOptions(This)])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'ENDSELECT'})])),
        erlang:put({local, ?MODULE, 'N67629', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67629', result}), erlang:get({This, 'after'})])),
        erlang:get({local, ?MODULE, 'N67629', result}).

