Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647819;
	b=rnGPXLzQWVOxAyZhFFUktxHpT/Si57wCvRKXu9jqKmYPxfWUrLPXoFp2+8emeHhs7Scw
	 pT7rTM2Flox1JzhpLWnP5lrrLrJxzsPHY8nTaUnAo2VdA2Vq8L16km6S2+Tmh3CZMFHTP
	 4+CT/MG9Te53dclO/Egf3Dg44OZyJJQYrjsbdvtL2MaeQC9P8a7Qyd0xTLi3+cC7rCjiA
	 80pg1oEbLugnCUHwqOwQllXymWwzdynDv+KSJe0ni0Wc27IhBYyRC6XS9yTYE2wYHinGX
	 fwtOh9uvEXlFcgWRcW58WLG+0p7Tq6FVUYDnfCB4kPmug5JgUS4qarHp+xjdVqldKBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647819;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	b=shfuKGA+taKLOTkydo1CO9RImwnmnE8gHP+YmOY2PiD7jbUzKgeHC1Om1QTmEPthlla2
	 b3IEC0b48hhAo3w008vVQ9ipMrLiSpnrkP+J3xyRSfr9mZafMXidn9rO1uKjhBxhQTcnw
	 GC+sRVh9BJ2SpEILBoeIaalrb++bV75I+B9BRFO+spjYcXE6NNMbRcWngYTX7oqjrlgV7
	 iKFZnKKbyJN/JGmO4ab5rri6JWRqXJve8PnknqbMgYaM3U1B9FUzUcCv5RgxOyFBWuNFp
	 8WsVbjRs9YDOAC6VKBjCK63W3bQvu3GOQ5wYdykzyL10NURbY2tb5ASnYnxulo5u02g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67F5A606A321;
	Mon,  7 Dec 2026 12:50:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TxhINCM4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E68E81F00A21;
	Mon,  7 Dec 2026 12:50:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796647819;
	bh=HyiGca2yc9/wW0/jZsz9VBO2DSd0Q+REmDbWG6oB57s=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=TxhINCM4Lp5R9fjhvwBscrH2Ipx6cpsyRqfwTsWhP/VYEISGKKGZ5WwSWOpL+0trQ
	 AmicyryTZCu/SEx3YlJeRcKmTTsm4TOET7MKcUb0USos5O9oR1ABAfJSn9EkCd+Pf0
	 wM9P9z6qzQb5FPT/q7VjhWH0llnogNKkmY+M8QcFkk5STfSBL+vc8Hh/O7W42E07NH
	 dK94AVkW4hPIthXHo5dG4oVVAV/kaChmSpsb5tx4dIcYVBu/amh0kK6/BdF6SwrT5I
	 NhIWzTA3foIbonWTfrrlpxrE8k2eUdUdKH4X988Vx4BSpfaujpYhM10d8z5kFKFHko
	 uYPh8TcGNY0kw==
Date: Mon, 7 Dec 2026 14:50:03 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Huacai Chen <chenhuacai@kernel.org>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 34/54] LoongArch: stop pretending LoongArch
 supports set_direct_map APIs
Message-ID: <axare3cN4vYu_p-a@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-34-723f1e33c3d8@kernel.org>
 <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAAhV-H7jvB2MDa6OsmQBd0zoniYU44b2yvJgtj67Ys6-5957Dg@mail.gmail.com>

Hi Huacai,

On Fri, Dec 04, 2026 at 02:44:16PM +0800, Huacai Chen wrote:
> Hi, Mike,
> 
> On Thu, Nov 26, 2026 at 7:19 PM Mike Rapoport (Microsoft)
> <rppt@kernel.org> wrote:
> >
> > LoongArch selects ARCH_HAS_SET_DIRECT_MAP and implements set_direct_map*()
> > APIs to allow coexistence of hibernation with KFENCE, see
> > commit f04de6d8f252 ("LoongArch: Add ARCH_HAS_SET_DIRECT_MAP support").
> >
> > However, LoongArch does not have page tables for its direct map to begin
> > with. It maps the physical memory with a hardware window, so there is no
> > way to change the permissions of an individual page there.
> >
> > Protection of KFENCE pages is handled outside the direct map: they are
> > mapped in the dedicated address space area and their virtual address is
> > explicitly set with set_page_address() to keep page_address() working for
> > those pages.
> >
> > Selecting ARCH_HAS_SET_DIRECT_MAP enables secretmem on LoongArch, although
> > without the actual ability to modify the direct map, secretmem becomes a
> > limited memfd and does not provide the security it promises.
> >
> > After the rework of the temporary mappings in the hibernation code [1],
> > there is no need for LoongArch to pretend it supports direct map
> > operations.
> >
> > Remove the set_direct_map*() implementation and stop enabling
> > ARCH_HAS_SET_DIRECT_MAP.
> I want to keep it.
> 
> Yes, for now LoongArch does not have page tables for its direct map.
> The major reason is PALEN and VALEN are both 48, which means the
> virtual address space cannot cover all physical memory in its direct
> map and have a vmalloc space at the same time (unless enable HIGHMEM
> for 64bit, but that is a disaster).

Nobody is going to enable HIGHMEM for 64 bit. Even 32-bit support is
gradually being phased out.
 
> Things will change, new generations of our processor will support VA52
> or VA56, then we can move the direct map to the page table mapped
> area.
> 
> Current set_direct_map_* API needn't change, in future the direct map
> will be above vm_map_base.

Yeah, with the direct map above vm_map_base  it makes sense :)

I'm going to drop this patch from the next version of conversion of
loongarch to the generic core.

> Huacai

-- 
Sincerely yours,
Mike.
