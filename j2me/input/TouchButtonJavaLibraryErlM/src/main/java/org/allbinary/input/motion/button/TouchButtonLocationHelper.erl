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
% package org.allbinary.input.motion.button
% import org.allbinary.graphics.displayable.DisplayInfoSingleton
% import org.allbinary.logic.string.StringMaker

-module('TouchButtonLocationHelper').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    allbinary_java:init_field(This, totalColumns, 0),
    allbinary_java:init_field(This, totalRows, 0),
    allbinary_java:init_field(This, columnsRemainder, 0),
    allbinary_java:init_field(This, rowsRemainder, 0),
    allbinary_java:init_field(This, columnsRemainderHalf, 0),
    allbinary_java:init_field(This, rowsRemainderHalf, 0),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ButtonSize = erlang:get({'CommonButtons':getInstance(), 'STANDARD_BUTTON_SIZE'}),
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        erlang:put({This, totalColumns}, erlang:round((float((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo)) / float(ButtonSize)))),
        erlang:put({This, totalRows}, erlang:round((float((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo)) / float(ButtonSize)))),
        erlang:put({This, columnsRemainder}, ((erlang:get({DisplayInfo, '$class'})):getLastWidth(DisplayInfo) rem ButtonSize)),
        erlang:put({This, columnsRemainderHalf}, ((erlang:get({This, columnsRemainder}) bsr 1))),
        erlang:put({This, rowsRemainder}, ((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) rem ButtonSize)),
        erlang:put({This, rowsRemainderHalf}, ((erlang:get({This, rowsRemainder}) bsr 1))).

getTotalColumns(This) ->
        erlang:get({This, totalColumns}).

getTotalRows(This) ->
        erlang:get({This, totalRows}).

getColumnsRemainder(This) ->
        erlang:get({This, columnsRemainder}).

getRowsRemainder(This) ->
        erlang:get({This, rowsRemainder}).

getColumnsRemainderHalf(This) ->
        erlang:get({This, columnsRemainderHalf}).

getRowsRemainderHalf(This) ->
        erlang:get({This, rowsRemainderHalf}).

toString(This) ->
        StringBuffer = 'StringMaker':new(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, "totalColumns: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, totalColumns})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " totalRows: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, totalRows})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " columnsRemainder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, columnsRemainder})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " rowsRemainder: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, rowsRemainder})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " columnsRemainderHalf: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, columnsRemainderHalf})),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, " rowsRemainderHalf: "),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, erlang:get({This, rowsRemainderHalf})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer).

