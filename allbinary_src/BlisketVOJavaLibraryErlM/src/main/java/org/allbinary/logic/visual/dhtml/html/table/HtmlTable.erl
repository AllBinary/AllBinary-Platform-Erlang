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
% package org.allbinary.logic.visual.dhtml.html.table
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.visual.dhtml.html.HtmlTag
% import org.allbinary.string.CommonPhoneStrings

-module('HtmlTable').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.table').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HtmlTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HtmlTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'START'}, "<table "),
    erlang:put({This, 'ENDTAG'}, "</table>"),
    erlang:put({This, 'CLASS'}, "class"),
    erlang:put({This, 'DIRECTION'}, "dir"),
    erlang:put({This, 'ID'}, "id"),
    erlang:put({This, 'LANG'}, "lang"),
    erlang:put({This, 'UNITS'}, "units"),
    erlang:put({This, 'BORDER'}, "border"),
    erlang:put({This, 'CELLPADDING'}, "cellpadding"),
    erlang:put({This, 'CELLSPACING'}, "cellspacing"),
    erlang:put({This, 'COLS'}, "cols"),
    erlang:put({This, 'FLOAT'}, "float"),
    erlang:put({This, 'FRAME'}, "frame"),
    erlang:put({This, 'RULES'}, "rules"),
    erlang:put({This, 'STYLE'}, "style"),
    erlang:put({This, 'BORDERCOLLAPSE'}, "border-collapse: collapse"),
    erlang:put({This, numberOfColumns}, 0),
    allbinary_java:init_field(This, before, undefined),
    allbinary_java:init_field(This, border, undefined),
    allbinary_java:init_field(This, cellpadding, undefined),
    allbinary_java:init_field(This, cellspacing, undefined),
    allbinary_java:init_field(This, style, undefined),
    allbinary_java:init_field(This, name, undefined),
    allbinary_java:init_field(This, 'after', undefined),
    allbinary_java:init_field(This, htmlRowsVector, undefined),
    ok.


new(Before, Cellpadding, Cellspacing, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Cellpadding) orelse Cellpadding =:= undefined), (is_list(Cellspacing) orelse Cellspacing =:= undefined), (is_list(After) orelse After =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Before, Cellpadding, Cellspacing, After),
    This.

'$init'(This, Before, Cellpadding, Cellspacing, After) when (is_list(Before) orelse Before =:= undefined), (is_list(Cellpadding) orelse Cellpadding =:= undefined), (is_list(Cellspacing) orelse Cellspacing =:= undefined), (is_list(After) orelse After =:= undefined) ->
    'HtmlTag':'$init'(This),
    init_fields(This),
        erlang:put({This, before}, Before),
        erlang:put({This, cellpadding}, Cellpadding),
        erlang:put({This, cellspacing}, Cellspacing),
        erlang:put({This, 'after'}, After),
        erlang:put({This, htmlRowsVector}, 'BasicArrayListD':new()),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'BORDER'}), erlang:get({'CommonPhoneStrings':getInstance(), 'ZERO'})),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'CELLPADDING'}), erlang:get({This, cellpadding})),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'CELLSPACING'}), erlang:get({This, cellspacing})),
        (erlang:get({This, '$class'})):addAttribute(This, erlang:get({This, 'STYLE'}), erlang:get({This, 'BORDERCOLLAPSE'})).

addRow(This, HtmlRow) ->
        case (erlang:get({This, numberOfColumns}) < (erlang:get({HtmlRow, '$class'})):getNumberOfColumns(HtmlRow)) of
            true ->
            erlang:put({This, numberOfColumns}, (erlang:get({HtmlRow, '$class'})):getNumberOfColumns(HtmlRow));
            false -> ok
        end,
        (fun(Target_N67184) -> (erlang:get({Target_N67184, '$class'})):add(Target_N67184, HtmlRow) end)(erlang:get({This, htmlRowsVector})).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N67252', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        AttributeKeys = (fun(Target_N67364) -> (erlang:get({Target_N67364, '$class'})):toArray(Target_N67364) end)((fun(Target_N67371) -> (erlang:get({Target_N67371, '$class'})):keySet(Target_N67371) end)(erlang:get({This, otherAttributes}))),
        erlang:put({local, ?MODULE, 'N67252', result}, erlang:get({This, before})),
        erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), erlang:get({This, 'START'})])),
        erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), " "])),
        lists:foreach(fun(I) ->
            Key = array:get(I, AttributeKeys),
            Value = (fun(Target_N67570) -> (erlang:get({Target_N67570, '$class'})):get(Target_N67570, Key) end)(erlang:get({This, otherAttributes})),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), Key])),
                erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), "=\""])),
                erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), Value])),
                erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), "\" "]));
                false -> ok
            end
        end, lists:seq(0, array:size(AttributeKeys) - 1)),
        erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), erlang:get({This, 'END'})])),
        Size = (fun(Target_N67910) -> (erlang:get({Target_N67910, '$class'})):size(Target_N67910) end)(erlang:get({This, htmlRowsVector})),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), (fun(Target_N67964) -> (erlang:get({Target_N67964, '$class'})):toString(Target_N67964) end)((fun(Target_N67971) -> (erlang:get({Target_N67971, '$class'})):get(Target_N67971, I) end)(erlang:get({This, htmlRowsVector})))])),
            erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), " "]))
        end, lists:seq(0, Size - 1)),
        erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), erlang:get({This, 'ENDTAG'})])),
        erlang:put({local, ?MODULE, 'N67252', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N67252', result}), erlang:get({This, 'after'})])),
        erlang:get({local, ?MODULE, 'N67252', result}).

