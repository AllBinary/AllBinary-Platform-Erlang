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
% import org.allbinary.graphics.CellPosition
% import org.allbinary.graphics.CellPositionFactory
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('BasicTouchButtonCellPositionFactory').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    allbinary_java:init_field(This, 'TOP_RIGHT', undefined),
    allbinary_java:init_field(This, 'TOP_LEFT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_TOP_LEFT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_TOP_RIGHT', undefined),
    allbinary_java:init_field(This, 'TOP_SECOND_FROM_LEFT', undefined),
    allbinary_java:init_field(This, 'TOP_SECOND_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_RIGHT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_SECOND_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_RIGHT', undefined),
    allbinary_java:init_field(This, 'THIRD_FROM_BOTTOM_RIGHT', undefined),
    allbinary_java:init_field(This, 'FOURTH_FROM_BOTTOM_RIGHT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_THIRD_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_FOURTH_FROM_RIGHT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_SECOND_FROM_LEFT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_LEFT', undefined),
    allbinary_java:init_field(This, 'THIRD_FROM_BOTTOM_LEFT', undefined),
    allbinary_java:init_field(This, 'BOTTOM_LEFT', undefined),
    allbinary_java:init_field(This, 'SECOND_FROM_BOTTOM_SECOND_FROM_LEFT', undefined),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66527) -> (erlang:get({Target_N66527, '$class'})):putF(Target_N66527, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
        TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
        CellPositionFactory = 'CellPositionFactory':getInstance(),
        (erlang:get({CellPositionFactory, '$class'})):init(CellPositionFactory, (erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper)),
        erlang:put({This, 'TOP_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 0, 0)),
        erlang:put({This, 'TOP_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), 0)),
        erlang:put({This, 'BOTTOM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 0, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
        erlang:put({This, 'BOTTOM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
        erlang:put({This, 'BOTTOM_SECOND_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 2), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
        erlang:put({This, 'SECOND_FROM_BOTTOM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
        erlang:put({This, 'SECOND_FROM_BOTTOM_SECOND_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 2), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
        erlang:put({This, 'BOTTOM_SECOND_FROM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 1, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
        erlang:put({This, 'SECOND_FROM_BOTTOM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 0, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
        erlang:put({This, 'SECOND_FROM_BOTTOM_SECOND_FROM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 1, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
        case ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) > 2) of
            true ->
            erlang:put({This, 'SECOND_FROM_TOP_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 0, 1)),
            erlang:put({This, 'SECOND_FROM_TOP_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), 1));
            false ->
            erlang:put({This, 'SECOND_FROM_TOP_LEFT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'SECOND_FROM_TOP_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'}))
        end,
        case ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) >= 4) of
            true ->
            erlang:put({This, 'THIRD_FROM_BOTTOM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 3))),
            erlang:put({This, 'FOURTH_FROM_BOTTOM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 1), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 4))),
            erlang:put({This, 'THIRD_FROM_BOTTOM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 0, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 3)));
            false ->
            erlang:put({This, 'THIRD_FROM_BOTTOM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'FOURTH_FROM_BOTTOM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'THIRD_FROM_BOTTOM_LEFT'}, erlang:get({CellPositionFactory, 'NONE'}))
        end,
        case ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) >= 4) of
            true ->
            erlang:put({This, 'SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 3), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
            erlang:put({This, 'SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 4), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 2))),
            erlang:put({This, 'BOTTOM_THIRD_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 3), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
            erlang:put({This, 'BOTTOM_FOURTH_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 4), ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalRows(TouchButtonLocationHelper) - 1))),
            erlang:put({This, 'TOP_SECOND_FROM_LEFT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, 1, 0)),
            erlang:put({This, 'TOP_SECOND_FROM_RIGHT'}, (erlang:get({CellPositionFactory, '$class'})):getInstanceColRow(CellPositionFactory, ((erlang:get({TouchButtonLocationHelper, '$class'})):getTotalColumns(TouchButtonLocationHelper) - 2), 0));
            false ->
            erlang:put({This, 'SECOND_FROM_BOTTOM_THIRD_FROM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'SECOND_FROM_BOTTOM_FOURTH_FROM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'BOTTOM_THIRD_FROM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'BOTTOM_FOURTH_FROM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'TOP_SECOND_FROM_LEFT'}, erlang:get({CellPositionFactory, 'NONE'})),
            erlang:put({This, 'TOP_SECOND_FROM_RIGHT'}, erlang:get({CellPositionFactory, 'NONE'}))
        end.

