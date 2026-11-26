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
% package org.allbinary.graphics
% import org.allbinary.graph.V
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.string.CommonSeps

-module('CellPosition').
-allbinary_package('org.allbinary.graphics').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['V']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('V', Function, Arguments).

init_fields(This) ->
    allbinary_java:init_field(This, id, 0),
    allbinary_java:init_field(This, column, 0),
    allbinary_java:init_field(This, row, 0),
    ok.


new(Column, Row, Columns, Rows) when is_integer(Column), is_integer(Row), is_integer(Columns), is_integer(Rows) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Column, Row, Columns, Rows),
    This.

'$init'(This, Column, Row, Columns, Rows) when is_integer(Column), is_integer(Row), is_integer(Columns), is_integer(Rows) ->
    'V':'$init'(This),
    init_fields(This),
        erlang:put({This, column}, Column),
        erlang:put({This, row}, Row),
        erlang:put({This, id}, (((Row * Columns)) + Column)).

getColumn(This) ->
        erlang:get({This, column}).

getRow(This) ->
        erlang:get({This, row}).

toString(This) ->
        'CellPosition':toStringColRow((erlang:get({This, '$class'})):getColumn(This), (erlang:get({This, '$class'})):getRow(This)).

toStringCellPosition(BasicGeographicMapCellPosition) ->
        'CellPosition':toStringColRow((erlang:get({BasicGeographicMapCellPosition, '$class'})):getColumn(BasicGeographicMapCellPosition), (erlang:get({BasicGeographicMapCellPosition, '$class'})):getRow(BasicGeographicMapCellPosition)).

toStringColRow(I_column, I_row) when is_integer(I_column), is_integer(I_row) ->
        StringBuffer = 'StringMaker':new(),
        CommonSeps = 'CommonSeps':getInstance(),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'PARENTHESIS_OPEN'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, I_column),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'COMMA'})),
        (erlang:get({StringBuffer, '$class'})):appendint(StringBuffer, I_row),
        (erlang:get({StringBuffer, '$class'})):append(StringBuffer, erlang:get({CommonSeps, 'PARENTHESIS_CLOSE'})),
        (erlang:get({StringBuffer, '$class'})):toString(StringBuffer);
toStringColRow(Argument1, Argument2) ->
    'V':toStringColRow(Argument1, Argument2).

getId(This) ->
        erlang:get({This, id}).

