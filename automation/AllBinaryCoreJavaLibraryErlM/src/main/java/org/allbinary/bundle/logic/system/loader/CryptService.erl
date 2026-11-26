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
% package org.allbinary.bundle.logic.system.loader
% import java.io.ByteArrayInputStream
% import java.io.InputStream
% import org.allbinary.globals.Globals
% import org.allbinary.globals.URLGLOBALS
% import org.allbinary.gui.dialog.BasicTextJDialog
% import org.allbinary.gui.dialog.ExitCloseListener
% import org.allbinary.logic.communication.log.LogUtil
% import org.allbinary.logic.system.security.AbCryptUtil
% import org.allbinary.logic.system.security.AbKeys
% import org.allbinary.logic.system.security.licensing.AbeClientInformationInterface
% import org.allbinary.logic.system.security.licensing.AbeLicenseInterface
% import org.allbinary.logic.system.security.licensing.AbeLicenseInterfaceFactory
% import org.allbinary.logic.system.security.licensing.AbeNoLicense
% import org.allbinary.logic.system.security.licensing.LicensingException
% import org.allbinary.string.CommonStrings

-module('CryptService').
-allbinary_package('org.allbinary.bundle.logic.system.loader').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    erlang:put({This, logUtil}, 'LogUtil':getInstance()),
    erlang:put({This, commonStrings}, 'CommonStrings':getInstance()),
    erlang:put({This, abCryptUtil}, 'AbCryptUtil':getInstance()),
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This),
        (fun(Target_N66234) -> (erlang:get({Target_N66234, '$class'})):init(Target_N66234, (fun(Target_N66259) -> (erlang:get({Target_N66259, '$class'})):getClassLoader(Target_N66259) end)(erlang:get({This, '$class'})), "./") end)('Globals':getInstance()),
        (fun(Target_N66288) -> (erlang:get({Target_N66288, '$class'})):putF(Target_N66288, allbinary_java:string_concat(["Set Globals: ", 'URLGLOBALS':getWebappPath()]), This, erlang:get({erlang:get({This, commonStrings}), 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil})).

getDecryptedInputStream(This, AbeClientInformation, Name, InputStream) when (is_list(Name) orelse Name =:= undefined) ->
        try
        try
            Key = (fun(Target_N66406) -> (erlang:get({Target_N66406, '$class'})):getKey(Target_N66406, AbeClientInformation, Name) end)('AbKeys':getInstance()),
            Decrypted = (fun(Target_N66483) -> (erlang:get({Target_N66483, '$class'})):decrypt(Target_N66483, InputStream, Key) end)(erlang:get({This, abCryptUtil})),
            throw({'$return', 'ByteArrayInputStream':new(Decrypted)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            (erlang:get({This, '$class'})):showLicenseDialog(This, AbeClientInformation, E)
        end,
        undefined
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

showLicenseDialog(This, AbeClientInformation, E) ->
        try
            (fun(Target_N66822) -> (erlang:get({Target_N66822, '$class'})):put(Target_N66822, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E) end)(erlang:get({This, logUtil})),
            BasicTextJDialog = 'BasicTextJDialog':new(allbinary_java:to_string(E)),
            try
                AbeLicenseInterface = (fun(Target_N66985) -> (erlang:get({Target_N66985, '$class'})):getLicenseInstance(Target_N66985, AbeClientInformation) end)('AbeLicenseInterfaceFactory':getInstance()),
                case (AbeLicenseInterface =/= 'AbeNoLicense':getInstance()) of
                    true ->
                    case (erlang:get({AbeLicenseInterface, '$class'})):isValid(AbeLicenseInterface) of
                        true ->
                        (erlang:get({BasicTextJDialog, '$class'})):setText(BasicTextJDialog, "Subscription Invalid");
                        false -> ok
                    end;
                    false -> ok
                end
            catch _:E2 when E2 =/= '$break', E2 =/= '$continue', (not is_tuple(E2) orelse element(1, E2) =/= '$return') ->
                (fun(Target_N67145) -> (erlang:get({Target_N67145, '$class'})):put(Target_N67145, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E2) end)(erlang:get({This, logUtil}))
            end,
            (erlang:get({BasicTextJDialog, '$class'})):addCloseListener(BasicTextJDialog, 'ExitCloseListener':new()),
            (erlang:get({BasicTextJDialog, '$class'})):setVisible(BasicTextJDialog, true)
        catch _:E3 when E3 =/= '$break', E3 =/= '$continue', (not is_tuple(E3) orelse element(1, E3) =/= '$return') ->
            (fun(Target_N67316) -> (erlang:get({Target_N67316, '$class'})):put(Target_N67316, erlang:get({erlang:get({This, commonStrings}), 'EXCEPTION'}), This, erlang:get({erlang:get({This, commonStrings}), 'INIT'}), E3) end)(erlang:get({This, logUtil}))
        end.

