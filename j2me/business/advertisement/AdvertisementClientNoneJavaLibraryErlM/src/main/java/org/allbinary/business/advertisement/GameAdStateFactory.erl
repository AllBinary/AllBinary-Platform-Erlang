% Generated Code Do Not Modify
% package org.allbinary.business.advertisement
% import org.allbinary.game.GameAdState
% import org.allbinary.logic.system.SoftwareInformation

-module('GameAdStateFactory').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
% implements GameAdStateFactoryInterface
-allbinary_implements(['GameAdStateFactoryInterface']).

static_init() ->
    erlang:put({?MODULE, instance}, 'GameAdStateFactory':new()),
    ok.

init_fields(This) ->
    erlang:put({This, gameAdStateArray}, array:from_list(['GameAdState':new('AppNameLicensingAdConfiguration':new())])),
    erlang:put({This, gameAdState}, array:get(0, erlang:get({This, gameAdStateArray}))),
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getInstance() ->
        erlang:get(allbinary_java:static_key('GameAdStateFactory', instance)).

getCurrentInstance(This) ->
        erlang:get({This, gameAdState}).

% throws Exception
getInstanceForApp(This, SoftwareInformation) ->
        erlang:put({This, gameAdState}, array:get(0, erlang:get({This, gameAdStateArray}))),
        array:get(0, erlang:get({This, gameAdStateArray})).

isEnabled(This) ->
        false.

