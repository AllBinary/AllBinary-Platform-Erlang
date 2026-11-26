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
% package org.allbinary.logic.system.security.licensing
% import org.allbinary.logic.string.StringMaker
% import org.allbinary.logic.system.security.licensing.registration.RegistrationConfiguration
% import org.allbinary.string.CommonSeps
% import org.allbinary.string.CommonStrings
% import org.allbinary.util.ABHashtable

-module('MobileClientInformation').
-allbinary_package('org.allbinary.logic.system.security.licensing').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AbeClientInformation']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AbeClientInformation', Function, Arguments).

static_init() ->
    erlang:put({?MODULE, 'DESC'}, "Mobile"),
    erlang:put({?MODULE, 'ANDROID_DESC'}, allbinary_java:string_concat(["Android", erlang:get(allbinary_java:static_key('MobileClientInformation', 'DESC'))])),
    ok.

init_fields(This) ->
    ok.


new(Name, Version, SpecialName, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Name, Version, SpecialName, ShortName),
    This.

'$init'(This, Name, Version, SpecialName, ShortName) when (is_list(Name) orelse Name =:= undefined), (is_list(Version) orelse Version =:= undefined), (is_list(SpecialName) orelse SpecialName =:= undefined), (is_list(ShortName) orelse ShortName =:= undefined) ->
        'AbeClientInformation':'$init'(This, Name, Version, (fun(Target_N65889) -> (erlang:get({Target_N65889, '$class'})):toString(Target_N65889) end)((fun(Target_N65896) -> (erlang:get({Target_N65896, '$class'})):append(Target_N65896, (fun(Target_N65971) -> (erlang:get({Target_N65971, '$class'})):get(Target_N65971) end)('PartnerIdentifierFileUtil':getInstance())) end)((fun(Target_N65903) -> (erlang:get({Target_N65903, '$class'})):append(Target_N65903, erlang:get({'CommonSeps':getInstance(), 'SPACE'})) end)((fun(Target_N65910) -> (erlang:get({Target_N65910, '$class'})):append(Target_N65910, SpecialName) end)('StringMaker':new())))), ShortName),
        init_fields(This),
        String = (erlang:get({This, '$class'})):getSpecialName(This),
        Number = string:slice(String, (string:length(String) - 1)),
        case ('Integer':getInteger(Number) =:= undefined) of
            true ->
            (erlang:get({This, '$class'})):setHardSale(This, false);
            false -> ok
        end,
        CommonStrings = 'CommonStrings':getInstance(),
        case (erlang:get({This, '$class'})):isHardSale(This) of
            true ->
            (fun(Target_N66331) -> (erlang:get({Target_N66331, '$class'})):putF(Target_N66331, "Use Hard Coded Selling", This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}));
            false ->
            (fun(Target_N66275) -> (erlang:get({Target_N66275, '$class'})):putF(Target_N66275, "Don't Use Hard Coded Selling", This, erlang:get({CommonStrings, 'CONSTRUCTOR'})) end)(erlang:get({This, logUtil}))
        end.

toHashtable(This) ->
        Hashtable = 'AbeClientInformation':toHashtable(This),
        RegistrationConfiguration = 'RegistrationConfiguration':getInstance(),
        (erlang:get({Hashtable, '$class'})):put(Hashtable, erlang:get({RegistrationConfiguration, 'NAME'}), (erlang:get({RegistrationConfiguration, '$class'})):getRegistrationCode(RegistrationConfiguration)),
        Hashtable.

