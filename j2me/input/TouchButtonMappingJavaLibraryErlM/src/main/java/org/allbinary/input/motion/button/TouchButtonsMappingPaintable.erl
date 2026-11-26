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
% import javax.microedition.lcdui.Graphics
% import org.allbinary.graphics.CellPositionFactory
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.paint.Paintable
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('TouchButtonsMappingPaintable').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Paintable']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Paintable', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    allbinary_java:init_field(This, foregroundColor, 0),
    erlang:put({This, paintableTable}, array:new(0, {default, array:new(0, {default, undefined})})),
    erlang:put({This, touchButtonLocationHelper}, 'TouchButtonLocationHelper':new()),
    ok.


new(BasicColor) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, BasicColor),
    This.

'$init'(This, BasicColor) ->
    'Paintable':'$init'(This),
    init_fields(This),
        erlang:put({This, foregroundColor}, (erlang:get({BasicColor, '$class'})):intValue(BasicColor)),
        (erlang:get({This, '$class'})):init(This).

init(This) ->
        try
            erlang:put({This, paintableTable}, (erlang:get({This, '$class'})):createPaintableTable(This))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66163) -> (erlang:get({Target_N66163, '$class'})):put(Target_N66163, erlang:get({CommonStrings, 'EXCEPTION'}), This, "updateRectangle", E) end)(erlang:get({This, logUtil}))
        end.

% throws Exception
createPaintableTable(This) ->
        TotalColumns = (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):getTotalColumns(Target_N66275) end)(erlang:get({This, touchButtonLocationHelper})),
        TotalRows = (fun(Target_N66317) -> (erlang:get({Target_N66317, '$class'})):getTotalRows(Target_N66317) end)(erlang:get({This, touchButtonLocationHelper})),
        PaintableTable = array:new(TotalColumns, {default, array:new(TotalRows, {default, undefined})}),
        CellPositionFactory = 'CellPositionFactory':getInstance(),
        CommonButtons = 'CommonButtons':getInstance(),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(RowIndex) ->
                erlang:put({This, paintableTable}, array:set(Index, array:set(RowIndex, 'TouchButton':createButton(erlang:get({'BasicTouchInputFactory':getInstance(), 'NONE'}), 'TouchButtonBlankResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, Index, RowIndex), (fun(Target_N66676) -> (erlang:get({Target_N66676, '$class'})):getColumnsRemainderHalf(Target_N66676) end)(erlang:get({This, touchButtonLocationHelper})), (fun(Target_N66695) -> (erlang:get({Target_N66695, '$class'})):getRowsRemainderHalf(Target_N66695) end)(erlang:get({This, touchButtonLocationHelper}))), array:get(Index, erlang:get({This, paintableTable}))), erlang:get({This, paintableTable})))
            end, lists:seq((TotalRows - 1), 0, -1))
        end, lists:seq((TotalColumns - 1), 0, -1)),
        PaintableTable.

paint(This, Graphics) ->
        TotalColumns = (fun(Target_N66942) -> (erlang:get({Target_N66942, '$class'})):getTotalColumns(Target_N66942) end)(erlang:get({This, touchButtonLocationHelper})),
        TotalRows = (fun(Target_N66984) -> (erlang:get({Target_N66984, '$class'})):getTotalRows(Target_N66984) end)(erlang:get({This, touchButtonLocationHelper})),
        lists:foreach(fun(Index) ->
            lists:foreach(fun(RowIndex) ->
                (fun(Target_N67034) -> (erlang:get({Target_N67034, '$class'})):paint(Target_N67034, Graphics) end)(array:get(RowIndex, array:get(Index, erlang:get({This, paintableTable}))))
            end, lists:seq((TotalRows - 1), 0, -1))
        end, lists:seq((TotalColumns - 1), 0, -1)).

