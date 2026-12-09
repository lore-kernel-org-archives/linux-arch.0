Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.196
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796783101;
	b=InJ/bbwRRGNckKzZ/sQGdX+iu7t+09b5SodwFL7VCLCtc4SM6XuMJ0cuiEe+SOKgwkDJ
	 LWCIoid5FptiZK/Yt/RMssAkRsQBmTg8L1qv5DcilImxLEUAdFOL1hrjwaVgC9+lCeep9
	 s+XNFKDMSlZGJt6JnMU3dliXZXs4jQ+0/UOrRpD4txn0pX+N+viDG99BRs9HZhaBm9s7X
	 1IA2txWXgBn0tbAD9A2E16ZUZJuUgq0lmUQfZ0ltxLG1r9iQX9qSaFlzWamICIVAYhDcQ
	 Jh/xiGBD4/XQa19vd9pVmZQF8C1pscDNetz+RKwfhZGChxaZ4MyBCgAdzPazRA82Vwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796783101;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=OufBsyJJe+YuYcMCMSPBGRPNDz6xeKBISOBLfhlI/6U=;
	b=0wHDz3AN6d5UpX1I9HPiZFB5NliEb80s5fbqDuqsbdAUqCHNN2huho2mkWqz6g3SyWw8
	 LvScc56CK539155ODKIRNyVoPEaQdF+gBcrlSsbOu2iXor817ognvghJJy7tRKwamdlWx
	 uiZfMdfhZAfh75B5ehgjsSVHkM5Ol+rOsXwZUlvxW+yfHEuUDVLPBllHC9m+6tEM9JRZ1
	 0ir5jELxgW06G+/cLQ8ND/7+LetYQnl9ebx6L+OayFKXsxbavAPP5YXJTbiqg2xJlPxJg
	 Ddz6xUYUa7Pr589c1WMvHSiBI9YlpCfKJqzIbcF877aSG8KYsRAHKhC9IOCoIzV69kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.196
Received: from out28-196.mail.aliyun.com (out28-196.mail.aliyun.com [115.124.28.196])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 767B2606A31D;
	Wed,  9 Dec 2026 02:24:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 767B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.109131-0.00374534-0.887124;FP=17001384744794002411|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037034254;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kJhDYch_1796783087;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kJhDYch_1796783087 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:24:49 +0800
Subject: Re: [PATCH v4 01/31] x86/paravirt: Make the native pv_ops helpers
 __always_inline
To: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com,
 kernel-team@meta.com, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 x86@kernel.org, Juergen Gross <jgross@suse.com>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-2-song@kernel.org>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <84625155-2e70-c8d0-0a33-d39655f3d89d@open-hieco.net>
Date: Wed, 9 Dec 2026 10:24:54 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208212023.2149318-2-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit

Hi Song,

On 2026/12/9 5:19, Song Liu wrote:
> The native implementations of several pv_ops are static inline functions
> in headers. pv_ops stores their address, so with CONFIG_PARAVIRT_XXL the
> compiler emits an out-of-line copy of each one, and pv_ops calls go to
> that copy. Today these copies are not traced only because the inline
> macro implies notrace.
> 
> Some callers of these helpers must not be traced:
> restore_processor_state() is notrace and runs during resume,
> __switch_to() is __notrace_funcgraph, and arch/x86/kernel/cpu/common.c
> and arch/x86/kernel/tsc.c, which call several of them, are built
> without -pg.
> 
> Make these helpers __always_inline, like native_load_idt(),
> native_write_cr3() and the other native helpers that are already
> __always_inline. Direct calls are then always inlined, and the
> out-of-line copy that pv_ops points to stays untraced because
> __always_inline implies notrace.

I have carefully reviewed both the description and the code changes, and I agree
that this approach is reasonable. I would therefore be happy to add:

Reviewed-by: Li kunyu <likunyu@open-hieco.net>

> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: "H. Peter Anvin" <hpa@zytor.com>
> Cc: x86@kernel.org
> Cc: Juergen Gross <jgross@suse.com>
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>
> ---
>  arch/x86/include/asm/cpuid/api.h     |  4 ++--
>  arch/x86/include/asm/desc.h          | 17 +++++++++--------
>  arch/x86/include/asm/gsseg.h         |  2 +-
>  arch/x86/include/asm/io_bitmap.h     |  2 +-
>  arch/x86/include/asm/msr.h           |  6 +++---
>  arch/x86/include/asm/pgalloc.h       |  2 +-
>  arch/x86/include/asm/pgtable_64.h    | 10 +++++-----
>  arch/x86/include/asm/processor.h     |  2 +-
>  arch/x86/include/asm/special_insns.h |  2 +-
>  9 files changed, 24 insertions(+), 23 deletions(-)
> 
> diff --git a/arch/x86/include/asm/cpuid/api.h b/arch/x86/include/asm/cpuid/api.h
> index 759b12d94bbf..547bb5dd6220 100644
> --- a/arch/x86/include/asm/cpuid/api.h
> +++ b/arch/x86/include/asm/cpuid/api.h
> @@ -23,8 +23,8 @@ static inline bool cpuid_feature(void)
>  }
>  #endif
>  
> -static inline void native_cpuid(u32 *eax, u32 *ebx,
> -				u32 *ecx, u32 *edx)
> +static __always_inline void native_cpuid(u32 *eax, u32 *ebx,
> +					 u32 *ecx, u32 *edx)
>  {
>  	/* ecx is often an input as well as an output. */
>  	asm volatile("cpuid"
> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> index 00aeae843529..f2510475b0d3 100644
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h
> @@ -134,17 +134,18 @@ static inline void paravirt_free_ldt(struct desc_struct *ldt, unsigned entries)
>  
>  #define store_ldt(ldt) asm("sldt %0" : "=m"(ldt))
>  
> -static inline void native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
> +static __always_inline void native_write_idt_entry(gate_desc *idt, int entry, const gate_desc *gate)
>  {
>  	memcpy(&idt[entry], gate, sizeof(*gate));
>  }
>  
> -static inline void native_write_ldt_entry(struct desc_struct *ldt, int entry, const void *desc)
> +static __always_inline void
> +native_write_ldt_entry(struct desc_struct *ldt, int entry, const void *desc)
>  {
>  	memcpy(&ldt[entry], desc, 8);
>  }
>  
> -static inline void
> +static __always_inline void
>  native_write_gdt_entry(struct desc_struct *gdt, int entry, const void *desc, int type)
>  {
>  	unsigned int size;
> @@ -189,7 +190,7 @@ static inline void __set_tss_desc(unsigned cpu, unsigned int entry, struct x86_h
>  
>  #define set_tss_desc(cpu, addr) __set_tss_desc(cpu, GDT_ENTRY_TSS, addr)
>  
> -static inline void native_set_ldt(const void *addr, unsigned int entries)
> +static __always_inline void native_set_ldt(const void *addr, unsigned int entries)
>  {
>  	if (likely(entries == 0))
>  		asm volatile("lldt %w0"::"q" (0));
> @@ -205,7 +206,7 @@ static inline void native_set_ldt(const void *addr, unsigned int entries)
>  	}
>  }
>  
> -static inline void native_load_gdt(const struct desc_ptr *dtr)
> +static __always_inline void native_load_gdt(const struct desc_ptr *dtr)
>  {
>  	asm volatile("lgdt %0"::"m" (*dtr));
>  }
> @@ -251,7 +252,7 @@ static inline void native_idt_invalidate(void)
>   * original writeable version when needed.
>   */
>  #ifdef CONFIG_X86_64
> -static inline void native_load_tr_desc(void)
> +static __always_inline void native_load_tr_desc(void)
>  {
>  	struct desc_ptr gdt;
>  	int cpu = raw_smp_processor_id();
> @@ -280,7 +281,7 @@ static inline void native_load_tr_desc(void)
>  }
>  #endif
>  
> -static inline unsigned long native_store_tr(void)
> +static __always_inline unsigned long native_store_tr(void)
>  {
>  	unsigned long tr;
>  
> @@ -289,7 +290,7 @@ static inline unsigned long native_store_tr(void)
>  	return tr;
>  }
>  
> -static inline void native_load_tls(struct thread_struct *t, unsigned int cpu)
> +static __always_inline void native_load_tls(struct thread_struct *t, unsigned int cpu)
>  {
>  	struct desc_struct *gdt = get_cpu_gdt_rw(cpu);
>  	unsigned int i;
> diff --git a/arch/x86/include/asm/gsseg.h b/arch/x86/include/asm/gsseg.h
> index ab6a595cea70..bf645b7759da 100644
> --- a/arch/x86/include/asm/gsseg.h
> +++ b/arch/x86/include/asm/gsseg.h
> @@ -25,7 +25,7 @@ static inline void native_lkgs(unsigned int selector)
>  			    : [sel] "+D" (sel));
>  }
>  
> -static inline void native_load_gs_index(unsigned int selector)
> +static __always_inline void native_load_gs_index(unsigned int selector)
>  {
>  	if (cpu_feature_enabled(X86_FEATURE_LKGS)) {
>  		native_lkgs(selector);
> diff --git a/arch/x86/include/asm/io_bitmap.h b/arch/x86/include/asm/io_bitmap.h
> index 7f080f5c7def..f617da134790 100644
> --- a/arch/x86/include/asm/io_bitmap.h
> +++ b/arch/x86/include/asm/io_bitmap.h
> @@ -19,7 +19,7 @@ struct task_struct;
>  void io_bitmap_share(struct task_struct *tsk);
>  void io_bitmap_exit(struct task_struct *tsk);
>  
> -static inline void native_tss_invalidate_io_bitmap(void)
> +static __always_inline void native_tss_invalidate_io_bitmap(void)
>  {
>  	/*
>  	 * Invalidate the I/O bitmap by moving io_bitmap_base outside the
> diff --git a/arch/x86/include/asm/msr.h b/arch/x86/include/asm/msr.h
> index 2f41a9289d79..ce4dfde39014 100644
> --- a/arch/x86/include/asm/msr.h
> +++ b/arch/x86/include/asm/msr.h
> @@ -101,7 +101,7 @@ static __always_inline u64 native_rdmsrq(u32 msr)
>  #define native_wrmsrq(msr, val)				\
>  	__wrmsrq((msr), (val))
>  
> -static inline u64 native_read_msr(u32 msr)
> +static __always_inline u64 native_read_msr(u32 msr)
>  {
>  	u64 val;
>  
> @@ -113,7 +113,7 @@ static inline u64 native_read_msr(u32 msr)
>  	return val;
>  }
>  
> -static inline int native_read_msr_safe(u32 msr, u64 *p)
> +static __always_inline int native_read_msr_safe(u32 msr, u64 *p)
>  {
>  	int err;
>  	EAX_EDX_DECLARE_ARGS(val, low, high);
> @@ -159,7 +159,7 @@ static inline int notrace native_write_msr_safe(u32 msr, u64 val)
>  extern int rdmsr_safe_regs(u32 regs[8]);
>  extern int wrmsr_safe_regs(u32 regs[8]);
>  
> -static inline u64 native_read_pmc(int counter)
> +static __always_inline u64 native_read_pmc(int counter)
>  {
>  	EAX_EDX_DECLARE_ARGS(val, low, high);
>  
> diff --git a/arch/x86/include/asm/pgalloc.h b/arch/x86/include/asm/pgalloc.h
> index c88691b15f3c..c06c95bcc5ac 100644
> --- a/arch/x86/include/asm/pgalloc.h
> +++ b/arch/x86/include/asm/pgalloc.h
> @@ -12,7 +12,7 @@
>  #define __HAVE_ARCH_PGD_FREE
>  #include <asm-generic/pgalloc.h>
>  
> -static inline int  __paravirt_pgd_alloc(struct mm_struct *mm) { return 0; }
> +static __always_inline int __paravirt_pgd_alloc(struct mm_struct *mm) { return 0; }
>  
>  #ifdef CONFIG_PARAVIRT_XXL
>  #include <asm/paravirt.h>
> diff --git a/arch/x86/include/asm/pgtable_64.h b/arch/x86/include/asm/pgtable_64.h
> index c861f3832bed..bf843fde2d00 100644
> --- a/arch/x86/include/asm/pgtable_64.h
> +++ b/arch/x86/include/asm/pgtable_64.h
> @@ -40,7 +40,7 @@ static inline bool mm_p4d_folded(struct mm_struct *mm)
>  void set_pte_vaddr_p4d(p4d_t *p4d_page, unsigned long vaddr, pte_t new_pte);
>  void set_pte_vaddr_pud(pud_t *pud_page, unsigned long vaddr, pte_t new_pte);
>  
> -static inline void native_set_pte(pte_t *ptep, pte_t pte)
> +static __always_inline void native_set_pte(pte_t *ptep, pte_t pte)
>  {
>  	WRITE_ONCE(*ptep, pte);
>  }
> @@ -56,7 +56,7 @@ static inline void native_set_pte_atomic(pte_t *ptep, pte_t pte)
>  	native_set_pte(ptep, pte);
>  }
>  
> -static inline void native_set_pmd(pmd_t *pmdp, pmd_t pmd)
> +static __always_inline void native_set_pmd(pmd_t *pmdp, pmd_t pmd)
>  {
>  	WRITE_ONCE(*pmdp, pmd);
>  }
> @@ -92,7 +92,7 @@ static inline pmd_t native_pmdp_get_and_clear(pmd_t *xp)
>  #endif
>  }
>  
> -static inline void native_set_pud(pud_t *pudp, pud_t pud)
> +static __always_inline void native_set_pud(pud_t *pudp, pud_t pud)
>  {
>  	WRITE_ONCE(*pudp, pud);
>  }
> @@ -117,7 +117,7 @@ static inline pud_t native_pudp_get_and_clear(pud_t *xp)
>  #endif
>  }
>  
> -static inline void native_set_p4d(p4d_t *p4dp, p4d_t p4d)
> +static __always_inline void native_set_p4d(p4d_t *p4dp, p4d_t p4d)
>  {
>  	pgd_t pgd;
>  
> @@ -137,7 +137,7 @@ static inline void native_p4d_clear(p4d_t *p4d)
>  	native_set_p4d(p4d, native_make_p4d(0));
>  }
>  
> -static inline void native_set_pgd(pgd_t *pgdp, pgd_t pgd)
> +static __always_inline void native_set_pgd(pgd_t *pgdp, pgd_t pgd)
>  {
>  	WRITE_ONCE(*pgdp, pti_set_user_pgtbl(pgdp, pgd));
>  }
> diff --git a/arch/x86/include/asm/processor.h b/arch/x86/include/asm/processor.h
> index 77488ff5eb8c..68e784c14ce1 100644
> --- a/arch/x86/include/asm/processor.h
> +++ b/arch/x86/include/asm/processor.h
> @@ -548,7 +548,7 @@ static inline void arch_thread_struct_whitelist(unsigned long *offset,
>  	fpu_thread_struct_whitelist(offset, size);
>  }
>  
> -static inline void
> +static __always_inline void
>  native_load_sp0(unsigned long sp0)
>  {
>  	this_cpu_write(cpu_tss_rw.x86_tss.sp0, sp0);
> diff --git a/arch/x86/include/asm/special_insns.h b/arch/x86/include/asm/special_insns.h
> index 6c80f69cf62b..6d341707dc14 100644
> --- a/arch/x86/include/asm/special_insns.h
> +++ b/arch/x86/include/asm/special_insns.h
> @@ -12,7 +12,7 @@
>  
>  void native_write_cr0(unsigned long val);
>  
> -static inline unsigned long native_read_cr0(void)
> +static __always_inline unsigned long native_read_cr0(void)
>  {
>  	unsigned long val;
>  	asm volatile("mov %%cr0,%0" : "=r" (val));
> 

-- 
thanks,
kunyu
