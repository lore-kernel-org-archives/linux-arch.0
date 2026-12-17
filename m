Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797538538;
	b=cjd2WduO9thXFm3ZEnvXzbBMTwzODawpmWo7aja+B1UmK2BhjetIrPvbKnX/4JtwyZTw
	 RQ/u8WhtQ1oAWSW0f0Z7Ja1XZNQ5hG34btDdtY+pcjV6jHYreFdRj6sOzu5IGoUdXn2Q5
	 FNZTjRfl7x4VQoPN+vHpOy3zcPxhhqOfsGLF3ZibmFyAXcQAWkcu+HDHOGeHxmvBJIqLL
	 O8vldrrm5wsVf6tPWfzfByQaG3J4J0G2OIMY8QiPF5/aqIopRU2Em9xZHjwJYPHqDLKY5
	 5kWtDsFh+0aeH2oGf5b8NekZNEGTe2yRErpfCU3qFw1b/hbNmf4t1s6WIkdLQkfXF3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797538538;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=DLgTb5Z5w3aWwSFpympro8p6jaY0O8LJHhocX+4X7KM=;
	b=FpiaZ3ByEjovxiS6PCz1cCVXApUWC5KFA6C1aZZqdSjRapO5Mrsz55KYC1hAbkVDrxoQ
	 HUqzTxNkw7r8Vicb1gF/PuaIt3qKRC/5FmQysrLn76rIsS9Cy7tF//BbBVaWeiotcsyoj
	 8fvFo7Lv6Chuzph9dJ0E8CSzdXa4w6rUBVAgg8LV3II7j6KlCpPdwnl4bdNfRR7hg+vjN
	 8cA6PYu/rzzmc8LqCUMTFBKieKFrJxNwLSs3dHp5hlBscksrPz9jiJ8pfumQJegentzze
	 sgnkrlKBI5GOplC3azYOcCHNIfn5a/GfB3LvjJhJNcc+BjXNz3MS2AsR6wuQTzjm5TQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGX17oE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C175C606A31D;
	Thu, 17 Dec 2026 20:15:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cRGX17oE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 29DA11F000D9;
	Thu, 17 Dec 2026 20:15:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797538538;
	bh=DLgTb5Z5w3aWwSFpympro8p6jaY0O8LJHhocX+4X7KM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=cRGX17oEKczm0/RhODlvJwFIQ9tH59ipRwKwNzYpjbhTVyYId4re+/DGzD69Lfbna
	 cVY5I/LpPq0ckaZSWE3waXt2Pxv9Q29wLre6+lLSplDQ+9wsWetxrK7sn0eAk3yRLe
	 Dpeaeuiosjc3LBpKwlFOu+qDTzYtODz5QywRfxg/7Wy6FoyNnzmcpXk3KDAQn7mRJR
	 B61+1wnfq41ZEoTtA/YnuQ/1Txi4S8YKrACaGaIfMwP//qPM5Wci3qU7xL4JlBJi8M
	 QiWQ7XooL2BCQnkdHj4ZEcdeo9MR7WIh4B8P4hW2u9uI4lStMY6LN1WbU8RqDDsw3u
	 sZ7svWHfGaw7A==
Message-ID: <a2d8d558-2298-48b3-9369-f8638a6fb6c0@kernel.org>
Date: Thu, 17 Dec 2026 20:15:30 +0000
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
Subject: Re: [PATCH bpf-next v2 2/3] resolve_btfids: drop non-percpu DATASEC
To: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Omar Sandoval <osandov@osandov.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Sami Tolvanen <samitolvanen@google.com>,
 Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
 <20261217083203.680771-3-stephen.s.brennan@oracle.com>
 <00151f39-6685-4a05-9074-e092b1c9b442@kernel.org> <87wlp73cen.fsf@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <87wlp73cen.fsf@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:00 PM, Stephen Brennan wrote:
> Alan Maguire <almagui@kernel.org> writes:
> 
>> On 12/17/26 8:31 AM, Stephen Brennan wrote:
>>> When global_var is enabled by pahole, DATASECs are emitted for
>>> non-percpu sections. The percpu DATASEC is required for the verifier in
>>> the kernel, but the other DATASECs only serve to provide the locations
>>> of global variables, which are already provided by kallsyms.
>>>
>>> There can be ambiguities when there are multiple variables sharing the
>>> same name (e.g. static globals), because we don't know which symbol each
>>> VAR is associated with. DATASEC can provide the association between a
>>> VAR and the memory address, so there is an argument to be made for
>>> retaining DATASEC.
>>>
>>> However, even with DATASEC providing that association, unless we know
>>> the CU where the static global is defined, we cannot meaningfully
>>> resolve ambiguities between static globals. In practice, there are quite
>>> few overlaps in global variables that debuggers care about: the naive
>>> approach of matching a kallsyms entry with a VAR works well.
>>>
>>> So for now, filter out non-percpu DATASEC entries. To do this, add a
>>> color for types to be dropped entirely from BTF. Use the existing
>>> splitting and remapping machinery when types need to be dropped. Special
>>> care needs to be taken for remap(): now that types can be dropped, it's
>>> possible for a type_id from the source BTF to have no type_id in the
>>> output. This error (filtering a type which others depend on) should be
>>> caught to future-proof things.
>>>
>>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>>
>> Apologies if this recaps some of the previous conversation, but there
>> are a few cases I'd worry about when we leave out DATASECs for VARs. 
>> From an LLM-based investigation for numbers, there are a few situations 
>> where added DATASEC info could help.
>>
>> Situation: Same name, different types, same size
>> Example: max_cstate, dev_attr_online, generic_device_ids
>> vmlinux: 7 names/14 vars
>> modules: 9 names/18 vars
>> Does DATASEC help?: Yes
>> Notes / alternative: Wrong type layout. For structs, reads are fault-safe probe loads, so
>>   no crash.
>>
>> Situation: Same name, different types/sizes
>> Example: energy_perf_strings, erratum_1386_microcode, ops;
>>   module: aoe.ko:kts, ccp.ko:dev_vdata
>> vmlinux: 72 names
>> modules: 42 names/93 vars in 19 modules
>> Does DATASEC help?: Yes
>> Notes / alternative: This one matters for safety. If libbpf picks a larger VAR than the
>>   object kallsyms returns, the verifier grants a PTR_TO_MEM larger than the object, read
>>   with plain loads.
>>
>> So in other words, we can match name to type via DATASEC <VAR BTF id, section address offset>
>> pair for cases of identical name, different type. Now this doesn't help a tracer pick which one
>> of these to use, but at least the one picked can have the type layout consistent with its address,
>> and a tracer could display the address/type mapping for the above ambiguous var cases if needed.
>>
>> So it can always be future work of course, but I think DATASEC would definitely help for
>> cases like these.
> 
> Just to be sure I understand the concern, suppose we have these
> variables:
> 
>     // kernel/bar.c
>     static int foo = 42;    /* memory address 0x2000 */
>     // kernel/baz.c
>     static char foo = 's';  /* memory address 0x1000 */
> 
> Since (vmlinux) kallsyms are sorted by memory address, a kallsyms lookup
> for "foo" returns the address of char foo from kernel/baz.c. You could
> try to use an untyped ksym to access foo in BPF code:
> 
>     extern const void foo __ksym;
> 
>     int value;
>     long err = bpf_probe_read_kernel(&value, sizeof(value), &foo);
> 
> Libbpf would reject this because the kallsyms scan would return multiple
> matches for "foo" with different addresses. Though, even if libbpf
> allowed this, it is using the bpf_probe_read_kernel() API rather than a
> direct load.
> 
> So your concern is with typed ksyms. The idea is that this code would
> get loaded, and then the verifier would lookup "foo" with kallsyms and
> return the first match.
> 
>     extern const int foo __ksym;
>     
>     int value = foo;
> 
> This one, libbpf would be happy with, but the "foo" type would get
> resolved to whichever VAR ID came first in the kernel's BTF with a
> matching name. Not great, since this could resolve to the int or the
> char. Libbpf does a compatibility check, but allows any int type
> regardless of width here. If the two variables had different type kinds,
> libbpf would likely reject the program.
> 
> When the program is loaded, the kernel would match "foo" to the first
> kallsyms name match (the one with the lowest address). Which, in our
> imagined scenario, is the char. Then the verifier would compare the read
> size against the size of the VAR which libbpf selected earlier. If
> libbpf chose the char, then the verifier would reject the program. If
> libbpf chose the int, then the verifier would load the program, allowing
> it to read 4 bytes from the 1-byte bar variable from baz.c.
> 
> 
> While I had definitely considered ambiguities (as discussed in this
> patch and the cover letter), I was only really thinking from the
> perspective of a debugger. I had not considered the impact on typed
> ksyms in BPF. Putting the VARs in the kernel makes them immediately
> available for typed ksyms to use. That makes BPF less safe so I do agree
> this needs fixing.
> 
> My preferred approach would be for the kernel to reject typed ksyms
> which refer to ambiguous names, and continue with omitting the
> (non-percpu) DATASEC. How does that sound?
> 
> Retaining the DATASEC wouldn't fully solve this problem. Assume we
> provide a way for the verifier to know the runtime base address of each
> DATASEC (it doesn't currently know that today). Then, we could extend
> the verifier to find the matching address for the correct instance of
> the VAR, but there wouldn't yet be a very reliable way for a BPF program
> / libbpf to choose that correct instance (e.g. by CU name). We'd be
> adding a bunch of duplicate kallsyms information for a small bit of
> added safety, but BPF programs wouldn't be able to take advantage of it.
> Tracers would be able to take advantage of it for formatting memory,
> which is a good point.
> 
> Resolving the ambiguity is my next step, I just think that adding
> the VARs as they are now is a good idea, so long as we do it safely.
> 

Agreed, we don't need to solve everything now. And because resolve_btfids
is doing the filtering of DATASECs, changing that in the future in conjunction
with verifier changes would be straightforward. Thanks!

Alan
