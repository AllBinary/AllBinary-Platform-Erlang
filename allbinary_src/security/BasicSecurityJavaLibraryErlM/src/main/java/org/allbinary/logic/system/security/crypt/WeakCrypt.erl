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
% package org.allbinary.logic.system.security.crypt
% import org.allbinary.TsUtil
% import org.allbinary.logic.communication.log.PreLogUtil
% import org.allbinary.logic.string.StringUtil
% import org.allbinary.logic.system.security.crypt.jcehelper.AbCrypt
% import org.allbinary.logic.system.security.crypt.jcehelper.KeySpecFactory
% import org.allbinary.string.CommonStrings

-module('WeakCrypt').
-allbinary_package('org.allbinary.logic.system.security.crypt').
-compile([export_all, nowarn_export_all, nowarn_unused_vars, nowarn_shadow_vars]).

static_init() ->
    erlang:put({?MODULE, keys}, array:from_list(["qwres6qewrupoi1132790jfahleavi89398", "143uk32lngf8675gt1tv9214uvt924ut9u9", "12kvjlvlkv11445v12951v512v9m51295v1", "gampipoiupg4g43y5u238tu2485u20u0932", "a93u5uu02s2d2g3259u4395u409u093u9vu", "nlkxzj90je3mln9l8l89qjf0j3v50j23r9j", "2lk5fn5j23nr8f0233vq35n23jn58vhy843", "9q24334m598t092tkn2iv0982456n425j9g", "5m9uvmt9436243m5v34g09d43i52ki35g99", "n123lr1iubiu2br32lv32rbu23b32ub2rlb", "va0u0iovji2ojpvj2oij22poiu4ov2uv28v", "bkk80gn2v9uc902340ut209pcup0u09utc9", "mn32m32neee23c42fn32nf3mf2n3fn2m3fm", "zcxpozo3423voizupovsijevnv3n33o33n3", "v0345324thv93h03893893vh893v8h3vhzz", "v8na898v8wyef9ty39yv98yaw39yeeyf8ye", "45zd36d34jg09434hfshp8uj9sy8s7cyr78", "b098yy0908vdvh983b2lb327980a76s5e5e", "v90y9v9p8y3r98pagsdgsagyr6y3985yhfh", "vblkzhhzp8yvzi8u4t9856456zy3rv8a388", "da7696023rgf28dssfa98asd879hg32hewe", "afo7d6ffkjb3jr3i34gb24ytuvu3jr3uryf", "4gijvqo8vq984hv984hj5j3511h832hf833"])),
    erlang:put({?MODULE, 'KEYMAX'}, array:size(erlang:get(allbinary_java:static_key('WeakCrypt', keys)))),
    ok.

init_fields(This) ->
    erlang:put({This, tsUtil}, 'TsUtil':getInstance()),
    erlang:put({This, abCrypt}, 'AbCrypt':new(erlang:get({'KeySpecFactory':getInstance(), 'DES'}))),
    ok.


new(Key) when is_integer(Key) ->
    allbinary_java:class_init(?MODULE),
    This = make_ref(),
    erlang:put({This, '$class'}, ?MODULE),
    '$init'(This, Key),
    This.

'$init'(This, Key) when is_integer(Key) ->
    init_fields(This),
        try
            (fun(Target_N66127) -> (erlang:get({Target_N66127, '$class'})):init(Target_N66127, array:get(Key, erlang:get(allbinary_java:static_key('WeakCrypt', keys)))) end)(erlang:get({This, abCrypt}))
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            CommonStrings = 'CommonStrings':getInstance(),
            'PreLogUtil':putOE(erlang:get({CommonStrings, 'EXCEPTION'}), This, "SuperCrypt(key)", E)
        end.

encrypt(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        try
            Crypted = (fun(Target_N66388) -> (erlang:get({Target_N66388, '$class'})):encrypt(Target_N66388, (fun(Target_N66408) -> (erlang:get({Target_N66408, '$class'})):getByteArray(Target_N66408, Value) end)(erlang:get({This, tsUtil}))) end)(erlang:get({This, abCrypt})),
            throw({'$return', 'DatabaseEncoder':encode(Crypted)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("Encrypt Failed", This, "encrypt", E),
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

decrypt(This, Value) when (is_list(Value) orelse Value =:= undefined) ->
        try
        try
            Decrypted = (fun(Target_N66680) -> (erlang:get({Target_N66680, '$class'})):decrypt(Target_N66680, 'DatabaseEncoder':decode(Value)) end)(erlang:get({This, abCrypt})),
            throw({'$return', allbinary_java:to_string(Decrypted)})
        catch _:E when E =/= '$break', E =/= '$continue', (not is_tuple(E) orelse element(1, E) =/= '$return') ->
            'PreLogUtil':putOE("decrypt Failed", This, "decrypt", E),
            throw({'$return', erlang:get({'StringUtil':getInstance(), 'EMPTY_STRING'})})
        end
        catch throw:{'$return', ReturnValue} -> ReturnValue end.

