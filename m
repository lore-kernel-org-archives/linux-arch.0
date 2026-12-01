Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796119968;
	b=bOlxNF51hNPu0sjtZWuR5J+16Ug9Sv+omAkq7fPi6DBMklpDatXaJjElgCQ49SdkLdWv
	 Vlw5OWxQC12EB5JWfXgpAtX8wnjjHsKyVxhC4G895lzGO4Cv3rE6a59sMolUsiBzIlFv0
	 ssnsx+OfgiSJX2avQaSJj456QQCrLUhSCJsaTIw5X6guoVXgVUASN4305+Cfk/l4ELOl2
	 o3NHw09AWAnhwqM7vIOfsYnmpGCM59fj8zy8AVXuiAWe0+EbKGHQFi+WR8grf4L/hFsYk
	 0Lsu/nfHHRpyvelq25ydG/h/Z7gUzEoAwYwsRWPOga3/vr1vsyqKw4lAXv7FL/OI7ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796119968;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:From:Content-Language:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=cJWv8rzLol9or5PcO4EUN5DUE0m+KaS7HIHsCJVT52I=;
	b=gQ3U1CT32xvDN5GsTaGfPM4O/+Pm6zn9jh+yyo4mY1Eh3kYv9CHyNmAzsNcj2P3EG70J
	 QsmPEKS0sCTKhvj4koLToL0qv5vpNpfyDa7Z2Nici7D52WC6qtkXIRMrlQAGtAdZ7kYUQ
	 9Rp9K5ldcheY5qzecOGjc9shLlRfA1FED/6ZjYH7Mi0mXncJKodggAAUmoifBk51nLi18
	 oyxECkKIpQSTetgwVcfagKB9CN3/fKBQxv5jMM6xBoY1n4+U3joRW8pnttvuJCg4lRmiD
	 8Bfze5tMOHBuftc2N8DKuN23i4iYeTnOaD1Pw3+Ti7xbMgMmAI3laZW2+kuzgJdpLOw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="npQSeu/U";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84928606A31A;
	Tue,  1 Dec 2026 10:12:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=npQSeu/U
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 081421F00893;
	Tue,  1 Dec 2026 10:12:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796119967;
	bh=cJWv8rzLol9or5PcO4EUN5DUE0m+KaS7HIHsCJVT52I=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=npQSeu/UGDr2GtTLgurTyyK0b6CpTgGy9qw60tVDcqVgaXJZve5OXTXpid/wDhLWY
	 L4+0MJTB7vkNJvfcHSc3dukbb6lDE0s6CxNQKbXtmjvnoV6Qj9seIYpTN2Nx67TlvU
	 ExUrUfbO6u/hOLTBUOtJ+CaxKkC1OuSfGwDwS5FsfN5ailWabnv8rU4d+JlzTpMTiM
	 h8NlXFZbYGkSzHrlK7bedFjKh0w/7KihjjLzPGJSqNkIk+HxoxB/jQ4edkpE1c04uf
	 VYaApHPDbpagmAnbETV5FUYS+cT3msmdDrOf/tyUCPAOv4s/ml7zBs1x32lUCjCcIk
	 ezlPWdFvuHUdg==
Message-ID: <613d6203-e28c-4a00-bb47-cb1a41ee2029@kernel.org>
Date: Tue, 1 Dec 2026 11:12:29 +0100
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
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
To: Andrew Morton <akpm@linux-foundation.org>,
 Yeoreum Yun <yeoreum.yun@arm.com>
Cc: Russell King <linux@armlinux.org.uk>, Huacai Chen
 <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>,
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Arnd Bergmann <arnd@arndb.de>, Kairui Song <kasong@tencent.com>,
 Qi Zheng <qi.zheng@linux.dev>, Shakeel Butt <shakeel.butt@linux.dev>,
 Barry Song <baohua@kernel.org>, Axel Rasmussen <axelrasmussen@google.com>,
 Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
 Johannes Weiner <hannes@cmpxchg.org>, Michal Hocko <mhocko@kernel.org>,
 Lorenzo Stoakes <ljs@kernel.org>, Tianrui Zhao <zhaotianrui@loongson.cn>,
 Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
 Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
 Alexandre Ghiti <alex@ghiti.fr>, Dave Hansen <dave.hansen@linux.intel.com>,
 Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>,
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
 Borislav Petkov <bp@alien8.de>, x86@kernel.org,
 "H. Peter Anvin" <hpa@zytor.com>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Suren Baghdasaryan <surenb@google.com>, Michal Hocko <mhocko@suse.com>,
 Jonas Bonn <jonas@southpole.se>,
 Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
 Stafford Horne <shorne@gmail.com>, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, loongarch@lists.linux.dev,
 linux-mips@vger.kernel.org, linux-arch@vger.kernel.org, linux-mm@kvack.org,
 kvm@vger.kernel.org, kvm-riscv@lists.infradead.org,
 linux-riscv@lists.infradead.org, linux-openrisc@vger.kernel.org,
 stable@vger.kernel.org, Sohil Mehta <sohil.mehta@intel.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
 <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
From: "David Hildenbrand (Arm)" <david@kernel.org>
Content-Language: en-US
Autocrypt: addr=david@kernel.org; keydata=
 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
 qIws/H2t
In-Reply-To: <20261130160513.b6c6fc2c27f764dc2dd96ee0@linux-foundation.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/1/26 01:05, Andrew Morton wrote:
> On Mon, 30 Nov 2026 17:18:33 +0000 Yeoreum Yun <yeoreum.yun@arm.com> wrote:
> 
>> Using ptep_get() and its counterparts in common code is suboptimal on
>> kernel configurations with generic compile-time folded page tables.
>> By default, ptep_get() and its friends expands to READ_ONCE(),
>> forcing the compiler to emit a load even when the value is not used afterwards.
>>
> 
> lazy drive-by comment:
> 
>>  Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
>>  arch/arm/include/asm/page-nommu.h           |  4 +-
>>  arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
>>  arch/arm/include/asm/pgtable.h              |  2 -
>>  arch/arm64/include/asm/pgtable.h            | 23 --------
>>  arch/loongarch/include/asm/pgtable.h        |  2 +
>>  arch/loongarch/kvm/mmu.c                    | 20 ++++---
>>  arch/mips/include/asm/pgtable.h             |  2 +
>>  arch/openrisc/include/asm/pgtable.h         |  3 --
>>  arch/riscv/kvm/mmu.c                        | 20 ++++---
>>  arch/riscv/mm/fault.c                       | 52 +++++++++++-------
>>  arch/x86/include/asm/pgtable.h              | 14 +++++
>>  arch/x86/kernel/cpu/common.c                |  2 +-
>>  arch/x86/kernel/machine_kexec_64.c          |  2 +-
>>  arch/x86/mm/dump_pagetables.c               | 18 ++++---
>>  arch/x86/mm/init.c                          |  2 +-
>>  arch/x86/mm/pat/set_memory.c                |  6 +--
>>  include/asm-generic/pgtable-nop4d.h         | 54 +++++++++++++++----
>>  include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
>>  include/asm-generic/pgtable-nopud.h         | 56 +++++++++++++++----
>>  include/linux/pgtable.h                     | 69 +++++++++++++++++-------
>>  21 files changed, 369 insertions(+), 140 deletions(-)
> 
> afaict, this series is an unquantified speed/.text improvement?  That's
> a lot of churn!  What actual benefit are we getting from it?

This is one relevant bit in the description above:

"This issue was recently reported by Christophe Leroy [1] for ppc32
preventing futher code conversion to ptep_get()/pmdp_get()/... helper
and the same behavior can also be observed on arm64 when built with
2- or 3-level page tables"

-- 
Cheers,

David
