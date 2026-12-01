Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144844;
	b=v93T9vmM2zFQM3/sRurc8Y4UdxSTtXfF2kHjVQ4fjTY6O5Ks0T1QVqSurv48zQsTsqww
	 gWTp32JKonBO87wvx2igr+d2+jq7XB+rwYb9RgucaAC0WUPkXRPDrGmRzvzkhnq2AW881
	 6DnHSwSMPGoAmF/3+1yf+MMCyJPHu14X3QvwToT/l240idv8xahi0T7WBCkUnumZmICBw
	 Z8fTqcLRffZbJx8Ey3ETderiv3WpjPISXxiErEKrQM+Km08Ad5wrmoTpfNkaMcILi2GV5
	 UJc//LG9pa86k9atJ8UUcS4uLVseyexQ/tFDfMG+8w9Nm0ovjh5H2P8CAu31bd1Ky1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144844;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=aOIMV6ZjYiSfoXR7afTuNXH0gJ4m0b1Fvq4wjReTVDA=;
	b=yaTWmFUkh2IllULeH7B9skDyZWyGK14HDSi6xAECxJKu5oRUW5TjqgAy0ZSB7UZrZjzF
	 h3eMEC4TFp3geEyEHIs13s2Jcc+q0hmcpTHVFtgytvW5/sVdYxfwi3Vx0cAxkLi2Cu81t
	 he2Qqadev/sdONZTr/J7dNnI2v6/YNjxCe4lSV30OxI9VSaWZsXBqJdfov+7XmdOpYwv+
	 F3E7ijq5lNQbMlIILRJP7NndD4JBOE2ao3GSN0POLBWG5JWkJflixLKFAuLxMQIFXZUoQ
	 j2RYpbZIADyVabxewjtCyKOC2xtP2Xx3zxP9zBPaEvHlqNdY4usFxiEuYsNmUWXfbpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="dQaOcUQ/";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B829A606A31A;
	Tue,  1 Dec 2026 17:07:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B829A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=dQaOcUQ/
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C082339;
	Tue,  1 Dec 2026 09:07:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 547063F7D8;
	Tue,  1 Dec 2026 09:07:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144843; bh=P7ri5L2gwiyqF6NCfkFEkemwlK5jXEdpGDHuTRfh9Kc=;
	h=From:Subject:Date:To:Cc:From;
	b=dQaOcUQ/cVuVQ+/dE2eWWUNZ39Clag+uXnt2Pa6OCsTs4pn7v1ULh+FKLi8lbBzhO
	 lrAKDTfvvkKruwwmsN4thMw0y/rR9delIjL2ycNBgK8g5k1SpBPWikpabj7s7vUkMM
	 VGeq5sFUKS5UW5cGOcAftUs17/TjknE8NPRktFuU=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Subject: [PATCH v4 00/20] mm: change behavior of pXdp_get()/pXd_page() in
 compile-time folded pgtable
Date: Tue, 01 Dec 2026 17:07:02 +0000
Message-Id: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIALf+DmsC/23QTW6DMBAF4KtErEs1PzY2XfUeVVWZ8dCwIESQo
 kRR7l6TRZtglmPpew/etZh07HQq3nbXYtS5m7rhkA7zsitkHw7fWnYx3QUBVeCIyvjT95ev4+l
 85JKdwei8iIO2SOI4atud72kfn+ned9NpGC/38JmW1+2cmUooY62mCZFRIbyHsX+VoV9CF4EIG
 8J5b6AhFcfyJ5bemR+7/LPkJBupoGkDqXJcd4FjzIUPwnU03qOVTHgwuXBVrBnAO9A2F7ghVNI
 CFtjGALkgmwtkVwlWtWfJO+r1Zouw0be2QSeU/wciQy6MXT43eI2gzyvj/8o1rTbDJCUakLbyZ
 OhB3m63X3ceDj12AgAA
To: Russell King <linux@armlinux.org.uk>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
 Arnd Bergmann <arnd@arndb.de>, Andrew Morton <akpm@linux-foundation.org>, 
 Kairui Song <kasong@tencent.com>, Qi Zheng <qi.zheng@linux.dev>, 
 Shakeel Butt <shakeel.butt@linux.dev>, Barry Song <baohua@kernel.org>, 
 Axel Rasmussen <axelrasmussen@google.com>, Yuanchu Xie <yuanchu@google.com>, 
 Wei Xu <weixugc@google.com>, Johannes Weiner <hannes@cmpxchg.org>, 
 David Hildenbrand <david@kernel.org>, Michal Hocko <mhocko@kernel.org>, 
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
 Stafford Horne <shorne@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 loongarch@lists.linux.dev, linux-mips@vger.kernel.org, 
 linux-arch@vger.kernel.org, linux-mm@kvack.org, kvm@vger.kernel.org, 
 kvm-riscv@lists.infradead.org, linux-riscv@lists.infradead.org, 
 linux-openrisc@vger.kernel.org, stable@vger.kernel.org, 
 Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>, Sohil Mehta <sohil.mehta@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=9992; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=P7ri5L2gwiyqF6NCfkFEkemwlK5jXEdpGDHuTRfh9Kc=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv66d0EmNHd0Z/NjD13ncg8434KhXEpxVe7Sx
 EZ6pgfnf7CJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+ugAKCRBt1cPRWsUx
 M20tDACVT4PkYkgU151wiGiX8fHTnLS/MtlmMMtPPiILW1OxBooWrOXtXzP/2DyS/wQP6bK6fLe
 aKwAp13NH25FOOwT9BAgRpwvBCRZ4EQblvmaJqgwDXZWwi3Poev3S4tVXaDxBxvAAkM2Z9R7r/T
 SBtRJVoGe72Ji/XwiJ8HvKi7P8aRIBZImaFmwZ6llnYaZgWfY8DutGYzS9gJzEZkj7ktCN7Iaep
 LG4MYp65UQGH4a63dbBU5z5hm1GMfLJzMMv+XqXcDXUPEwXAD+FJxViPU4oC137GfCy8QOl2WjR
 DLs06g9V7Gpf/qVOtRcXd7rjnEOIl8bKDwohfN4RoT4avyfnx2eDa1wxfTmkCfjdmJxvImWM7CL
 RZfLruPbQNMd8BG/gDjZJio1ZiVoblrS5PBn3wLBmQt1JRKwaq1u00uCXQ1Stku8lfD05Ct4DG5
 o2t0yids3CKowkvCPDP3iZeslyV+AAJUEVANx0CZfRRAMS1C23RQVT2NcgJCnveqDiz78=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

Using ptep_get() and its counterparts in common code is suboptimal on
kernel configurations with generic compile-time folded page tables.
By default, ptep_get() and its friends expand to READ_ONCE(),
forcing the compiler to emit a load even when the value is not used afterwards.

This issue was recently reported by Christophe Leroy [1] for ppc32
preventing further code conversion to ptep_get()/pmdp_get()/... helper
and the same behavior can also be observed on arm64 when built with
2- or 3-level page tables

For example, perf_get_page_size() in arm64 with CONFIG_PGTABLE_LEVEL=3:

00000000000052a0 <perf_get_page_size>:
    ...
    52dc: d53b4234     mrs	x20, DAIF
    52e0: d50343df     msr	DAIFSet, #0x3
    ...
    52fc: d35e9a69     ubfx	x9, x19, #30, #9        /* pud_offset_lockless() */
    5300: f9403508     ldr	x8, [x8, #0x68]
    5304: f869790a     ldr	x10, [x8, x9, lsl #3]   /* pudp_get() */
    5308: f90007ea     str	x10, [sp, #0x8]
    530c: f8697908     ldr	x8, [x8, x9, lsl #3]    /* pudp_get() */
    ...
    5360: 90000009     adrp	x9, 0x5000 <perf_prepare_sample+0x548>
    5364: 92746908     and	x8, x8, #0x7ffffff000
    5368: d3557675     ubfx	x21, x19, #21, #9       /* pmd_offset_lockless() */
    ...
    5394: f8757ac8     ldr	x8, [x22, x21, lsl #3]  /* pmdp_get() */

Although the pud is folded with PGTABLE_LEVELS=3, pudp_get() still uses
READ_ONCE(), resulting in a redundant load of the folded pud.

To prevent generating suboptimal code, make pXdp_get() return a dummy
entry for compile-time folded page tables, make the helpers such as
pXd_offset()/pXd_offset_lockless(), set_pXd() validate dummy entries
at compile time to catch the wrong usage and prohibit calls to
pXd_page() in pgtable-nopXd.h.

Existing code that directly manipulates folded page-table levels using
set_pgd(), pgd_page_vaddr(), and related helpers on real entries keeps
working as before. Only passing dummy entries obtained through
pXdp_get() is rejected at compile time, and pXd_page() can no longer be
used for folded levels.

As pXdp_get() can return a *dummy* entry, code that uses the stack
value holding the pXdp_get() result can be problematic:

  1. Passing the address of the stack value holding the pXdp_get() result
     to pXd_offset(), for example:

       pud_t *pudp, pud;
       pmd_t *pmdp;

       pud = pudp_get(pudp);
       pmdp = pmd_offset(&pud, address);

     (e.g. host_pfn_mapping_level() in loongarch).

  2. Using the pXdp_get() result to use as argument of pXd_val() and
     to check prot without checking pgtable is folded.
     for example, x86's effective_prot().

  3. Using set_pXd() with pXdp_get() will set problematic dummy entry
     in folded page table like:

       set_pXd(pxdp, pXdp_get(pxdp_k));

  4. Using pgd_page_vaddr() to get the first-level pgtable.
     passing dummy pxdp_get() for pgd_page_vaddr() will return wrong
     address. Therefore, make pgd_page_vaddr() and pXd_pgtable() to
     trigger the error for improper usage with folded dummy entry in the
     generic compile-time folded pgtable.

Thankfully, above cases are rare since (1) most of usage using
+pXd_offset() with result of upper pXd_offset(), (2) it's extremely
rare to use pXd_val() for non-leaf entry in the kernel,
(3) is to handle the vmalloc_fault or set the first level of page table
and (4) to setup early page table and etc.

Therefore, properly handle this uncommon and problematic pattern, and
document the current design of compile-time folded page tables.

This patch is based on mm-unstable.

Future work
===========
 - print_bad_page_map() and show_pte() still print dummy values
   instead of printing the same content for all generic compile-time
   folded page tables. We might want to skip printing dummy values later.

 - We currently catch abuse of dummy values on the stack at compile-time by
   relying on constant propagation by the compiler. Usama's work [2] on using
   distinct types for sw vs. hw PTEs could help here as well."

 - Clean up vmalloc fault handling by synchronizing the vmalloc entry on
   32-bit architectures. This code is almost identical across architectures.

 - Unfortunately, the current design of compile-time folded page tables appears
   to be internally consistent but confusing. For example,
   when CONFIG_PGTABLE_LEVELS is 2, p4d, pud, and pmd are expected to
   be folded into pgd. However, the architecture code uses set_pmd()
   to update the top-level page-table entry, even though it includes pgtable-nopmd.h.

   In the future, it would be good to eliminate this source of confusion,
   possibly by treating all folded upper levels consistently as dummy wrappers
   around the highest real page-table level:

         NOPGD
   --> +------+           P4D
       | ptr0 |-------> +------+           PUD
       +------+         | ptr0 |-------> +-----+
                        | ptr1 |-        | ptr | -------> ...
                        | ptr2 | \       | ptr |
                        | ptr3 |  \        ...
                          ...      \
                                    \        PUD
                                     +----> +-----+
                                            | ptr | -------> ...
                                            | ptr |
                                              ...

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Link: [2] https://lore.kernel.org/r/74182e50-b54f-4d2d-a27f-3a59a538d6bc@arm.com

Patch History
=============
from v3 to v4:
  - reparse some commit message and clean extra space.
  - Link to v3: https://lore.kernel.org/r/20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com

from v2 to v3:
  - rebased on the latest mm-core/for-next
  - add fixes tags.
  - https://lore.kernel.org/all/20261102-dummy_ptxp3-v2-0-78840b2ec73c@arm.com/

from v1 to v2:
  - fix docutils warning.
  - Link to v1: https://lore.kernel.org/r/20260921-dummy_ptxp3-v1-0-cd40cf68242e@arm.com

from RFC v3 to v1:
  - Drop and rebase for CONFIG_X86_DIRECT_GBPAGES and use the Dave's
    patch (https://lore.kernel.org/all/20260902194718.E1FF3041@davehans-spike.ostc.intel.com/)
  - Link to RFC v3: https://lore.kernel.org/r/20260902-dummy_ptxp3-v3-0-5d8f5b17c25c@arm.com

from RFC v2 to RFC v3:
  - repasre commit message
  - move ptdump_pgtable_first_level() into pgalloc.h
  - skip the huge pud operation when CONFIG_X86_DIRECT_GBPAGES is disabled
  - docuemtns compile-time folded page table
  - drop the applied patch.
  - Link to RFC v2: https://lore.kernel.org/all/20260722-dummy_ptxp3-v2-0-d9e4bad31e0a@arm.com/

from RFC v1 to RFC v2:
  - Restore slient fallback to next pXd in set_pXd() and pXd_pgtable()
    and add check whether they're called with dummy entry.
  - Add some comment for returning first entry of pgd in arm with
    2 pgtable-level
  - Link to RFC v1: https://lore.kernel.org/all/20260713135614.1618183-1-yeoreum.yun@arm.com/

---
Dave Hansen (1):
      x86/mm: Introduce helper for checking direct map 1G page support

David Hildenbrand (Arm) (13):
      mm/pgtable: define (pgd|p4d|pud)_offset_lockless() for folded page tables
      ARM: mm: make nommu pgd_t a scalar
      ARM: mm: make 2-level pgd_t a scalar
      ARM: mm: remove custom pgdp_get()
      LoongArch: mm: define pud_leaf() only when PUD exists
      MIPS: mm: define pud_leaf() only when PUD exists
      mm/pgtable: define (pgd|p4d|pud)_leaf() for folded page tables
      openrisc: mm: drop __pmd_offset()
      mm/pgtable: optimize pmdp_get() and friends for folded pagetable levels
      mm/pgtable: catch abuse of folded dummy pgd_t/p4d_t/pud_t
      mm/pgtable: disallow pXd_page() and friends with folded dummy values
      mm/pgtable: disallow calling folded set_pgd/set_p4d/set_pud with dummy
      Documentation: mm: clarify behaviour of compile-time folded page tables

Yeoreum Yun (6):
      LoongArch: KVM: Don't pass stack copies of pXd to pXd_offset()
      RISC-V: KVM: Don't pass stack copies of pXd to pXd_offset()
      RISC-V: mm: use proper set_pXd() for generic compile-time folded patable in vmalloc_fault()
      mm/pgtable: redefine PGTABLE_LEVEL enum with ascending order from PGD
      x86/mm: Use pgtable_level enum in effective_prot_pXd()
      x86/mm: Carve out the generic compile-time folded pgtable case in effective_prot()

 Documentation/mm/page_tables.rst            | 84 +++++++++++++++++++++++++----
 arch/arm/include/asm/page-nommu.h           |  4 +-
 arch/arm/include/asm/pgtable-2level-types.h | 20 +++++--
 arch/arm/include/asm/pgtable.h              |  2 -
 arch/arm64/include/asm/pgtable.h            | 23 --------
 arch/loongarch/include/asm/pgtable.h        |  2 +
 arch/loongarch/kvm/mmu.c                    | 20 ++++---
 arch/mips/include/asm/pgtable.h             |  2 +
 arch/openrisc/include/asm/pgtable.h         |  3 --
 arch/riscv/kvm/mmu.c                        | 20 ++++---
 arch/riscv/mm/fault.c                       | 52 +++++++++++-------
 arch/x86/include/asm/pgtable.h              | 14 +++++
 arch/x86/kernel/cpu/common.c                |  2 +-
 arch/x86/kernel/machine_kexec_64.c          |  2 +-
 arch/x86/mm/dump_pagetables.c               | 18 ++++---
 arch/x86/mm/init.c                          |  2 +-
 arch/x86/mm/pat/set_memory.c                |  6 +--
 include/asm-generic/pgtable-nop4d.h         | 53 ++++++++++++++----
 include/asm-generic/pgtable-nopmd.h         | 54 +++++++++++++++----
 include/asm-generic/pgtable-nopud.h         | 54 +++++++++++++++----
 include/linux/pgtable.h                     | 69 +++++++++++++++++-------
 21 files changed, 366 insertions(+), 140 deletions(-)
---
base-commit: c6f53520f32302ea64cbcfd7cc25a31081e34548
change-id: 20260722-dummy_ptxp3-3741d78cc70f

Best regards,
-- 
Sincerely,
Yeoreum Yun

