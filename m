Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129570;
	b=ipl8db7sd1mkxcugXQ6tliNzNCT/jUk6yZ3+MoTE3S8HjSJrPQe1RxtlqbBiei/YFmBW
	 9ejsOumVzjM+4KLLROfgBeMslFxl5f+aM7aAWxGMJRLmJ8MMuS08t2i+I3muFcwJPKRs1
	 2MwFpImztRCCSCS9/h5IDS8E+Df4N+Ak5co9GipqL8B73O4xbRGUbCbbZ9F2QinCvhxNY
	 F+ulPHo/BUbgYwl06vCG2nvRUTBcIn0dIF0ymlSKRMqg7YXhaM8SrXsEM9optuKNJfb/0
	 AvtNdWpjBNFD8Rrt7nDhSv94K4vQfLrLFClEPjKCOTD6WnMeef9poHVbS/RExGGb7Zw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129570;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NE4rqwt0aDwH+miD/xpzeVPCHRv52Q9cjifTSo6F1Xo=;
	b=fL22CczelEGuUUjiZuACPRO4+rciXxcZNqZxLW5bXDmjD0AiW+Y1lVWRckTJMmqVgvkq
	 ElNKzNiR5JaoQpPQYScbGfZ0KzWYzGR7qfKRYBnUFdvtdZewelnUlKY2QCkCxNDiU61Wv
	 NIW0wrWAsTp7+6eKxrAAcEMYVZMa7WuZf7Y1pxQrDYTnnojfB1uzadfat35yYYeWfeR/7
	 289nDGIGHUmXJaUCD8piqLuP1NBBHggXksXfb59LKSEuH5S5TmXPnQJtzrrBzt6n59Ym2
	 h8M9gH23QiVmQf1fqqWYdlVokw50fYaSgFFeIxy90/O5NNOZFRJ/MICG36qaoLIj+LA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oktKGwn0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23C0A606A31A;
	Tue,  1 Dec 2026 12:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oktKGwn0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 209641F0092C;
	Tue,  1 Dec 2026 12:52:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796129569;
	bh=NE4rqwt0aDwH+miD/xpzeVPCHRv52Q9cjifTSo6F1Xo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=oktKGwn0vdh9E9lCSYAoaP7X76atmPx2RgkCy+WW4FhhWCRqDDdAtUb1D3wXBUnum
	 DqlT5Pqgg03UUvO7RH/S05yxnv/x+J7ywseyfy+7DlcTahQJ5Y+sRFz/4mbk1m4/fX
	 ca6jdEK3eyb/nBbqRDKnHRFgauV1UL8mEeTVwr+SrpN7BhmjDpH4psIMtkkTseIBUk
	 8BxMEdI2yBZ0Vn3sbQfKtBNbrhulPlv3bGY92aWJfdf+Mg4lZ817MUNErjzPLvPfJf
	 hv1FE3kRb2gmCZL5MYY7UMkt6k+w0zzs5sE2JjLnUa3pPzVnmeEeoVXi8P5jQXRRSI
	 VBxzymvlZ2lpA==
From: "David Hildenbrand (Arm)" <david@kernel.org>
To: Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>,
	Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>,
	Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	David Hildenbrand <david@kernel.org>,
	Michal Hocko <mhocko@kernel.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>,
	Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>,
	Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	Yeoreum Yun <yeoreum.yun@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev,
	linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-mm@kvack.org,
	kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org,
	linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org,
	stable@vger.kernel.org,
	Sohil Mehta <sohil.mehta@intel.com>
Subject: Re: [PATCH v3 00/20] mm: change behavior of pXdp_get()/pXd_page() in compile-time folded pgtable
Date: Tue,  1 Dec 2026 13:52:22 +0100
Message-ID: <179612937612.21767.14588433831450071031.b4-ty@b4>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 17:18:33 +0000, Yeoreum Yun wrote:
> Using ptep_get() and its counterparts in common code is suboptimal on
> kernel configurations with generic compile-time folded page tables.
> By default, ptep_get() and its friends expands to READ_ONCE(),
> forcing the compiler to emit a load even when the value is not used afterwards.
> 
> This issue was recently reported by Christophe Leroy [1] for ppc32
> preventing futher code conversion to ptep_get()/pmdp_get()/... helper
> and the same behavior can also be observed on arm64 when built with
> 2- or 3-level page tables
> 
> [...]

I fixed up all things I reported (commit messages, cover letter in merge
commit, smaller fixups) and pushed it to a topic branch to give it
some exposure in -next.

Levi, it would be good to send an official v4. You can see all the fixed
up commits on the branch below.

tree: mm/core.git
branch: core-7.5.folded

Applied patches will appear soon in mm-next, followed by linux-next.

Please report any outstanding bugs that were missed during review, so we
can either drop the patch series or decide how to fix it up.

It is encouraged to provide Acked-bys, Reviewed-bys, and Tested-bys even
though the patches have already been applied. If possible, patch trailers
will be updated.

Note that commit hashes shown below are subject to change due to rebase,
trailer updates or similar. Further, this is not a guarantee that the
patches will go upstream. If in doubt, please check the listed branch.

[01/20] mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
        https://git.kernel.org/mm/core/c/6564cc97
[02/20] ARM: mm: make nommu pgd_t a scalar
        https://git.kernel.org/mm/core/c/28d66222
[03/20] ARM: mm: make 2-level pgd_t a scalar
        https://git.kernel.org/mm/core/c/4a240a55
[04/20] ARM: mm: remove custom pgdp_get()
        https://git.kernel.org/mm/core/c/e84a1737
[05/20] LoongArch: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/6f717fc7
[06/20] MIPS: mm: define pud_leaf() only when PUD exists
        https://git.kernel.org/mm/core/c/e20c807c
[07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
        https://git.kernel.org/mm/core/c/296a08f0
[08/20] loongarch: kvm: remove stack copy address of pXd in pXd_offset()
        https://git.kernel.org/mm/core/c/bfa25acc
[09/20] riscv: kvm: remove stack copy address of pXd in pXd_offset()
        https://git.kernel.org/mm/core/c/f9d6060a
[10/20] riscv: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
        https://git.kernel.org/mm/core/c/616c8b83
[11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with ascend order from PGD
        https://git.kernel.org/mm/core/c/6097176c
[12/20] x86/mm: Introduce helper for checking direct map 1G page support
        https://git.kernel.org/mm/core/c/bc54d4d3
[13/20] x86: mm: use pgtable_level enum in effective_prot_pXd()
        https://git.kernel.org/mm/core/c/c7fbc5e3
[14/20] x86: mm: carve out the generic compile-time folded pgtable case in effective_prot()
        https://git.kernel.org/mm/core/c/a330dee4
[15/20] openrisc/pgtable: drop __pmd_offset()
        https://git.kernel.org/mm/core/c/0a90b8ae
[16/20] mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
        https://git.kernel.org/mm/core/c/cb108376
[17/20] mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
        https://git.kernel.org/mm/core/c/3410e8df
[18/20] mm/pgtable: disallow calling (pgd|p4d|pud)_page, pgd_page_vaddr() and (p4d|pud)_pgtable with dummy
        https://git.kernel.org/mm/core/c/c0611c1d
[19/20] mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
        https://git.kernel.org/mm/core/c/2276a877
[20/20] Documentation: mm: clarify behaviour of compile-time folded page tables
        https://git.kernel.org/mm/core/c/20280c60

-- 
Cheers,

David
