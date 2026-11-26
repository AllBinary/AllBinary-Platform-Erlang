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
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'BaseTouchInput':'$init'(This),
    init_fields(This).


getList(This) ->
        try
        try
            (fun(Target_N65873) -> (erlang:get({Target_N65873, '$class'})):putF(Target_N65873, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            List = 'BasicArrayListD':new(),
            TouchButtonLocationHelper = 'TouchButtonLocationHelper':new(),
            CellPositionFactory = 'CellPositionFactory':getInstance(),
            BasicTouchButtonCellPositionFactory = 'BasicTouchButtonCellPositionFactory':new(),
            case ((erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_LEFT'}) =/= erlang:get({CellPositionFactory, 'NONE'})) andalso (erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_RIGHT'}) =/= erlang:get({CellPositionFactory, 'NONE'}))) of
                true ->
                CommonButtons = 'CommonButtons':getInstance(),
                UP = 'TouchButton':createButton(erlang:get({'BasicTouchInputFactory':getInstance(), 'SPECIAL_BUTTON_TWO'}), 'TouchButtonUpgradeResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_LEFT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                DOWN = 'TouchButton':createButton(erlang:get({'BasicTouchInputFactory':getInstance(), 'SPECIAL_BUTTON_ONE'}), 'TouchButtonDowngradeResource':getInstance(), erlang:get({CommonButtons, 'NORMAL_BUTTON'}), erlang:get({BasicTouchButtonCellPositionFactory, 'SECOND_FROM_TOP_RIGHT'}), (erlang:get({TouchButtonLocationHelper, '$class'})):getColumnsRemainderHalf(TouchButtonLocationHelper), (erlang:get({TouchButtonLocationHelper, '$class'})):getRowsRemainderHalf(TouchButtonLocationHelper)),
                (erlang:get({List, '$class'})):add(List, UP),
                (erlang:get({List, '$class'})):add(List, DOWN);
                false -> ok
            end,
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66655) -> (erlang:get({Target_N66655, '$class'})):put(Target_N66655, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N66730) -> (erlang:get({Target_N66730, '$class'})):getImmutableInstance(Target_N66730) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

