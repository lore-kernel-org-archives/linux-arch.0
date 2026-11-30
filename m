Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796036010;
	b=Tcm244F0C5pq1HZqCDTg2APOcjFHFhz/5VQKHaTnOOLbf+NNBACy8+Ffz8Pv5DORjz1o
	 m40ChyCBQX7IE0hd8qBYPWLk6lZRqx2sZsZ5trPNUqXXs33wP2VP0ixP7ZG0XSgrRNDFr
	 ViDAi/S2w8X6nyWbnBNUhrwXVXZghuZQy0trL9/+0fONy1c+kfL1aTDwzdJTJbUxsiyX2
	 /5eRuqtRDqWyChJj55snYezJTCLDH75sLKjw2M3Lwwav+3hk/4VIUjrUft4K/YucetLEg
	 WSnP0uWFVTMPz0hcxYc7IGqMZtzp3VI5WfTdSMUpRRFOmMTyuZAyhBaSBTISk4/iovQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796036010;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=D+XS/w0MKcHHdiRBxRptTlWvzWKssfu80FoyNrHITgA=;
	b=wUwES3YGgdzWwGDPW4J7y3kXuPLwyBHyLLyn/nTJfyk/TIQSRSsbABofQfEZG3CGTrDY
	 NbWMSjSkWBEdTfmPMKV3GnbPbrIbmHfOUyS/ec+1Z40ir39NrIiCCfZ1DrH8bPkEyHoYF
	 z9uuKiV6WXSFD9+ggixN4zCrv709YBi/stP24MY3ZAAdKU9ATuV3V4nwdhDd60Os8Yh0Y
	 Y3lfjnNR/BmivaqMBhPqy+ivQGhwI/sb1gMT387oRchEEjSKrFaeInG5BSEnuLuhy76F7
	 6LcKmEjenIhquPQibWgU/IURPSxwJRKkq5vLrwz0/hvBcI8ogAIdh1AB3mnyCOz9Tgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="TNjn/uSD";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D93C5606A320;
	Mon, 30 Nov 2026 10:53:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D93C5606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=TNjn/uSD
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2F2A41570;
	Mon, 30 Nov 2026 02:53:26 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id E90193F86F;
	Mon, 30 Nov 2026 02:53:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796036009; bh=Ryi2s9HrMMuchlnGN8lRhvOpZ3ite1RsIzJY2VpdCZY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=TNjn/uSD9SYxY57/opVHk76VIm7Ez/oRWUo54joc6S31V0lMc5mn29th4IHgw+O2+
	 7UkUz4OGgVOIKYdIQ7G6HnvU0DkSk/7xC9Q8KP3OQsWhfJYoBLGeOqqkaE5i8EdMoR
	 Qmq0l6kZBSmD/WdESWyB4nvbni9Jct8WaUIg0KKA=
Date: Mon, 30 Nov 2026 10:53:18 +0000
From: Yeoreum Yun <yeoreum.yun@arm.com>
To: "David Hildenbrand (Arm)" <david@kernel.org>
Cc: Yeoreum Yun <yeoreum.yun@arm.com>, Russell King <linux@armlinux.org.uk>,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Andrew Morton <akpm@linux-foundation.org>,
	Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>,
	Shakeel Butt <shakeel.butt@linux.dev>,
	Barry Song <baohua@kernel.org>,
	Axel Rasmussen <axelrasmussen@google.com>,
	Yuanchu Xie <yuanchu@google.com>, Wei Xu <weixugc@google.com>,
	Johannes Weiner <hannes@cmpxchg.org>,
	Michal Hocko <mhocko@kernel.org>, Lorenzo Stoakes <ljs@kernel.org>,
	Tianrui Zhao <zhaotianrui@loongson.cn>,
	Bibo Mao <maobibo@loongson.cn>, Anup Patel <anup@brainfault.org>,
	Atish Patra <atish.patra@linux.dev>, Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Suren Baghdasaryan <surenb@google.com>,
	Michal Hocko <mhocko@suse.com>, Jonas Bonn <jonas@southpole.se>,
	Stefan Kristiansson <stefan.kristiansson@saunalahti.fi>,
	Stafford Horne <shorne@gmail.com>,
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org,
	loongarch@lists.linux.dev, linux-mips@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org,
	kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org,
	linux-openrisc@vger.kernel.org
Subject: Re: [PATCH RESEND v2 07/21] mm/pgtable: define
 (pgd|p4d|pud)_offset_lockless() for folded page tables
Message-ID: <aw1Vnpe8pS_KqwxJ@e129823.arm.com>
References: <20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com>
 <20261102-dummy_ptxp3-v2-7-78840b2ec73c@arm.com>
 <02ddd9ae-a391-4dea-8cee-a66118bbb0a8@kernel.org>
 <aw1AzFgKKoBU6X2u@e129823.arm.com>
 <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <f61256de-7b63-4de4-bfb7-19308753d4a4@kernel.org>

On Mon, Nov 30, 2026 at 11:40:18AM +0100, David Hildenbrand (Arm) wrote:
> On 11/30/26 10:24, Yeoreum Yun wrote:
> > Hi David,
> > 
> >> On 11/2/26 12:21, Yeoreum Yun wrote:
> >>> From: "David Hildenbrand (Arm)" <david@kernel.org>
> >>>
> >>> The default helpers fallback to pud_offset(), passing a pointer to the
> >>> stack value.
> >>>
> >>> Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
> >>> but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
> >>> pointer to the stack value like the default handlers would.
> >>>
> >>> With this patch, Drop the arm64 custom variant that did that. As it documents:
> >>>
> >>> 	Note: reusing the original pointer means that it may be
> >>> 	dereferenced the same (live) page-table entry multiple times.
> >>> 	This is safe because it is still only loaded once in the
> >>> 	context of each level and the CPU guarantees same-address
> >>> 	read-after-read ordering.
> >>>
> >>> Do not document this, as the double read will be removed in the next patch.
> >>>
> >>> Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
> >>> ---
> >>>  arch/arm64/include/asm/pgtable.h    | 23 -----------------------
> >>>  include/asm-generic/pgtable-nop4d.h |  7 +++++++
> >>>  include/asm-generic/pgtable-nopmd.h |  7 +++++++
> >>>  include/asm-generic/pgtable-nopud.h |  7 +++++++
> >>>  4 files changed, 21 insertions(+), 23 deletions(-)
> >>>
> >>> diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
> >>> index 763c5a411d64e..b391f325670f8 100644
> >>> --- a/arch/arm64/include/asm/pgtable.h
> >>> +++ b/arch/arm64/include/asm/pgtable.h
> >>> @@ -1141,29 +1141,6 @@ static inline bool pgtable_l5_enabled(void) { return false; }
> >>>  #define p4d_clear_fixmap()
> >>>  
> >>>  #define p4d_offset_kimg(dir,addr)	((p4d_t *)dir)
> >>> -
> >>> -static inline
> >>> -p4d_t *p4d_offset_lockless_folded(pgd_t *pgdp, pgd_t pgd, unsigned long addr)
> >>> -{
> >>> -	/*
> >>> -	 * With runtime folding of the pud, pud_offset_lockless() passes
> >>> -	 * the 'pgd_t *' we return here to p4d_to_folded_pud(), which
> >>> -	 * will offset the pointer assuming that it points into
> >>> -	 * a page-table page. However, the fast GUP path passes us a
> >>> -	 * pgd_t allocated on the stack and so we must use the original
> >>> -	 * pointer in 'pgdp' to construct the p4d pointer instead of
> >>> -	 * using the generic p4d_offset_lockless() implementation.
> >>> -	 *
> >>> -	 * Note: reusing the original pointer means that we may
> >>> -	 * dereference the same (live) page-table entry multiple times.
> >>> -	 * This is safe because it is still only loaded once in the
> >>> -	 * context of each level and the CPU guarantees same-address
> >>> -	 * read-after-read ordering.
> >>> -	 */
> >>> -	return p4d_offset(pgdp, addr);
> >>> -}
> >>> -#define p4d_offset_lockless p4d_offset_lockless_folded
> >>> -
> >>>  #endif  /* CONFIG_PGTABLE_LEVELS > 4 */
> >>>  
> >>>  #define pgd_set_fixmap(addr)	((pgd_t *)set_fixmap_offset(FIX_PGD, addr))
> >>> diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
> >>> index c6a5a43899b50..019c3f074b771 100644
> >>> --- a/include/asm-generic/pgtable-nop4d.h
> >>> +++ b/include/asm-generic/pgtable-nop4d.h
> >>> @@ -39,6 +39,13 @@ static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
> >>>  	return (p4d_t *)pgd;
> >>>  }
> >>>  
> >>> +static inline p4d_t *p4d_offset_lockless(pgd_t *pgdp, pgd_t pgd,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (p4d_t *)pgdp;
> >>> +}
> >>> +#define p4d_offset_lockless p4d_offset_lockless
> >>> +
> >>>  #define p4d_val(x)				(pgd_val((x).pgd))
> >>>  #define __p4d(x)				((p4d_t) { __pgd(x) })
> >>>  
> >>> diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
> >>> index 4e5aaf253b6a5..1dd5b165234be 100644
> >>> --- a/include/asm-generic/pgtable-nopmd.h
> >>> +++ b/include/asm-generic/pgtable-nopmd.h
> >>> @@ -49,6 +49,13 @@ static inline pmd_t * pmd_offset(pud_t * pud, unsigned long address)
> >>>  }
> >>>  #define pmd_offset pmd_offset
> >>>  
> >>> +static inline pmd_t *pmd_offset_lockless(pud_t *pudp, pud_t pud,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (pmd_t *)pudp;
> >>> +}
> >>> +#define pmd_offset_lockless pmd_offset_lockless
> >>> +
> >>>  #define pmd_val(x)				(pud_val((x).pud))
> >>>  #define __pmd(x)				((pmd_t) { __pud(x) } )
> >>>  
> >>> diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
> >>> index 6c9bca78047c4..5a2b0a81ae197 100644
> >>> --- a/include/asm-generic/pgtable-nopud.h
> >>> +++ b/include/asm-generic/pgtable-nopud.h
> >>> @@ -47,6 +47,13 @@ static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
> >>>  }
> >>>  #define pud_offset pud_offset
> >>>  
> >>> +static inline pud_t *pud_offset_lockless(p4d_t *p4dp, p4d_t p4d,
> >>> +		unsigned long address)
> >>> +{
> >>> +	return (pud_t *)p4dp;
> >>> +}
> >>> +#define pud_offset_lockless pud_offset_lockless
> >>> +
> >>>  #define pud_val(x)				(p4d_val((x).p4d))
> >>>  #define __pud(x)				((pud_t) { __p4d(x) })
> >>>  
> >>>
> >>
> >> This commit seems to fix a real issue as reported by sashiko.
> >>
> >> @Levi, can you identify the correct Fixes: tag?
> >>
> >>
> >> "On arm64 with CONFIG_PGTABLE_LEVELS=3 (CONFIG_ARM64_4K_PAGES=y and
> >> CONFIG_ARM64_VA_BITS_39=y), gup_fast_pud_range() passes a stack pointer as
> >> pudp to gup_fast_pud_leaf(), turning the post-pinning PUD revalidation
> >> check into a no-op.
> >> arch/arm64/include/asm/pgtable.h defines pud_offset_lockless() only when
> >> CONFIG_PGTABLE_LEVELS > 3 and lacks a folded override matching
> >> p4d_offset_lockless_folded().  When CONFIG_PGTABLE_LEVELS is 3,
> >> pud_offset_lockless(p4dp, p4d, addr) falls back to the generic
> >> pud_offset(&(p4d), addr), which under <asm-generic/pgtable-nopud.h>
> >> evaluates to (pud_t *)&p4d: the address of the local p4d variable on the
> >> stack of gup_fast_pud_range() rather than the live page table entry.
> >> CPU0                                  CPU1
> >> gup_fast_pud_range()
> >>   pudp = pud_offset_lockless(p4dp, p4d, addr)
> >>     /* pudp = (pud_t *)&p4d */
> >>   pud = pudp_get(pudp)
> >>   gup_fast_pud_leaf(pud, pudp, ...)
> >>                                       munmap() / mprotect()
> >>                                         /* zaps or write-protects
> >>                                            live PUD entry */
> >>     folio = try_grab_folio_fast(...)
> >>     pud_val(orig) != pud_val(pudp_get(pudp))
> >>       /* reads stack p4d; always false */
> >> When lockless fast GUP on a 1GB PUD leaf mapping (such as a 1GB HugeTLB or
> >> DAX PUD page) races with munmap(), mprotect(), COW fork() or
> >> __split_huge_pud(), gup_fast_pud_leaf() re-reads the unchanged stack copy
> >> instead of the live entry and fails to detect that the PUD changed before
> >> try_grab_folio_fast() acquired the pin.  Callers can then retain pins on
> >> or write to an unmapped or write-protected 1GB folio, causing memory or
> >> data corruption."
> > 
> > Thanks. I'll add with
> > 
> >   Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
> > 
> > where applied pXd_offset_lockless() with stack value in the generic implemenation.
> 
> Is this something we want to CC stable and merge early?

Agree. But I'm testing build on the latest mm-unstable again.
After above. I'd like to send the v3 series with below commit message
for this patch:

  mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables

  The default helpers fallback to pud_offset(), passing a pointer to the
  stack value.

  Let's provide variants that do exactly what (pgd|p4d|pud)_offset() do,
  but ignore the passed pgd_t/p4d_t/pud_t, consequently not working on a
  pointer to the stack value like the default handlers would.

  With this patch, Drop the arm64 custom variant that did that. As it documents:

          Note: reusing the original pointer means that it may be
          dereferenced the same (live) page-table entry multiple times.
          This is safe because it is still only loaded once in the
          context of each level and the CPU guarantees same-address
          read-after-read ordering.

  Do not document this, as the double read will be removed in the next patch.

  Also, this patch fixes the pXd leaf recheck in fast GUP to read the live
  entry rather than a stack copy, ensuring that concurrent mapping changes
  are detected when the pXd level is folded.

  Fixes: Fixes: d3f7b1bb2049 ("mm/gup: fix gup_fast with dynamic page table folding")
  Cc: <stable@vger.kernel.org>
  Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>

Or, do you want to post this patch separately first?

-- 
Sincerely,
Yeoreum Yun
