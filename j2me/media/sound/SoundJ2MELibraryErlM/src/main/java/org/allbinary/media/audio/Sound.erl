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
% package org.allbinary.media.audio
% import javax.microedition.media.Player
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.string.CommonStrings

-module('Sound').
-allbinary_package('org.allbinary.media.audio').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements SoundInterface
% implements Runnable
-allbinary_implements(['SoundInterface', 'Runnable']).

init_fields(This) ->
    allbinary_java:init_field(This, resource, undefined),
    erlang:put({This, player}, erlang:get(allbinary_java:static_key('NoPlayer', 'NO_PLAYER'))),
    ok.


new(Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Resource),
    This.

'$init'(This, Resource) when (is_list(Resource) orelse Resource =:= undefined) ->
    init_fields(This),
        erlang:put({This, resource}, Resource).

getResource(This) ->
        erlang:get({This, resource}).

getPlayerP(This) ->
        erlang:get({This, player}).

setPlayerP(This, Player) ->
        erlang:put({This, player}, Player).

% throws Exception
init(This) ->
        ok.

getDuration(This) ->
        (-1).

run(This) ->
        try
            (fun(Target_N66130) -> (erlang:get({Target_N66130, '$class'})):start(Target_N66130) end)(erlang:get({This, player}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':put(erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'RUN'}))
        end.

