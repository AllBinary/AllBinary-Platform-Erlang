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
% package org.allbinary.business.advertisement
% import org.allbinary.game.GameAdState
% import org.allbinary.graphics.displayable.DisplayInfoSingleton

-module('BottomLimiter').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'BottomLimiter':new()),
    ok.

init_fields(This) ->
    allbinary_java:init_field(This, bottom, 0),
    allbinary_java:init_field(This, deltaY, 0),
    allbinary_java:init_field(This, lower, 0),
    allbinary_java:init_field(This, higher, 0),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('BottomLimiter', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

init(This, Lower, Higher) when is_integer(Lower), is_integer(Higher) ->
        erlang:put({This, lower}, Lower),
        erlang:put({This, higher}, Higher).

update(This) ->
        DisplayInfo = 'DisplayInfoSingleton':getInstance(),
        GameAdState = (fun(Target_N66040) -> (erlang:get({Target_N66040, '$class'})):getCurrentInstance(Target_N66040) end)('GameAdStateFactory':getInstance()),
        case (erlang:get({GameAdState, '$class'})):isShowingAt(GameAdState) of
            true ->
            erlang:put({This, deltaY}, erlang:get({This, higher}));
            false ->
            erlang:put({This, deltaY}, erlang:get({This, lower}))
        end,
        erlang:put({This, bottom}, ((erlang:get({DisplayInfo, '$class'})):getLastHeight(DisplayInfo) - erlang:get({This, deltaY}))).

getDeltaY(This) ->
        erlang:get({This, deltaY}).

getBottom(This) ->
        erlang:get({This, bottom}).

