% 
% AllBinary Open License Version 1 
% Copyright (c) 2007 AllBinary 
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
% import org.allbinary.game.input.resource.TouchButtonDowngradeResource
% import org.allbinary.game.input.resource.TouchButtonUpgradeResource
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListD
% import org.allbinary.util.BasicArrayListUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.graphics.CellPositionFactory

-module('UpgradeDowngradeTouchButtonsBuilder').
-allbinary_package('org.allbinary.input.motion.button').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['BaseTouchInput']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('BaseTouchInput', Function, Arguments).

init_fields(This) ->
    put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseTouchInput':'$init'(This),
    init_fields(This).


getList(This) ->
        try
        try
            (get({get({This, logUtil}), '$class'})):putF(get({This, logUtil}), get({get({This, commonStrings}), 'START'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'})),
            List = 'BasicArrayListD':new(),
            TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
            CellPositionFactory = 'CellPositionFactory':getInstance(),
            BasicTouchButtonCellPositionFactory = 'BasicTouchButtonCellPositionFactory':new(),
            case ((get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_LEFT'}) =/= get({CellPositionFactory, 'NONE'})) andalso (get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_RIGHT'}) =/= get({CellPositionFactory, 'NONE'}))) of
                true ->
                CommonButtons = 'CommonButtons':getInstance(),
                UP = 'TouchButton':createButton(get({'BasicTouchInputFactory':getInstance(), 'SPECIAL_BUTTON_TWO'}), 'TouchButtonUpgradeResource':getInstance(), get({CommonButtons, 'NORMAL_BUTTON'}), get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_LEFT'}), (get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                DOWN = 'TouchButton':createButton(get({'BasicTouchInputFactory':getInstance(), 'SPECIAL_BUTTON_ONE'}), 'TouchButtonDowngradeResource':getInstance(), get({CommonButtons, 'NORMAL_BUTTON'}), get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_RIGHT'}), (get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                (get({List, '$class'})):add(List, UP),
                (get({List, '$class'})):add(List, DOWN);
                false -> ok
            end,
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (get({get({This, logUtil}), '$class'})):put(get({This, logUtil}), get({get({This, commonStrings}), 'EXCEPTION'}), This, get({get({This, commonStrings}), 'CONSTRUCTOR'}), E),
            throw({'$return', (fun(Target_N66730) -> (get({Target_N66730, '$class'})):getImmutableInstance(Target_N66730) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

