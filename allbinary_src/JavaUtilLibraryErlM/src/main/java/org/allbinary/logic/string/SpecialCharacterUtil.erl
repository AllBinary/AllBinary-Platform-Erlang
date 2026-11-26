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
% package org.allbinary.logic.string
% import java.util.HashMap
% import org.allbinary.logic.StdUtil
% import org.allbinary.logic.io.path.AbPathData
% import org.allbinary.logic.math.MathData
% import org.allbinary.string.CommonPhoneStrings
% import org.allbinary.string.CommonSeps

-module('SpecialCharacterUtil').
-allbinary_package('org.allbinary.logic.string').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

init_fields(This) ->
    ok.

new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
    init_fields(This).


getHashMap() ->
        CommonSeps = 'CommonSeps':getInstance(),
        CommonPhoneStrings = 'CommonPhoneStrings':getInstance(),
        StringUtil = 'StringUtil':getInstance(),
        HashMap = (fun(Target_N65923) -> (erlang:get({Target_N65923, '$class'})):createHashMap(Target_N65923) end)('StdUtil':getInstance()),
        (erlang:get({HashMap, '$class'})):put(HashMap, "!", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "@", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonPhoneStrings, 'POUND'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "$", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "%", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "^", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'AMPERSAND'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonPhoneStrings, 'STAR'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'PARENTHESIS_OPEN'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'PARENTHESIS_CLOSE'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'DASH'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'UNDERSCORE'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'MathData':getInstance(), 'PLUS'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({CommonSeps, 'EQUALS'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "\\", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "|", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'AbPathData':getInstance(), 'EXTENSION_SEP'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, ",", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "<", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, ">", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "?", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, erlang:get({'AbPathData':getInstance(), 'SEPARATOR'}), erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "~", erlang:get({StringUtil, 'EMPTY_STRING'})),
        (erlang:get({HashMap, '$class'})):put(HashMap, "`", erlang:get({StringUtil, 'EMPTY_STRING'})),
        HashMap.

