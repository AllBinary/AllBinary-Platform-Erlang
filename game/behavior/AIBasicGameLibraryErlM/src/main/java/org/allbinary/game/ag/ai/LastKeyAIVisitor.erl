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
% package org.allbinary.game.ag.ai
% import org.allbinary.game.ai.BasicAI
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.java.bool.BooleanFactory
% import org.allbinary.logic.util.visitor.Visitor
% import org.allbinary.string.CommonStrings

-module('LastKeyAIVisitor').
-allbinary_package('org.allbinary.game.ag.ai').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['Visitor']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('Visitor', Function, Arguments).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'TRUE'}, erlang:get({'BooleanFactory':getInstance(), 'TRUE'})),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    'Visitor':'$init'(This),
    init_fields(This),
        ok.

visit(This, AnyType) ->
        try
            BasicAI = AnyType,
            Key = (erlang:get({BasicAI, '$class'})):getLastKey(BasicAI),
            case (Key =/= (-1)) of
                true ->
                (erlang:get({BasicAI, '$class'})):processKeyAI(BasicAI, Key);
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66116) -> (erlang:get({Target_N66116, '$class'})):put(Target_N66116, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'VISIT'}), E) end)(erlang:get({This, logUtil}))
        end,
        erlang:get({This, 'TRUE'}).

