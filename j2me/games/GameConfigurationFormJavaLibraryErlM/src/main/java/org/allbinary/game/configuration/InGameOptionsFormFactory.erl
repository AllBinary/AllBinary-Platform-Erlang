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
% package org.allbinary.game.configuration
% import javax.microedition.lcdui.CommandListener
% import org.allbinary.graphics.color.BasicColor
% import org.allbinary.graphics.displayable.screen.CommandForm
% import org.allbinary.init.JInit
% import org.allbinary.logic.NullUtil
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('InGameOptionsFormFactory').
-allbinary_package('org.allbinary.game.configuration').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, 'SINGLETON'}, 'CommandForm':getNullCommandForm()),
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
        case (erlang:get(allbinary_java:static_key('InGameOptionsFormFactory', instance)) =:= erlang:get({'NullUtil':getInstance(), 'NULL_OBJECT'})) of
            true ->
            erlang:put(allbinary_java:static_key('InGameOptionsFormFactory', instance), 'InGameOptionsFormFactory':new());
            false -> ok
        end,
        erlang:get(allbinary_java:static_key('InGameOptionsFormFactory', instance)).

init(This, CommandListener, InitInterface, Title, BackgrounBasicColor, ForegroundBasicColor) when (is_list(Title) orelse Title =:= undefined) ->
        try
            case (erlang:get({This, 'SINGLETON'}) =:= 'CommandForm':getNullCommandForm()) of
                true ->
                (erlang:get({InitInterface, '$class'})):init(InitInterface),
                erlang:put({This, 'SINGLETON'}, 'InGameOptionsForm':new(CommandListener, Title, BackgrounBasicColor, ForegroundBasicColor));
                false -> ok
            end
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            (fun(Target_N66308) -> (erlang:get({Target_N66308, '$class'})):put(Target_N66308, erlang:get({CommonStrings, 'EXCEPTION'}), This, erlang:get({CommonStrings, 'INIT'}), E) end)(erlang:get({This, logUtil}))
        end.

get(This) ->
        erlang:get({This, 'SINGLETON'}).

