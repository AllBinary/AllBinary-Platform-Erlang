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
% package org.allbinary.logic.java.help
% import java.awt.Point
% import java.awt.Dimension
% import java.awt.event.ActionEvent
% import java.io.File
% import java.net.URI
% import java.net.URL
% import javax.help.CSH
% import javax.help.HelpBroker
% import javax.help.HelpSet
% import javax.swing.JLabel
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.string.CommonStrings

-module('JavaHelpUtil').
-allbinary_package('org.allbinary.logic.java.help').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, instance}, 'JavaHelpUtil':new()),
    ok.

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, point}, 'Point':new(0, 0)),
    erlang:put({This, dimension}, 'Dimension':new(640, 480)),
    erlang:put({This, contextSensitiveHelpActionEvent}, 'ActionEvent':new('JLabel':new(), erlang:get(allbinary_java:static_key('ActionEvent', 'ACTION_FIRST')), undefined)),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    ok.


getInstance() ->
        erlang:get(allbinary_java:static_key('JavaHelpUtil', instance)).

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        ok.

getHelpSet(This, FilePath) when (is_list(FilePath) orelse FilePath =:= undefined) ->
        try
        try
            HelpSetURI = (fun(Target_N66287) -> (erlang:get({Target_N66287, '$class'})):toURI(Target_N66287) end)('JavaFile':new(FilePath)),
            HelpSetURL = (erlang:get({HelpSetURI, '$class'})):toURL(HelpSetURI),
            throw({'$return', (erlang:get({This, '$class'})):getHelpSet(This, HelpSetURL)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66418) -> (erlang:get({Target_N66418, '$class'})):put(Target_N66418, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), getInstance(), "set", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end;
getHelpSet(This, Url) ->
        try
        try
            throw({'$return', 'HelpSet':new(undefined, Url)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66612) -> (erlang:get({Target_N66612, '$class'})):put(Target_N66612, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), getInstance(), "set", E) end)(erlang:get({This, logUtil})),
            throw({'$return', undefined})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.


show(This, HelpSet) ->
        try
            HelpBroker = (erlang:get({HelpSet, '$class'})):createHelpBroker(HelpSet),
            (erlang:get({HelpBroker, '$class'})):setLocation(HelpBroker, erlang:get({This, point})),
            (erlang:get({HelpBroker, '$class'})):setSize(HelpBroker, erlang:get({This, dimension})),
            (fun(Target_N66875) -> (erlang:get({Target_N66875, '$class'})):actionPerformed(Target_N66875, erlang:get({This, contextSensitiveHelpActionEvent})) end)('DisplayHelpFromSource':new(HelpBroker)),
            (fun(Target_N66932) -> (erlang:get({Target_N66932, '$class'})):putF(Target_N66932, "CSH Action", getInstance(), "show") end)(erlang:get({This, logUtil}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (fun(Target_N66986) -> (erlang:get({Target_N66986, '$class'})):put(Target_N66986, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), getInstance(), "show", E) end)(erlang:get({This, logUtil}))
        end.

main(Args) when (is_tuple(Args) orelse Args =:= undefined) ->
        try
            JavaHelpUtil = 'JavaHelpUtil':getInstance(),
            (erlang:get({JavaHelpUtil, '$class'})):show(JavaHelpUtil, (erlang:get({JavaHelpUtil, '$class'})):getHelpSet(JavaHelpUtil, "G:/mnt/bc/mydev/working/automation/InputAutomationJavaApplication/AllBinaryInputAutomationHelp/AllBinaryInputAutomation.hs"))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            ok
        end.

