Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796157839;
	b=g/Bt1s5jDXcGoDjgbu7bwbk0ZeOjSB57+M/mGRpMNfnGJjvN38NbrSVy/sxFXbRUZhEB
	 Of7t/wwdsIqE+CPrlwonp6HpN62zm2bxjAJ9CsyEgWcBBQOHKj2CX4Xhudg5999TtfGuQ
	 no86sYMJr8U+6FoN/dyzecRbKc8bk5uodSuiH3VzWf5Nln8s0mmvSqz4l0K8cXaP8BOFy
	 AJ6FiZfx5llPci916GumLiqgPneliYe4UBGNND0TzfHpf2a/IhMfWspg01ptM2tsJatR+
	 9UI72zKfMKfk3+wJqbYL2J2dyHSnVMw952y8lZiQgYMbhL3WnVmPbRRsNE/wiDVWUIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796157839;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
	b=YlvCd5OrwQlDr1HNYiBKu682+qoPYddXxG32gn6eQGrp8vYgt6zSpfG950Amd8nPaguO
	 PgkfZydx6Vy2EvCwOq4SSNY5RJBGxHz+x+pWpmRQLYaCXhH9L1gtMtCp5/8kEQ9eZ6S5L
	 gR+GDesSUTtfb+fwO1r3PKGFQzattpXzX0d/2091DpoM88+pMp4mU9pFnY20gkBS0ngIg
	 Z9w3Qekznr7oJ/6pyWhHnxaV/5VK4fQUZr79RN/DbkAqd4f32YeCTy25orESV2Mdt7/0B
	 y33GmwocKyb25GSVjXp4Dwh50238aGoVAJpwJ5IMudTzX8r2fHRpX2xIYa38TN868fQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye+WTLcp;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF16C606A325
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 20:43:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF16C606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ye+WTLcp
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c50ac25cdd4so1524241966b.1
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 12:43:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796157837; cv=none;
        d=google.com; s=arc-20260327;
        b=kCDZKPzTh7YUoydKSjP1VphEcIYECmfiqeFaZV4Ki598YnHhByFdDswloyXThPQPe7
         raJwT9iNVUqBM/XOESzQfiIxK8EURMILO6ZTnNHU1Ys3DneQhDBjqQAwDRbBAPxGvgNV
         5rtxivQ9vfDM/zWO79AT3KgQ0YOwaYXqlxVfrQbpmF4PbyTXRs/iJiCDxCBGA+IKMC9X
         lKfAODecoYhtC1XS2Zgv83oiVT6orCPSJQnO74CGerixhkC50pu+DBybYv0sidm8f2Hf
         lvfwQPs5RyV5zvMnUayiII7w5E9QhzyJMuRzA1zROWlboNo2VGlBejeHjmTkEXGQlX/f
         kYEg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        fh=FBCZpn3wSDBmndoRaAt9q2IK6kVhY7CptcczMTdJ5TE=;
        b=s/SDM9nCliVg/n9HqvAuOeVm5YbL452tZ56lW2l0KESYGq5QZY+gcYLOdqZTtp9QJ2
         HgSqkvfyApQV9rOoi/fpfX3h2kLYEinKJvm9VsO9qYZAlASOR01VY4SRYQmRIhNrb3E/
         SB6YDKuWeO5t50dWD9yMaof4CTb9b3AeGVmjGrWf46r6fRvgpI6Zs8pjtTR94+6J/liX
         GZHUiXlSeD0A2IO1gjXn/QqMXhGEjtFNkWKv06QoskduT7lUaEBLANVuQWrKnzGJdRDZ
         fNyVdvoXem1wH0WEqfqb1QVvc48Pz6Up+E0HJRQekldBODNv97w84JFl2m92df6NN1H+
         jz/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796157837; x=1796762637; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=Ye+WTLcpu+PJRYFo3i9xtNv8Vq0RHSkp345Psoa2YkUbctPtDBF9RWCcntk68pksV9
         XeryuxOO5ilNz65ScrjxIWo/LHPsMP85jsuYbMVr9t8u0CM92I4XJvDTH3TbNKXiGsRe
         5WN+jPOSBsZwbNYd43eGE/Pn7RL3xHr/9fEFmpZ9c8tZoGGHoqc9HHNkMOgg6/P05cU3
         Gs7ozZqNvDmOEmIVZvcjt/4XoMyckr2aP0A2V6dISf8bOQ8OW24YYjTnd4aNky3oWwjv
         m0q7OQW9/TWP3+43h9d3UrYx2SsgvoBdWiqileHJCdzoIQa1GX0q9/rQdQHyVXUX5D7z
         GD/Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796157837; x=1796762637;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1XfcZOD7Bl3JWSISf1qWllpwr897bakFXACtGXV1dvk=;
        b=JxejEZwLNBVwyEBi+PytSdtSO4Yz5FHHNkmQ48Y+O8UhZYhfBdwoCCiBv+joEhv+oD
         5ih3RrvdjiWrUNavQo9+fbFHmyWEZJ5J6snx63eC6w0fn6vijqvdtCWwiZY5hbr9V/g4
         ihWmxbCHVc+sKJKLHMRRTl4yiJcMIHRuBTiaAI4AnRcoNBBP9Y9juUU12V7MtBQ01o0q
         76TMNciJeeISsX4K66yVN9j7HmE3egv1WrPzN09Bt6IQmny3eAtv/4xBpS8xCv2UTYO/
         Xle5nS6+NqLwz00uxRhHjSOGQgnDr3OU8pmruYBhWYEzhu6x7hZgM/NVnFnUe6bXaCYz
         89nQ==
X-Forwarded-Encrypted: i=1; AL+hErG63X8u0t4lTUjaPswnXcLSyBl8NxQ1j4z2wQOBlXg7n6SNfDXK5Ni0juMcoyBGSRC4lTvon3SatGhx@vger.kernel.org
X-Gm-Message-State: APuU4Z98W660HBVOIem8Hhv4pqlOryQz6thThTNs8imIk1Zvx74kEHLr
	MVvMp3EsgJtTP3hYKXuEDvFGPsMURrdHr+7TGfdcrOtsFjZUgOmESkpfnxsNxPhI6RZHAu+GuHJ
	+fEvuS5u0upOV7BEU2JGauaYEv8mM4rg=
X-Gm-Gg: AZFdTZdhoAKMyVNY0ZlVgQiGNzcX+rBkVOh1y0V2H7ycOza5YLC88w7buM9vLDn2aY1
	0HPTRsS4elGtCaqKwD12jcV528UjHSOmdXY7hvjS5O6HQuIsijFOU8A4sU+oZl8sIXHdDz6gLUF
	7PGO86znY13iEYgz7TcTK2sKXXY07jnW0TYbRZInaxFtdhXZ35Z/GnjmLxYN9mxSYLRk60kx4e3
	1Ra/Abrw5zgeRKtc9p7bFFfp6lut0sRVy+4hvAPrErYLunP7epCO6c+PfjI+0RYP8wlIQKWQSh8
	iOb0v+vfcXuneK/xSrTvKJTXhdhbwPF/hIdmc06MmNAtVf9gyO4AXv4Kf2MqeWspWEEDqklmc8J
	xACRHKzp2BDw2cGIYu5FEeQ9i0f5eCtBK
X-Received: by 2002:a17:906:17c9:b0:c46:7ec3:fde7 with SMTP id
 a640c23a62f3a-c513a8920damr2439665866b.31.1796157837046; Tue, 01 Dec 2026
 12:43:57 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org> <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
In-Reply-To: <20261126-generic-set-memory-v0-1-v2-52-723f1e33c3d8@kernel.org>
From: Yang Shi <shy828301@gmail.com>
Date: Tue, 1 Dec 2026 12:43:44 -0800
X-Gm-Features: Aa3M54rvAtJCwguDo5WqltJPp70zbYB_NIvDhvBpVryQVkmYvCD0F2FPwgTnEgQ
Message-ID: <CAHbLzkqTxentkVauiGVb=dJza9rQU9vVdzAJz12=9MZMyQrFog@mail.gmail.com>
Subject: Re: [PATCH RFC v2 52/54] arm64: count the mappings of the linear map
To: "Mike Rapoport (Microsoft)" <rppt@kernel.org>
Cc: linux-mm@kvack.org, =?UTF-8?Q?Adrian_Barna=C5=9B?= <abarnas@google.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Andrew Morton <akpm@linux-foundation.org>, 
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, 
	Brendan Jackman <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand <david@kernel.org>, 
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Heiko Carstens <hca@linux.ibm.com>, 
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, 
	Kevin Brodsky <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, 
	Lorenzo Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal Hocko <mhocko@suse.com>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley <pjw@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Russell King <linux@armlinux.org.uk>, 
	Suren Baghdasaryan <surenb@google.com>, Thomas Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, 
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>, linux-arch@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, loongarch@lists.linux.dev, x86@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Thu, Nov 26, 2026 at 3:23=E2=80=AFAM Mike Rapoport (Microsoft)
<rppt@kernel.org> wrote:
>
> The core keeps a counter of the direct map entries at every page table
> level. A split moves an entry to the level below and counts a
> direct_map_level2_splits or direct_map_level3_splits event in /proc/vmsta=
t.
> The counters start from what the architecture mapped.
>
> arm64 never counts its linear map, so the core finds no large pages to ta=
ke
> a split from, and the split events stay at zero.
>
> Count the linear map when it is created at boot and on memory hotplug, an=
d
> when memory is removed. map_mem() maps the kernel alias and the KFENCE po=
ol
> before it maps all of memory over them, so only the entries that were emp=
ty
> count. The split of the linear map at boot, when not all CPUs support
> BBML3, bypasses the core, so count its splits as well.
>
> Report the counters in /proc/meminfo.

Hi Mike,

I had been working on this a couple of months ago. Please refer to
this patch: https://lore.kernel.org/linux-arm-kernel/20260609214205.1260279=
-1-yang@os.amperecomputing.com/

There are three tricky things for ARM64 if I remember correctly (my
memory is a little vague):
1. ARM64 supports CONT_PTE/CONT_PMD, we do prefer show the counters
for them too.
2. Memory hotunplug. The current memory hotunplug code doesn't handle
CONT_PTE/CONT_PMD because it is unnecessary if we don't need to count
the direct mapping entries.
3. Locking. IIRC, x86 protects the counters update with pgd_lock.
IIUC, ARM64 should need such a lock too.

Anyway I don't think I'm going to have time to work on this. So please
feel free to take the patch.

Thanks,
Yang

>
> Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> ---
>  arch/arm64/mm/mmu.c      | 28 ++++++++++++++++++++++++++++
>  arch/arm64/mm/pageattr.c | 13 +++++++++++++
>  2 files changed, 41 insertions(+)
>
> diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
> index 40c5ac95f574..c415b81fb6f3 100644
> --- a/arch/arm64/mm/mmu.c
> +++ b/arch/arm64/mm/mmu.c
> @@ -160,9 +160,19 @@ static void init_clear_pgtable(void *table)
>         dsb(ishst);
>  }
>
> +static void linear_map_count(unsigned long addr, enum pgtable_level leve=
l,
> +                            long nr)
> +{
> +       if (__is_lm_address(addr))
> +               direct_map_count_update(level, nr);
> +}
> +
>  static void init_pte(pte_t *ptep, unsigned long addr, unsigned long end,
>                      phys_addr_t phys, pgprot_t prot)
>  {
> +       unsigned long start =3D addr;
> +       long nr =3D 0;
> +
>         do {
>                 pte_t old_pte =3D __ptep_get(ptep);
>
> @@ -179,8 +189,12 @@ static void init_pte(pte_t *ptep, unsigned long addr=
, unsigned long end,
>                 BUG_ON(!pgattr_change_is_safe(pte_val(old_pte),
>                                               pte_val(__ptep_get(ptep))))=
;
>
> +               if (pte_none(old_pte))
> +                       nr++;
>                 phys +=3D PAGE_SIZE;
>         } while (ptep++, addr +=3D PAGE_SIZE, addr !=3D end);
> +
> +       linear_map_count(start, PGTABLE_LEVEL_PTE, nr);
>  }
>
>  static bool pte_range_has_valid_noncont(pte_t *ptep)
> @@ -274,6 +288,9 @@ static int init_pmd(pmd_t *pmdp, unsigned long addr, =
unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pmd_val(old_pmd),
>                                                       READ_ONCE(pmd_val(*=
pmdp))));
> +
> +                       if (pmd_none(old_pmd))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PMD,=
 1);
>                 } else {
>                         int ret;
>
> @@ -410,6 +427,9 @@ static int alloc_init_pud(p4d_t *p4dp, unsigned long =
addr, unsigned long end,
>                          */
>                         BUG_ON(!pgattr_change_is_safe(pud_val(old_pud),
>                                                       READ_ONCE(pud_val(*=
pudp))));
> +
> +                       if (pud_none(old_pud))
> +                               linear_map_count(addr, PGTABLE_LEVEL_PUD,=
 1);
>                 } else {
>                         ret =3D alloc_init_cont_pmd(pudp, addr, next, phy=
s, prot,
>                                                   pgtable_alloc, flags);
> @@ -750,6 +770,7 @@ static int split_to_ptes_pud_entry(pud_t *pudp, unsig=
ned long addr,
>                 return -ENOMEM;
>
>         split_pud(pudp, pud, pmdp, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PUD);
>
>         return 0;
>  }
> @@ -771,6 +792,7 @@ static int split_to_ptes_pmd_entry(pmd_t *pmdp, unsig=
ned long addr,
>         if (pmd_cont(pmd))
>                 split_contpmd(pmdp);
>         split_pmd(pmdp, pmd, ptep, false);
> +       direct_map_count_split(PGTABLE_LEVEL_PMD);
>
>         /*
>          * We have split the pmd directly to ptes so there is no need to
> @@ -1424,6 +1446,8 @@ static void unmap_hotplug_pte_range(pmd_t *pmdp, un=
signed long addr,
>                         flush_tlb_kernel_range(addr, addr + PAGE_SIZE);
>                         free_hotplug_page_range(pte_page(pte),
>                                                 PAGE_SIZE, altmap);
> +               } else {
> +                       direct_map_count_update(PGTABLE_LEVEL_PTE, -1);
>                 }
>                 /* unmap_hotplug_range() flushes TLB for !free_mapped */
>         } while (addr +=3D PAGE_SIZE, addr < end);
> @@ -1458,6 +1482,8 @@ static void unmap_hotplug_pmd_range(pud_t *pudp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pmd_page(pmd),
>                                                         PMD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PMD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> @@ -1489,6 +1515,8 @@ static void unmap_hotplug_pud_range(p4d_t *p4dp, un=
signed long addr,
>                                 flush_tlb_kernel_range(addr, addr + PAGE_=
SIZE);
>                                 free_hotplug_page_range(pud_page(pud),
>                                                         PUD_SIZE, altmap)=
;
> +                       } else {
> +                               direct_map_count_update(PGTABLE_LEVEL_PUD=
, -1);
>                         }
>                         /* unmap_hotplug_range() flushes TLB for !free_ma=
pped */
>                         continue;
> diff --git a/arch/arm64/mm/pageattr.c b/arch/arm64/mm/pageattr.c
> index a2f5266b77b2..5e6782ef4b6c 100644
> --- a/arch/arm64/mm/pageattr.c
> +++ b/arch/arm64/mm/pageattr.c
> @@ -9,6 +9,7 @@
>  #include <linux/sched.h>
>  #include <linux/vmalloc.h>
>  #include <linux/pageattr.h>
> +#include <linux/proc_fs.h>
>
>  #include <asm/cacheflush.h>
>  #include <asm/pgtable-prot.h>
> @@ -16,6 +17,18 @@
>  #include <asm/tlbflush.h>
>  #include <asm/kfence.h>
>
> +#ifdef CONFIG_PROC_FS
> +void arch_report_meminfo(struct seq_file *m)
> +{
> +       unsigned long levels =3D BIT(PGTABLE_LEVEL_PTE) | BIT(PGTABLE_LEV=
EL_PMD);
> +
> +       if (pud_sect_supported())
> +               levels |=3D BIT(PGTABLE_LEVEL_PUD);
> +
> +       cpa_report_meminfo(m, levels);
> +}
> +#endif
> +
>  void arch_cpa_decode_leaf(struct cpa_leaf *leaf)
>  {
>         enum pgtable_level level =3D leaf->level;
>
> --
> 2.53.0
>
>
