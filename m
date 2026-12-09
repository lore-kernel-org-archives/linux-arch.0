Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796847511;
	b=JTas3sjQgP50z6Y/x3frt9A8sFuCjT9Wv2kpB7HP7LodojchsfrfRe6LoAuV/1kJg8+i
	 Pl29aE3p6mydQ2JII7OuW79vCz2m7acXrlhbNGEe4SywdcjBazU7pYzUnxtjFHkg23YRp
	 CpwoC644CkGPTMsWv3uDJZ/BMvlR09mvWn/DCDiZ8tfkS+vqFDZQcxGlTrnsA/msijqvr
	 gKoz8H/PvZNKsykjm03APWkwZJhOy/Fr2BS+Wq9WileqclinypprWHgd8FGcMEhPW3ttC
	 fT6vI6vtAJtYHxwqCfFRnBBMNY1flhk6iqjJ8MbNzpNaoKqVhCA1+TtN8NvW4FT5DNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796847511;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=eDKjkOqFPH0ltj0ammVMLyLki3DMa0VEgheYuXe/00c=;
	b=Y7x3QHLR414a8SA5sPIJ0yxIQoaiUpTx/CYTY3UnPWe+zuhbtUADAnm47fAd6r0GpYZP
	 rAlfbnkzHvfoBGfrkpQgnemlbw5c+eNwXaCnBpFOZxojQVdL77kxeHDx/WqfZV2vbVLYh
	 nlyZt9C2dWWCqwwnKDBrLdZhnTInn+Zwd/hUwRfyd1Vyr0ncml6ie9dw3wiKolDajhB2e
	 vXmHw6jAdr9baWUqKxaF2NDyqh7qEZQXZZvKav80vFm2gECxEHuxdigdM4bInKK2gqznV
	 1IfiyZzIh5VlNOdc8pTw3v6P6zRcGpctwr2z6UhRppDeinH8acwgOfqPa0RmaWQZ+NA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIJAgWoP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77F17606A31A;
	Wed,  9 Dec 2026 20:18:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iIJAgWoP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E53191F0092B;
	Wed,  9 Dec 2026 20:18:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796847511;
	bh=eDKjkOqFPH0ltj0ammVMLyLki3DMa0VEgheYuXe/00c=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=iIJAgWoP03aKivF8AIve0JvrEarQk49sPK1vif/reS9kFGU1IrKSgpXQ0zAqifcqa
	 1gIti6a9o8NItokGO1U0nLGzWBQyifFRVO5DLl5PO+nAe7q5VA+TOsHj+Qf+GXhWTt
	 CGB12cYZ0V+nrqBTJsqSJKgkrM3r1df7yCqxcDr86QM6xgwX+VTjwXU2Zt7/q1aKon
	 QpqKUKTD1wOBaF4s+rT8Z6KxOEdwPVP7sVkrW9ioWzuyKuBk+4/AeqvRfIIUAiqmAW
	 7NqwN5UCgu+BctSZGJ/OFhg9qhgZyAJeq9zhcPiFZoxb/2ikvdS8Xx4Wz3Ud8aumlP
	 QqDxCFrn0fvLQ==
Message-ID: <1c1729d4-a281-4294-986a-eaf79308ffaf@kernel.org>
Date: Wed, 9 Dec 2026 20:18:21 +0000
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux & module
 BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>,
 Alexei Starovoitov <alexei.starovoitov@gmail.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
 linux-doc@vger.kernel.org, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>,
 Randy Dunlap <rdunlap@infradead.org>, Sami Tolvanen
 <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
 Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com> <87pkvb4pz7.fsf@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <87pkvb4pz7.fsf@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/8/26 5:55 PM, Stephen Brennan wrote:
> Hi Alexei,
> Thanks for taking a look so quickly.
> 
> "Alexei Starovoitov" <alexei.starovoitov@gmail.com> writes:
>> On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
>>> Since this extra BTF data is not expected to be frequently used, we need
>>> a way to have it enabled without costing much system memory. We use the
>>> same tristate approach as was introduced for BTF inline call site info:
>>> a new "vmlinux.global" sysfs file is created. The data itself can be
>>> built-in, or built as a module which is loaded on demand.
>>
>> Let's put the VARs into .BTF.inline instead.
>> vmlinux.inline is loaded on demand already.
>> Then no need for the 2nd tristate, ko, ELF section and sysfs file.
>> The kernel code doesn't change, and the next kind of debug info can go
>> there too.
> 
> That seems reasonable. I agree there's a cost to adding each new sysfs
> file (especially per-module).
> 
> It is disappointing to lump it in with the vmlinux.inline data, since
> users lose out on the fine-grained control over which data they keep in
> memory. Put bluntly, it's a harder sell to dedicate 13 MiB than it is 2
> MiB.
> 

Would it be doable I wonder to keep variable info in the .BTF.global section
that is associated with the vmlinux inline .ko? (we could rename the module
without affecting the user-visible sysfs representation if needed). Then
it would just operate as parallel split BTF relative to vmlinux BTF and users
would just have to read the 2Mb of variable-related info without having to
parse the full 10Mb of inline data.

We'd need to add a BTF_GLOBAL_LINK and second --btf_link specifying
.BTF.global.link:<carrier>:vmlinux.BTF.global to ensure we record the
size+SHA (to allow us to create the sysfs representation prior to loading
the module), but seems possible.

Downside vs a separate module is that we incur the load size including inline
info too, but upside is it's a single module containing vmlinux extra BTF
info. 

> But so long distros are willing to set it to =m, then I suppose that's
> fine. Drgn can even load the data from the module file on-disk to avoid
> consuming the memory. Incidentially, in testing I noticed that Fedora
> rawhide enabled DEBUG_INFO_BTF_INLINE=y, which surprised me. I wonder if
> they will keep it that way?
> 
>> Also drop DATASECs. kallsyms has the addresses.
>> Without the offsets there is nothing to dedup, nothing overlaps, and
>> kallsyms can stay where it is.
> 
> This is what CTF does in Oracle UEK: it maps variable name to type, but
> not memory location. We use kallsyms to lookup the location.  It's...
> totally workable, and I'd be happy enough if that was the way forward.
> For a debugger, it's ugly and a hack. But then again, debugging with
> BTF, kallsyms, and ORC was already an ugly hack!
> 
> I chose to implement DATASECs because they did add some value:
> 
> * They provide a mechanism to distinguish between multiple same-named
>   variables (e.g. from different CUs). Even if a two same-name VARs are
>   both in ".data", their btf_var_secinfo entries distinguish which type
>   applies to which memory location. This ensures that the debugger never
>   confuses the two variables' types. (Though without a mechanism to
>   associate one definition with a CU filename... users don't really see
>   much benefit, because they can't specify WHICH variable by that name
>   they want.)
> 
> * Knowing the datasec for certain variables helps understand how to
>   handle them. EG percpu variables, initdata. In practice, this isn't
>   really a huge deal though.
> 
> That said, the trade-off of that small value vs the added complexity is
> not worth it, you're right. And I don't think I had considered that we
> could just filter out the DATASECs in resolve_btfids, so this change
> wouldn't even require a pahole update.
> 
>> The cost: a debugger that needs only the VARs loads 11.6 MiB more.
>> The name .inline doesn't fit then. It's new in 7.4, so it can still be
>> renamed. The diff doesn't do that.
> 
> I can come back with a pared down version of the series according to
> your feedback. It shouldn't take long. The main complexity will be in
> updating my drgn code to handle the different BTF data.
> 
> Thanks,
> Stephen
> 
>> It replaces the whole series:
>>
>> diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
>> index 1d35a99..caad9e7 100644
>> --- a/lib/Kconfig.debug
>> +++ b/lib/Kconfig.debug
>> @@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
>>  	  Generate compact split BTF type information for kernel modules.
>>  
>>  config DEBUG_INFO_BTF_INLINE
>> -	tristate "Provide information about inline sites in BTF"
>> +	tristate "Provide information about inline sites and variables in BTF"
>>  	default n
>>  	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
>>  	select DEBUG_INFO_BTF_MODULES if MODULES
>> @@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
>>  	  These sections contain split BTF relative to the kernel or module BTF
>>  	  and are made available in /sys/kernel/btf with a ".inline" suffix.
>>  	  The information describes inline locations and how to retrieve their
>> -	  associated parameters.
>> +	  associated parameters. It also has the types of global variables.
>>  
>>  config MODULE_ALLOW_BTF_MISMATCH
>>  	bool "Allow loading modules with non-matching BTF type info"
>> diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
>> index 8cd8c88..7c2513a 100644
>> --- a/scripts/Makefile.btf
>> +++ b/scripts/Makefile.btf
>> @@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
>>  
>>  btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
>>  ifneq ($(btf-inline),)
>> -btf-inline-feat := inline
>> +btf-inline-feat := inline,global_var
>>  pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
>>  endif
>>  
>> diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
>> index 5d307d7..5f61d27 100644
>> --- a/tools/bpf/resolve_btfids/btf_colors.c
>> +++ b/tools/bpf/resolve_btfids/btf_colors.c
>> @@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
>>  	for (i = start_id; i < type_cnt; i++) {
>>  		if (colors[i] != BTF_COLOR_LOC)
>>  			continue;
>> +		/* VARs are enough, kallsyms has the addresses */
>> +		if (btf_is_datasec(btf__type_by_id(src, i)))
>> +			continue;
>>  		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
>>  		if (err < 0)
>>  			goto out;
>> diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
>> index 919b301..1ea5671 100644
>> --- a/tools/bpf/resolve_btfids/main.c
>> +++ b/tools/bpf/resolve_btfids/main.c
>> @@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
>>  	case BTF_KIND_LOC_PARAM:
>>  	case BTF_KIND_LOC_PROTO:
>>  	case BTF_KIND_LOCSEC:
>> +	case BTF_KIND_VAR:
>>  		return false;
>> +	case BTF_KIND_DATASEC:
>> +		/* The verifier needs percpu variables only */
>> +		name = btf__name_by_offset(obj->btf, t->name_off);
>> +		return !strcmp(name, ".data..percpu");
>>  	default:
>>  		/*
>>  		 * Ordinary types stay in base btf even if only inline records use them.
>> @@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
>>  	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
>>  	if (!worklist)
>>  		return -ENOMEM;
>> -	/* First, mark all types reachable from LOC BTF entries. */
>> +	/* First, mark all types reachable from LOC BTF entries and variables. */
>>  	for (i = start_id; i < type_cnt; i++) {
>>  		const struct btf_type *t = btf__type_by_id(btf, i);
>>  
>> -		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
>> +		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
>> +		    !btf_is_var(t) && !btf_is_datasec(t))
>>  			continue;
>>  		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
>>  	}
>>
>> pw-bot: cr
> 

