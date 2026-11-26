% Generated Code Do Not Modify
% package org.allbinary.business.advertisement
% import org.allbinary.logic.string.StringUtil

-module('AppNameLicensingAdConfiguration').
-allbinary_package('org.allbinary.business.advertisement').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).
-allbinary_super(['AdConfiguration']).

'$handle_undefined_function'(Function, Arguments) ->
    apply('AdConfiguration', Function, Arguments).

init_fields(This) ->
    ok.


new() ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This),
    This.

'$init'(This) ->
        'AdConfiguration':'$init'(This, array:from_list([erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'}), erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})])),
        init_fields(This).

