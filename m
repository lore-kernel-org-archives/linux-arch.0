Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796784334;
	b=0HBe8mLAgPSZVys1lz5WjTNVeVpvZdSKnsTu8qVB2MuN5Afe6bFBmvmPsEnKlaDKx833
	 t1EqPbA9pg4MMF8hUveawpHSDtFYIqMkH47BolJJZyhfcTV2JPDR/tRcUQ6vizl0+Gfn/
	 me/SvKxvZJvaXYGa62dVlupQ6HU4MB5PEzfXpTbuIclggVDyLsHStQwN4RXzxwxOwc8Xo
	 y4QYvkW4UohD1Cuhb8h06co9uDvLFTe61PI8eFwU02aohH0IXjrIqQT4KqGAXpWraHnPJ
	 qS4CV20wvjVqumekSbHcZk2k9P6Oh3nN/u7+40SP+d2Dfymoby8Imm2bIEqZwPiu34w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796784334;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=dNMse0QYf59lhzyqw8YaCV8HEI9E9PkMDA8WPlmnh1k=;
	b=YJPc9/GCy+EIHCCgPqEB+MuzEKtSH6JqyfCTtj+Twq0TGTotxg5zNDU/1yQKk8+1xwqg
	 IzkxAE2w1MtDsPXnnr5o5W5Kyu3uptaIshg0Xzt2xzbqJc5vATObMSOQ8Zmnov/oKfKhg
	 HVWDmVs90LylxPFjlnvwBb23ie0ICJcuVxkGLUlmr1HU41sh1atTuhjONix+Wrm4vIxyl
	 zZ+B1fq6iaKKhQ7Sq46uw6riYYFL1nxvATfP7+k+cY3BcvT/b78iRAuclSMFGPocGoHaK
	 4Km5tHUGR2xZmTszzitrjD+TWQtNOJDccFWiZaO+8oxwslEHTfQKXwfaakJRVgnejYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.195
Received: from out28-195.mail.aliyun.com (out28-195.mail.aliyun.com [115.124.28.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F86606A31D;
	Wed,  9 Dec 2026 02:45:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F86606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.227919-0.0997549-0.672326;FP=17196164071744933099|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032106048;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=19;RT=19;SR=0;TI=SMTPD_---.kJZj4ss_1796784319;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kJZj4ss_1796784319 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 10:45:20 +0800
Subject: Re: [PATCH v4 02/31] x86: Make the CPU state helpers used by resume
 and kexec __always_inline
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
 <20261208212023.2149318-3-song@kernel.org>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <93e27d3b-3056-ad7f-0ef5-8414719e4f18@open-hieco.net>
Date: Wed, 9 Dec 2026 10:45:26 +0800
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
In-Reply-To: <20261208212023.2149318-3-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit



On 2026/12/9 5:19, Song Liu wrote:
> __restore_processor_state() is notrace because it starts running before
> %gs and the IDT are restored, when the function tracer cannot run yet.
> Before it restores MSR_GS_BASE, it calls wrmsrq(), __write_cr4(),
> write_cr3(), write_cr0(), load_idt() and loadsegment(), and after that
> it calls load_gs_index(). With CONFIG_PARAVIRT_XXL, wrmsrq() calls
> paravirt_write_msr(). machine_kexec() calls virt_to_phys() after
> load_segments() has reset %gs, and on 32-bit it calls
> native_idt_invalidate() and native_gdt_invalidate() after that. All of
> these are, or expand to, plain inline functions. If the compiler emits
> one of them out of line, that copy is untraced only because inline
> implies notrace.
> 
> Make them __always_inline, together with the other paravirt MSR
> accessors, so that they are always inlined into their callers, like
> the read_cr2() and write_cr2() helpers next to them.

I gained some very important knowledge.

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
>  arch/x86/include/asm/desc.h          |  4 ++--
>  arch/x86/include/asm/gsseg.h         |  2 +-
>  arch/x86/include/asm/io.h            |  2 +-
>  arch/x86/include/asm/msr.h           |  2 +-
>  arch/x86/include/asm/paravirt.h      | 20 ++++++++++----------
>  arch/x86/include/asm/segment.h       |  4 ++--
>  arch/x86/include/asm/special_insns.h |  6 +++---
>  7 files changed, 20 insertions(+), 20 deletions(-)
> 
> diff --git a/arch/x86/include/asm/desc.h b/arch/x86/include/asm/desc.h
> index f2510475b0d3..8613eb53e681 100644
> --- a/arch/x86/include/asm/desc.h
> +++ b/arch/x86/include/asm/desc.h
> @@ -226,7 +226,7 @@ static inline void store_idt(struct desc_ptr *dtr)
>  	asm volatile("sidt %0":"=m" (*dtr));
>  }
>  
> -static inline void native_gdt_invalidate(void)
> +static __always_inline void native_gdt_invalidate(void)
>  {
>  	const struct desc_ptr invalid_gdt = {
>  		.address = 0,
> @@ -236,7 +236,7 @@ static inline void native_gdt_invalidate(void)
>  	native_load_gdt(&invalid_gdt);
>  }
>  
> -static inline void native_idt_invalidate(void)
> +static __always_inline void native_idt_invalidate(void)
>  {
>  	const struct desc_ptr invalid_idt = {
>  		.address = 0,
> diff --git a/arch/x86/include/asm/gsseg.h b/arch/x86/include/asm/gsseg.h
> index bf645b7759da..22032a56a4b6 100644
> --- a/arch/x86/include/asm/gsseg.h
> +++ b/arch/x86/include/asm/gsseg.h
> @@ -52,7 +52,7 @@ static inline void __init lkgs_init(void)
>  
>  #ifndef CONFIG_PARAVIRT_XXL
>  
> -static inline void load_gs_index(unsigned int selector)
> +static __always_inline void load_gs_index(unsigned int selector)
>  {
>  #ifdef CONFIG_X86_64
>  	native_load_gs_index(selector);
> diff --git a/arch/x86/include/asm/io.h b/arch/x86/include/asm/io.h
> index 7f4847b2b904..8fe9e7a665c2 100644
> --- a/arch/x86/include/asm/io.h
> +++ b/arch/x86/include/asm/io.h
> @@ -126,7 +126,7 @@ extern int valid_mmap_phys_addr_range(unsigned long pfn, size_t size);
>   *	this function
>   */
>  
> -static inline phys_addr_t virt_to_phys(volatile void *address)
> +static __always_inline phys_addr_t virt_to_phys(volatile void *address)
>  {
>  	return __pa(address);
>  }
> diff --git a/arch/x86/include/asm/msr.h b/arch/x86/include/asm/msr.h
> index ce4dfde39014..cda2dd25c563 100644
> --- a/arch/x86/include/asm/msr.h
> +++ b/arch/x86/include/asm/msr.h
> @@ -194,7 +194,7 @@ static inline void wrmsr(u32 msr, u32 low, u32 high)
>  #define rdmsrq(msr, val)			\
>  	((val) = native_read_msr((msr)))
>  
> -static inline void wrmsrq(u32 msr, u64 val)
> +static __always_inline void wrmsrq(u32 msr, u64 val)
>  {
>  	native_write_msr(msr, val);
>  }
> diff --git a/arch/x86/include/asm/paravirt.h b/arch/x86/include/asm/paravirt.h
> index 0591aa38fd85..dc635b65c24d 100644
> --- a/arch/x86/include/asm/paravirt.h
> +++ b/arch/x86/include/asm/paravirt.h
> @@ -98,7 +98,7 @@ static inline unsigned long read_cr0(void)
>  	return PVOP_CALL0(unsigned long, pv_ops, cpu.read_cr0);
>  }
>  
> -static inline void write_cr0(unsigned long x)
> +static __always_inline void write_cr0(unsigned long x)
>  {
>  	PVOP_VCALL1(pv_ops, cpu.write_cr0, x);
>  }
> @@ -120,32 +120,32 @@ static inline unsigned long __read_cr3(void)
>  			      "mov %%cr3, %%rax", ALT_NOT_XEN);
>  }
>  
> -static inline void write_cr3(unsigned long x)
> +static __always_inline void write_cr3(unsigned long x)
>  {
>  	PVOP_ALT_VCALL1(pv_ops, mmu.write_cr3, x, "mov %%rdi, %%cr3", ALT_NOT_XEN);
>  }
>  
> -static inline void __write_cr4(unsigned long x)
> +static __always_inline void __write_cr4(unsigned long x)
>  {
>  	PVOP_VCALL1(pv_ops, cpu.write_cr4, x);
>  }
>  
> -static inline u64 paravirt_read_msr(u32 msr)
> +static __always_inline u64 paravirt_read_msr(u32 msr)
>  {
>  	return PVOP_CALL1(u64, pv_ops, cpu.read_msr, msr);
>  }
>  
> -static inline void paravirt_write_msr(u32 msr, u64 val)
> +static __always_inline void paravirt_write_msr(u32 msr, u64 val)
>  {
>  	PVOP_VCALL2(pv_ops, cpu.write_msr, msr, val);
>  }
>  
> -static inline int paravirt_read_msr_safe(u32 msr, u64 *val)
> +static __always_inline int paravirt_read_msr_safe(u32 msr, u64 *val)
>  {
>  	return PVOP_CALL2(int, pv_ops, cpu.read_msr_safe, msr, val);
>  }
>  
> -static inline int paravirt_write_msr_safe(u32 msr, u64 val)
> +static __always_inline int paravirt_write_msr_safe(u32 msr, u64 val)
>  {
>  	return PVOP_CALL2(int, pv_ops, cpu.write_msr_safe, msr, val);
>  }
> @@ -167,7 +167,7 @@ do {						\
>  	val = paravirt_read_msr(msr);		\
>  } while (0)
>  
> -static inline void wrmsrq(u32 msr, u64 val)
> +static __always_inline void wrmsrq(u32 msr, u64 val)
>  {
>  	paravirt_write_msr(msr, val);
>  }
> @@ -215,7 +215,7 @@ static inline void load_gdt(const struct desc_ptr *dtr)
>  {
>  	PVOP_VCALL1(pv_ops, cpu.load_gdt, dtr);
>  }
> -static inline void load_idt(const struct desc_ptr *dtr)
> +static __always_inline void load_idt(const struct desc_ptr *dtr)
>  {
>  	PVOP_VCALL1(pv_ops, cpu.load_idt, dtr);
>  }
> @@ -234,7 +234,7 @@ static inline void load_TLS(struct thread_struct *t, unsigned cpu)
>  	PVOP_VCALL2(pv_ops, cpu.load_tls, t, cpu);
>  }
>  
> -static inline void load_gs_index(unsigned int gs)
> +static __always_inline void load_gs_index(unsigned int gs)
>  {
>  	PVOP_VCALL1(pv_ops, cpu.load_gs_index, gs);
>  }
> diff --git a/arch/x86/include/asm/segment.h b/arch/x86/include/asm/segment.h
> index dbd90fede5e7..00d218e7670c 100644
> --- a/arch/x86/include/asm/segment.h
> +++ b/arch/x86/include/asm/segment.h
> @@ -303,7 +303,7 @@ extern const char xen_early_idt_handler_array[NUM_EXCEPTION_VECTORS][XEN_EARLY_I
>   * FS and GS.
>   */
>  #define LOAD_SEGMENT(seg)						\
> -static inline void __loadsegment_##seg(u16 value)			\
> +static __always_inline void __loadsegment_##seg(u16 value)		\
>  {									\
>  	asm volatile("1:	movl %k0,%%" #seg "\n"			\
>  		     _ASM_EXTABLE_TYPE_REG(1b, 1b, EX_TYPE_ZERO_REG, %k0)\
> @@ -325,7 +325,7 @@ LOAD_SEGMENT(gs)
>  
>  #else
>  
> -static inline void __loadsegment_fs(u16 value)
> +static __always_inline void __loadsegment_fs(u16 value)
>  {
>  	asm volatile("1:	movw %0, %%fs\n"
>  		     "2:\n"
> diff --git a/arch/x86/include/asm/special_insns.h b/arch/x86/include/asm/special_insns.h
> index 6d341707dc14..3c8d9d25bcf7 100644
> --- a/arch/x86/include/asm/special_insns.h
> +++ b/arch/x86/include/asm/special_insns.h
> @@ -134,7 +134,7 @@ static inline unsigned long read_cr0(void)
>  	return native_read_cr0();
>  }
>  
> -static inline void write_cr0(unsigned long x)
> +static __always_inline void write_cr0(unsigned long x)
>  {
>  	native_write_cr0(x);
>  }
> @@ -158,12 +158,12 @@ static inline unsigned long __read_cr3(void)
>  	return __native_read_cr3();
>  }
>  
> -static inline void write_cr3(unsigned long x)
> +static __always_inline void write_cr3(unsigned long x)
>  {
>  	native_write_cr3(x);
>  }
>  
> -static inline void __write_cr4(unsigned long x)
> +static __always_inline void __write_cr4(unsigned long x)
>  {
>  	native_write_cr4(x);
>  }
> 

-- 
thanks,
kunyu
