Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796712049;
	b=TSJmkCbWGnXHdssjxfA5x2JzRUDn0kTRHvFQf9oVbz++T6P+sjS6PkWWIqgBI1aE8X/5
	 rTTMuq5N5yA6/zHJa42fpc04AFLyu4nPC3+29iPBtcFtS4cGmWeTfj2DJ1jEwHSPfIHin
	 upkFCWC5N0K37/nBhWf4mQMPQUIBJlfaj3tk/K0eeEH0F3AQcTICNWJFAzhGTNXjo8HU9
	 xHPbeO7gU7/+zx0QM53oL0ZgezMC8x4EvFGx9xHBlca+udtGmAVPPJaSxSgdDFgE98BcB
	 Us7E6Da8ycnQ5Yqr6pqJvM259nyzPULf6UHzFIDDWS85addL6EtkCyDizyPa652z7Mw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796712049;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	b=Q8r9rMCqmuAfTFqXXjnwcRCE/KaPTXFZZ+CSeViw4JQWq3g8fCiQguepAdFtFESAGkM6
	 VrGBlc5AJ2ISgEK5SDkpTDUiIYlAtg79aJTkWNkBT/u21gYAAv3T156QRV4bkiXne7NvQ
	 AZEzO2zbdfnb92R9Fb73FdgW6Y4dP9j0JyiNstIjpAGPvxAp3fABBpPjk2jmHTI/NJMP3
	 B+ey/bDfxzTRRl1FpiEJ2u7VB/btMsg2YeIWLSRxPbaR/ULQOBesMt15lfy/JfLK5ngem
	 r3tvzyjJl3KjWv3W37VY1LUNC5xQvIOHMjdeoDcL2cxmBDJE6ZoUOBrXoQdWHnrhZgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="j0G/ol7B";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD7C2606A31D;
	Tue,  8 Dec 2026 06:40:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=j0G/ol7B
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8CF621F0092B;
	Tue,  8 Dec 2026 06:40:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796712049;
	bh=Y8ItjsHL4DMShyA8sHD6lby4wBnXWFz+K03I2fan3aU=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=j0G/ol7BPobwclH3/Lz5Z5KNI4bh7LyS1p6j/Js4vTFbNnbkFh9lG8ZwLdnRiB52x
	 mlC8c11fO8SkNZip+O8AT+WJn/n+xaEq0lglHFM3grn+V3SZ2VxZ06RWKZDZNqWt0F
	 slSoDkZE1kPY5NQONp3qMsQjTv2fziTmCnWSQDdBuDhT80KnekD8Sf5YqseznwEpVj
	 Zr4LDjrv0hvzFzODgzFFjbzvS1uQe0BRBj0IrKpWJ40Qa+mZQj1eY7KMyiAPoTt+ZE
	 /3V6esQlOgXBKH4b4BLDeumk7VbSGgix34xkLpUqzuZI10ESdpCKa2wtOSzZ8Kmjyh
	 I7pB8kchjKdKQ==
Message-ID: <eefbe298-44f4-4be9-a866-8ca61df206df@kernel.org>
Date: Tue, 8 Dec 2026 07:40:39 +0100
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
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
 =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>,
 Alexander Gordeev <agordeev@linux.ibm.com>,
 Andrew Morton <akpm@linux-foundation.org>, Andy Lutomirski
 <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Borislav Petkov <bp@alien8.de>, Brendan Jackman <brendan.jackman@linux.dev>,
 Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>,
 David Hildenbrand <david@kernel.org>,
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
 Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
 Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett"
 <liam@infradead.org>, Lorenzo Stoakes <ljs@kernel.org>,
 Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>,
 Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>,
 Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>,
 Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>,
 Vasily Gorbik <gor@linux.ibm.com>, Vlastimil Babka <vbabka@kernel.org>,
 Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org,
 linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com> <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
Content-Language: fr-FR
From: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
In-Reply-To: <axasUJOknSdOWZfc@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit



Le 07/12/2026 à 13:53, Mike Rapoport a écrit :
> On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
>>
>>
>> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
>>> On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
>>>> On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
>>>>> set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
>>>>> inittext section writable").
>>>>>
>>>>> Remove it.
>>>>>
>>>>> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
>>>>> ---
>>>>>    arch/s390/include/asm/set_memory.h | 1 -
>>>>>    1 file changed, 1 deletion(-)
>>>>
>>>> I'd rather keep it, since it would be useful for execmem_force_rw(), which
>>>> is doing set_memory_nx() + set_memory_rw(), which could be replaced with
>>>> set_memory_rwnx().
>>>>
>>>> set_memory*() calls are quite expensive on s390 (I guess that's true for all
>>>> architectures). Collapsing calls doesn't seem to be the worst idea.
>>>
>>> I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
>>> added on x86 and maybe others as well.
>>>
>>> Since the rework is going to be slow, I can take it from here and post
>>> a more general patch that updates other architectures too.
>>
>> RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> 
> True, but the essence is the same :)
> And I like RISCV name better.
>   
>>>> Something like the below maybe?
>>
>> Yes would be nice to just do like for set_memory_rox(), with a fallback in
>> include/linux/set_memory.h
> 
> I'm rather thinking that all architectures that support set_memory should
> have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
> include/linux/set_memory.h will be empty.

For powerpc I'm fine adding set_memory_rw_nx() , it already has 
set_memory_rox() anyway. Make failure handling easier, avoiding partial 
changes.

Christophe

