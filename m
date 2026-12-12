Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045378;
	b=qktaDlJ7YKpWQi3qxZ18ktcKh5F8tp7zH9Yx5UxKffvJ7OPFc7bZBcKXg70a7LcUc0aU
	 3h+P4ChZ/SbPsCz325ErX6g2aASWJAOQ5F1bEWMZ7fE0QLFQx1OoMlnk0EA8MPril7EHj
	 bifFNqiWuwCbCgjTVg5fDUTdSOKwwGXYKvYDG71DYMT8IIN5mUsJN3Zt9EzOpLvXMYI+4
	 sBt7Nl6QJfSub4u3YqVvdHVswY+Hpi0qAoTrgt3oghmc1qTO/S5wwh+G6+4J8dT4jaVU3
	 xZO2pC9dAgdHn4JC9RRXzu5pDHizay4Q3ulNQGFpdPjPxuX8c/N+HUpYhrMmxx6ZlUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045378;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=6NVYQtF2zG833fR5dEhJmtxf/QvxutUyUgTgGvyZ5u4=;
	b=i/eeRO21bm3PSeB11srimYar7jN2pMcwwVhuneJbMHd9mwNcEvhrr9Maq9feLU3GmfJ+
	 epJzIo15FYJQQK94ADeheTYHQuQ+hw+yCYBGkbViRKUqaHC3zUQ17Tfc+l3FKcP0qKO2g
	 4YEqV1jAINLlLMcQOn86VUEWpbWOJPgRXEl6SifAXafm+uAG7TIbc4kOdWiNiTbV2zYg7
	 l/0CIRjTRNtmkXTxGxHAHqEdng5CdIbCA0Jx438ywBn2peOtje5ziee52co19VlThupr7
	 69l7Oq2JjA6dGEQP4uHWCOO79G8OuiAfwaNipfbakrINE6vqf6DKAvNQWBtd80LnP8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jx7zVRIr;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 127C4606A336;
	Sat, 12 Dec 2026 03:16:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 127C4606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Jx7zVRIr
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id D9C3B15A1;
	Fri, 11 Dec 2026 19:16:14 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id B50883F7B4;
	Fri, 11 Dec 2026 19:16:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045377; bh=6P2DeEEZ6hp9K8QWpaxPqftUsVuXi5Zv98CMyOfnQbE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Jx7zVRIrH+Uu2FpNY2kYCSEKPG4i0AxTWj0UIKDwoDZDLSu7XcAiAj+IiBf9rNOFc
	 UqMdmggASXla6EQ86ra0n0tY2fVWmbUQLenh+YW6DoFcfzSqXrEfT+EbmYuA431FYB
	 SnTLNHiVGKMYt+bhLMT6GWm8zGrx4PzW99Ew6kg8=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 2/2] arm64: mm: Batch TLB invalidations for PTE fixmap mappings
Date: Sat, 12 Dec 2026 08:45:51 +0530
Message-ID: <20261212031551.3120295-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261212031551.3120295-1-linu.cherian@arm.com>
References: <20261212031551.3120295-1-linu.cherian@arm.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Reserve 64 fixmap slots for PTE-table mappings. Select successive
slots when mapping table pages and clear them after use. TLB flush is
deferred until all the slots are used.

Also drain any pending flushes at the end of the mapping operation.

This patch is based on Ryan Roberts' earlier fixmap batching patch and
incorporates his feedback to integrate batching into the existing
fixmap helpers.
Link: https://lore.kernel.org/all/20240404143308.2224141-5-ryan.roberts@arm.com/
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/fixmap.h  |  6 +++++-
 arch/arm64/include/asm/pgtable.h |  3 ---
 arch/arm64/mm/fixmap.c           | 11 ++++++++++
 arch/arm64/mm/mmu.c              | 37 ++++++++++++++++++++++++++++++--
 4 files changed, 51 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/fixmap.h b/arch/arm64/include/asm/fixmap.h
index 170c3502d723..ad48ff44e161 100644
--- a/arch/arm64/include/asm/fixmap.h
+++ b/arch/arm64/include/asm/fixmap.h
@@ -94,7 +94,10 @@ enum fixed_addresses {
 	 * Used for kernel page table creation, so unmapped memory may be used
 	 * for tables.
 	 */
-	FIX_PTE,
+#define NR_PTE_SLOTS		64
+	FIX_PTE_END,
+	FIX_PTE = FIX_PTE_END,
+	FIX_PTE_BEGIN = FIX_PTE_END + NR_PTE_SLOTS - 1,
 	FIX_PMD,
 	FIX_PUD,
 	FIX_P4D,
@@ -115,6 +118,7 @@ void __init early_fixmap_init(void);
 #define __early_set_fixmap __set_fixmap
 
 extern void __set_fixmap(enum fixed_addresses idx, phys_addr_t phys, pgprot_t prot);
+void clear_fixmap_nosync(enum fixed_addresses idx);
 
 #include <asm-generic/fixmap.h>
 
diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 6000905a2e86..2e0954abb277 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -855,9 +855,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 /* Find an entry in the third-level page table. */
 #define pte_offset_phys(dir,addr)	(pmd_page_paddr(READ_ONCE(*(dir))) + pte_index(addr) * sizeof(pte_t))
 
-#define pte_set_fixmap(addr)		((pte_t *)set_fixmap_offset(FIX_PTE, addr))
-#define pte_set_fixmap_offset(pmd, addr)	pte_set_fixmap(pte_offset_phys(pmd, addr))
-#define pte_clear_fixmap()		clear_fixmap(FIX_PTE)
 
 #define pmd_page(pmd)			phys_to_page(__pmd_to_phys(pmd))
 
diff --git a/arch/arm64/mm/fixmap.c b/arch/arm64/mm/fixmap.c
index f66a0016dd02..f89b609f1c58 100644
--- a/arch/arm64/mm/fixmap.c
+++ b/arch/arm64/mm/fixmap.c
@@ -134,6 +134,17 @@ void __set_fixmap(enum fixed_addresses idx,
 	}
 }
 
+void clear_fixmap_nosync(enum fixed_addresses idx)
+{
+	unsigned long addr = __fix_to_virt(idx);
+	pte_t *ptep;
+
+	BUG_ON(idx <= FIX_HOLE || idx >= __end_of_fixed_addresses);
+
+	ptep = fixmap_pte(addr);
+	__pte_clear(&init_mm, addr, ptep);
+}
+
 void *__init fixmap_remap_fdt(phys_addr_t dt_phys, int *size, pgprot_t prot)
 {
 	const u64 dt_virt_base = __fix_to_virt(FIX_FDT);
diff --git a/arch/arm64/mm/mmu.c b/arch/arm64/mm/mmu.c
index d4384131e10d..7b57822641ee 100644
--- a/arch/arm64/mm/mmu.c
+++ b/arch/arm64/mm/mmu.c
@@ -66,6 +66,36 @@ long __section(".mmuoff.data.write") __early_cpu_boot_status;
 static DEFINE_SPINLOCK(swapper_pgdir_lock);
 static DEFINE_MUTEX(fixmap_lock);
 
+static int pte_slot_next = FIX_PTE_BEGIN;
+
+static void flush_pte_fixmap_slots(void)
+{
+	unsigned long start = __fix_to_virt(FIX_PTE_BEGIN);
+	unsigned long end = __fix_to_virt(pte_slot_next);
+
+	if (pte_slot_next == FIX_PTE_BEGIN)
+		return;
+
+	flush_tlb_kernel_range(start, end);
+	pte_slot_next = FIX_PTE_BEGIN;
+}
+
+static inline pte_t *pte_set_fixmap(unsigned long addr)
+{
+	return (pte_t *)set_fixmap_offset(pte_slot_next, addr);
+}
+
+#define pte_set_fixmap_offset(pmd, addr)	pte_set_fixmap(pte_offset_phys(pmd, addr))
+
+static inline void pte_clear_fixmap(void)
+{
+	clear_fixmap_nosync(pte_slot_next);
+	if (--pte_slot_next < FIX_PTE_END)
+		flush_pte_fixmap_slots();
+	else
+		dsb(ishst);
+}
+
 void noinstr set_swapper_pgd(pgd_t *pgdp, pgd_t pgd)
 {
 	pgd_t *fixmap_pgdp;
@@ -504,11 +534,14 @@ static int __create_pgd_mapping_locked(pgd_t *pgdir, phys_addr_t phys,
 		ret = alloc_init_p4d(pgdp, addr, next, phys, prot, pgtable_alloc,
 				     flags);
 		if (ret)
-			return ret;
+			goto out;
 		phys += next - addr;
 	} while (pgdp++, addr = next, addr != end);
 
-	return 0;
+out:
+	/* Drain stale mappings before releasing fixmap_lock, also on error. */
+	flush_pte_fixmap_slots();
+	return ret;
 }
 
 static int __create_pgd_mapping(pgd_t *pgdir, phys_addr_t phys,
-- 
2.43.0

