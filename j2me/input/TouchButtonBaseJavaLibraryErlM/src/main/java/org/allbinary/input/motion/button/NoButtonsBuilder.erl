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
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.util.BasicArrayList
% import org.allbinary.util.BasicArrayListUtil

-module('NoButtonsBuilder').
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
            (fun(Target_N65753) -> (erlang:get({Target_N65753, '$class'})):putF(Target_N65753, erlang:get({erlang:get({This, commonStrings}), 'START'}), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})),
            List = (fun(Target_N65835) -> (erlang:get({Target_N65835, '$class'})):getImmutableInstance(Target_N65835) end)('BasicArrayListUtil':getInstance()),
            throw({'$return', List})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N65902) -> (erlang:get({Target_N65902, '$class'})):put(Target_N65902, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'GET_LIST'}), E) end)(erlang:get({This, logUtil})),
            throw({'$return', (fun(Target_N65977) -> (erlang:get({Target_N65977, '$class'})):getImmutableInstance(Target_N65977) end)('BasicArrayListUtil':getInstance())})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

