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

-module('HtmlRow').
-allbinary_package('org.allbinary.logic.visual.dhtml.html.table').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['HtmlTag']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('HtmlTag', Function, Arguments).

init_fields(This) ->
    erlang:put({This, 'END'}, ">"),
    erlang:put({This, 'START'}, "<tr "),
    erlang:put({This, 'ENDTAG'}, "</tr>"),
    erlang:put({This, numberOfColumns}, 0),
    allbinary_java:init_field(This, before, undefined),
    allbinary_java:init_field(This, 'after', undefined),
    allbinary_java:init_field(This, htmlCellsVector, undefined),
    ok.


new(Before, After) when (is_list(Before) orelse Before =:= undefined), (is_list(After) orelse After =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Before, After),
    This.

'$init'(This, Before, After) when (is_list(Before) orelse Before =:= undefined), (is_list(After) orelse After =:= undefined) ->
    'HtmlTag':'$init'(This),
    init_fields(This),
        erlang:put({This, before}, allbinary_java:to_string(Before)),
        erlang:put({This, 'after'}, allbinary_java:to_string(After)),
        erlang:put({This, htmlCellsVector}, 'BasicArrayListD':new()).

addCell(This, HtmlCell) ->
        (fun(Target_N66176) -> (erlang:get({Target_N66176, '$class'})):add(Target_N66176, HtmlCell) end)(erlang:get({This, htmlCellsVector})),
        erlang:put({This, numberOfColumns}, erlang:get({This, numberOfColumns}) + 1).

getNumberOfColumns(This) ->
        erlang:get({This, numberOfColumns}).

toString(This) ->
        StringUtil = 'StringUtil':getInstance(),
        erlang:put({local, ?MODULE, 'N66305', result}, erlang:get({StringUtil, 'EMPTY_STRING'})),
        AttributeKeys = (fun(Target_N66417) -> (erlang:get({Target_N66417, '$class'})):toArray(Target_N66417) end)((fun(Target_N66424) -> (erlang:get({Target_N66424, '$class'})):keySet(Target_N66424) end)(erlang:get({This, otherAttributes}))),
        AttributeSize = array:size(AttributeKeys),
        CellSize = (fun(Target_N66515) -> (erlang:get({Target_N66515, '$class'})):size(Target_N66515) end)(erlang:get({This, htmlCellsVector})),
        erlang:put({local, ?MODULE, 'N66305', result}, erlang:get({This, before})),
        erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), erlang:get({This, 'START'})])),
        erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), " "])),
        lists:foreach(fun(I) ->
            Key = array:get(I, AttributeKeys),
            Value = (fun(Target_N66704) -> (erlang:get({Target_N66704, '$class'})):get(Target_N66704, Key) end)(erlang:get({This, otherAttributes})),
            case ((Value =/= undefined) andalso ((erlang:get({Value, '$class'})):compareTo(Value, erlang:get({StringUtil, 'EMPTY_STRING'})) =/= 0)) of
                true ->
                erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), Key])),
                erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), "=\""])),
                erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), Value])),
                erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), "\" "]));
                false -> ok
            end
        end, lists:seq(0, AttributeSize - 1)),
        erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), erlang:get({This, 'END'})])),
        lists:foreach(fun(I) ->
            erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), (fun(Target_N67041) -> (erlang:get({Target_N67041, '$class'})):toString(Target_N67041) end)((fun(Target_N67048) -> (erlang:get({Target_N67048, '$class'})):get(Target_N67048, I) end)(erlang:get({This, htmlCellsVector})))])),
            erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), " "]))
        end, lists:seq(0, CellSize - 1)),
        erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), erlang:get({This, 'ENDTAG'})])),
        erlang:put({local, ?MODULE, 'N66305', result}, allbinary_java:string_concat([erlang:get({local, ?MODULE, 'N66305', result}), erlang:get({This, 'after'})])),
        erlang:get({local, ?MODULE, 'N66305', result}).

