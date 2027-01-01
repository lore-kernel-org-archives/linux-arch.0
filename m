Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798840701;
	b=VMbGH1SQLHyYP6mJRRVNFmFUiKmxGGn395TO1cIqmXdd7+abcqmiXnyEWdTK5A6jk8eQ
	 hqrq8mSbGXeY0Sl/+dCspMnPzYDtIa15SLMLH3VDIKgSbvAqvsN7tbsFjG1NI317mXaAz
	 fFxhrwBLtN6B18jSc/gWqrrqkEra2CmI+w+zDgnJK9dXnDWNBR079gyA8Owr2WkQAYj4l
	 pDnYJ/sFmM+3g3U04UdiNcbPU4gk207P0H4Hros5hY0t7UUyvq7RA/31gq29nNHQYeyJ5
	 tlafNkwIV5sO9I6t9ofFxQp2qxQbm3x8/9gGpiO3dYwVvje81OjkujfJ2tg3K0Egw1w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798840701;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wJ+lwq9+hAbnccspafMshN0YxPYXR0fiDOoJGkYZRs=;
	b=qqRItIvos4tAHz+ezZzdHb+d50uLsIpJhLStHLVUhsJ8/ZpQZu3VPzEojKrLkk14MzMt
	 4fwf70q5FKYq8sFlyk1vnGXcr1/dbscOsAJnH+xG6L5NKW3Ev2psFQEnqqBYXXeeG6D6F
	 RiiZhrKOvJ8Zfd5mT1WwcKMvbAsfK1HleZ5VbP4QcWbxkltqF1FKVlX9UCCNATlpX0sgq
	 boY5eJP7tkBhW+e5f7pvGBLkY2cs7KKYHpU7DD4HK5ZXUfs9KOa4DH9t+P+WCsMoDcQZi
	 mF/CJIx67YILup6Fzonl64Rcaqq7VGNz2QTgY2FMlgcfTrC0K1HNyfTyBcvSa2E1Pug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fav93zgJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9EBF1606A31F;
	Fri,  1 Jan 2027 21:58:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Fav93zgJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798840701;
	b=F8OAZ666tZ6DFJ2bEa1aTALtzk7ryryCd8ocao4ICpkebxp5CbT4TN22JaE5BPxkSMHI
	 i8yRCK6UaDOlzbtrSMl67730cf1NSmhI59YzBFkxpVviMtF7ubKoeScD+yAG6m9A/jxiM
	 kzg+9QHShUVqQekEt2Hd1DM281/4b9Z92zD99eqFFNr5BUNfXQ0MAfu8RykknNI69Y1E9
	 OiCQMCvKsA3fZkBGTIriUt9yQJbPUqsPLr4vFdEuw580Wp5wW4wL59BWK1K1i5Ra7IrDa
	 DTl99wUF5GpPEi2xm1UQh5xYdBSOy4DH7ZPSdnaxlW2gBJJvxRCeIGHdJg3TUwZ3vfA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798840701;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=1wJ+lwq9+hAbnccspafMshN0YxPYXR0fiDOoJGkYZRs=;
	b=eJQT1DFbNh8MVoP+DIo+UT0nBxk4N5SZ80FiLgeC60MYqWgy7OZPIdCWj8pzWY2ZI7j9
	 pMj7xjbUakusKRJS6VL5L/44tIY4ZtHThm30oy5O7mGy9Q4khrLU2+7Le3IdlzD/EICeR
	 0dh/iyTt3I/wDH1YwloOEjB4QNnWuww4q6B6ljHr4T2B9iH/aSxh/MDO4BeCN8LBEjPdX
	 zlxyHk2h2R3hXZeQYIA4j2rU0h5CWE9biYwEXPGY0q1moSsXjp8HnvypHans6oYU4ePUQ
	 C0v9Bf/G6VRUSBiqhhjGV1M3HikUvvUFYbGD5vMXF6bToeGkZxP0ib16hbvFczuEEyg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A655B1F000C4;
	Fri,  1 Jan 2027 21:58:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798840701;
	bh=1wJ+lwq9+hAbnccspafMshN0YxPYXR0fiDOoJGkYZRs=;
	h=From:Date:Subject:To:Cc:Reply-To;
	b=Fav93zgJaIn20CQoeD5TFpvSZb2wf+noBPMHSGKFxUmfrpWnBegdY3s6OL6u8tO1S
	 D9Gtd5l+2yHDvY3uioNdXRIwJfEs1Dc3Y7t6xv/UM9NuAEyyhQYJqYKZU7d0kmLCIc
	 f1m8s0NLVsZrhSBPHETcyMfkxrzjOqFPJwCRWOkfiADtqgoUraeJ0FPyXldqVxw7EQ
	 uyxwEfR6WXBymX2cR0d0BaH0H4efpyp1FzxFhu4ota8C0R5qIZvJGICRGCb7kNo4l/
	 cJPH5/j9fCohb23v0R5w6dmK4AQvkmUxFNMh2USTgBEvnL+xoyc9XlOCVN+YT4kuJl
	 SQzMchPomnCNQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 01BF456E1B;
	Fri,  1 Jan 2027 21:58:20 +0000 (UTC)
From: Peter Favrholdt via B4 Relay <devnull+linux.how.dk@kernel.org>
Date: Fri, 01 Jan 2027 22:58:19 +0100
Subject: [PATCH v2] arm64: hibernate: clean and invalidate pages to PoC
 across snapshot and restore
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
Message-Id: <20270101-arm64-hibernate-poc-v2-1-911d982416e7@how.dk>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ6CMBBG4auQWTtJqYLWqxAWpfzImFjIFIwJ4
 e5WXH6L9zZKUEGie7GR4i1JpphhTwWF0ccHWPpsssZeTWlK9vqqLzxKB41+Ac9TYAdT1e7c35w
 bKJezYpDPcW3av9PaPRGW34r2/QtBRfYwdwAAAA==
X-Change-ID: 20270101-arm64-hibernate-poc-9e05693d899f
To: Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Arnd Bergmann <arnd@arndb.de>, "Rafael J. Wysocki" <rafael@kernel.org>, 
 Len Brown <lenb@kernel.org>, Pavel Machek <pavel@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org, linux-arch@vger.kernel.org, 
 linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org, 
 Peter Favrholdt <linux@how.dk>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798840699; l=12136;
 i=linux@how.dk; s=20261224; h=from:subject:message-id;
 bh=HgW3BotQIdNRsMFLJHJEssHYNaCXeSofYlrghyGNW68=;
 b=lTxBKwgasZuhi+/xDtWYvufeFfP38tCDadVmiKyivFkrcKzMCB/wEAMI1+37xVJjzkTpaTgrK
 vlJ/Guje+eoDvnPvjL9hOyslD1PJwq5qOWxHghmh3Gt4LBt3GvUeGsw
X-Developer-Key: i=linux@how.dk; a=ed25519;
 pk=cbkfs6tFdODedO7bUx/BY9J8nSjRKU9ajNzIcwblsC8=
X-Endpoint-Received: by B4 Relay for linux@how.dk/20261224 with
 auth_id=1987
X-Original-From: Peter Favrholdt <linux@how.dk>
Reply-To: linux@how.dk
Content-Transfer-Encoding: 7bit

From: Peter Favrholdt <linux@how.dk>

On arm64, pages mapped as Normal Non-Cacheable (MT_NORMAL_NC /
pgprot_noncached, such as non-coherent DMA allocations and GPU firmware
or page-table buffers) remain mapped as cacheable Normal memory in the
kernel linear map. Across hibernation snapshot and restore, accessing
image pages through the linear map causes two coherency hazards:

1. Snapshot creation (copy_data_pages()): reading saveable pages through
   the cacheable linear map can hit stale speculative cache lines sitting
   above recent non-coherent device writes in DRAM.
2. Image restore: pages restored either via restore_pblist in
   swsusp_arch_suspend_exit() (previously cleaned only to PoU) or
   written directly into free target page frames (including zero pages)
   leave dirty or clean cache lines in the linear map, shadowing DRAM or
   later evicting stale lines over subsequent non-coherent device writes.

Add dcache_clean_inval_poc_nosync() and arch_hibernate_flush_page_nosync()
/ arch_hibernate_flush_sync() hooks so hibernate_flush_pages() batches
per-page PoC clean+invalidate operations with a single trailing dsb(sy):
- before copying saveable pages in copy_data_pages(), and
- in snapshot_write_finalize() for pages restored directly into their
  target page frames (including zero pages).

In swsusp_arch_suspend_exit(), hoist raw_dcache_line_size out of the
restore_pblist loop and clean+invalidate each copied page to PoC via
dcache_by_myline_op_nosync civac (preserving ARM64_WORKAROUND_4311569)
followed by dsb sy.

Fixes: 82869ac57b5d ("arm64: kernel: Add support for hibernate/suspend-to-disk")
Signed-off-by: Peter Favrholdt <linux@how.dk>
---
Changes in v2:
- Batch per-page PoC clean+invalidate operations via dcache_clean_inval_poc_nosync()
  with a single trailing dsb(sy) instead of issuing a barrier per page.
- Flush pages restored directly into free target page frames (including zero
  pages) in snapshot_write_finalize(), not only restore_pblist bounce pages.
- Use dcache_by_myline_op_nosync civac (preserving ARM64_WORKAROUND_4311569)
  and hoist raw_dcache_line_size out of the restore_pblist loop in
  swsusp_arch_suspend_exit().
- Add Fixes: 82869ac57b5d ("arm64: kernel: Add support for hibernate/suspend-to-disk").
- Link to v1: https://lore.kernel.org/r/20261227-arm64-hibernate-poc-v1-1-244055d0b6b0@how.dk
---
 arch/arm64/include/asm/cacheflush.h | 14 ++++++++++
 arch/arm64/kernel/hibernate-asm.S   | 28 +++++++++-----------
 arch/arm64/mm/cache.S               | 16 +++++++++++
 include/asm-generic/cacheflush.h    | 12 +++++++++
 kernel/power/snapshot.c             | 53 ++++++++++++++++++++++++++++++++++++-
 5 files changed, 107 insertions(+), 16 deletions(-)

diff --git a/arch/arm64/include/asm/cacheflush.h b/arch/arm64/include/asm/cacheflush.h
index 382b4ac373..26dce0f263 100644
--- a/arch/arm64/include/asm/cacheflush.h
+++ b/arch/arm64/include/asm/cacheflush.h
@@ -72,6 +72,7 @@
 extern void caches_clean_inval_pou(unsigned long start, unsigned long end);
 extern void icache_inval_pou(unsigned long start, unsigned long end);
 extern void dcache_clean_inval_poc(unsigned long start, unsigned long end);
+void dcache_clean_inval_poc_nosync(unsigned long start, unsigned long end);
 extern void dcache_inval_poc(unsigned long start, unsigned long end);
 extern void dcache_clean_poc(unsigned long start, unsigned long end);
 extern void dcache_inval_poc_nosync(unsigned long start, unsigned long end);
@@ -141,6 +142,19 @@ static __always_inline void icache_inval_all_pou(void)
 	dsb(ish);
 }
 
+#define arch_hibernate_flush_page_nosync arch_hibernate_flush_page_nosync
+static inline void arch_hibernate_flush_page_nosync(void *addr)
+{
+	dcache_clean_inval_poc_nosync((unsigned long)addr,
+				      (unsigned long)addr + PAGE_SIZE);
+}
+
+#define arch_hibernate_flush_sync arch_hibernate_flush_sync
+static inline void arch_hibernate_flush_sync(void)
+{
+	dsb(sy);
+}
+
 #include <asm-generic/cacheflush.h>
 
 #endif /* __ASM_CACHEFLUSH_H */
diff --git a/arch/arm64/kernel/hibernate-asm.S b/arch/arm64/kernel/hibernate-asm.S
index ef8c0b926d..51339b5b04 100644
--- a/arch/arm64/kernel/hibernate-asm.S
+++ b/arch/arm64/kernel/hibernate-asm.S
@@ -25,8 +25,8 @@
  *
  * Because this code has to be copied to a 'safe' page, it can't call out to
  * other functions by PC-relative address. Also remember that it may be
- * mid-way through over-writing other functions. For this reason it contains
- * code from caches_clean_inval_pou() and uses the copy_page() macro.
+ * mid-way through over-writing other functions. For this reason it uses
+ * dcache_by_myline_op_nosync and the copy_page() macro.
  *
  * This 'safe' page is mapped via ttbr0, and executed from there. This function
  * switches to a copy of the linear map in ttbr1, performs the restore, then
@@ -36,9 +36,9 @@
  *
  * All of memory gets written to, including code. We need to clean the kernel
  * text to the Point of Coherence (PoC) before secondary cores can be booted.
- * Because the kernel modules and executable pages mapped to user space are
- * also written as data, we clean all pages we touch to the Point of
- * Unification (PoU).
+ * Because kernel modules, user executable pages, and non-cacheable DMA /
+ * driver buffers are also written via the cacheable linear map, we clean and
+ * invalidate all pages we touch to the Point of Coherence (PoC).
  *
  * x0: physical address of temporary page tables
  * x1: physical address of swapper page tables
@@ -62,6 +62,7 @@ SYM_TYPED_FUNC_START(swsusp_arch_suspend_exit)
 
 	/* walk the restore_pblist and use copy_page() to over-write memory */
 	mov	x19, x3
+	raw_dcache_line_size x11, x2
 
 1:	ldr	x10, [x19, #HIBERN_PBE_ORIG]
 	mov	x0, x10
@@ -69,20 +70,17 @@ SYM_TYPED_FUNC_START(swsusp_arch_suspend_exit)
 
 	copy_page	x0, x1, x2, x3, x4, x5, x6, x7, x8, x9
 
+	/*
+	 * Clean and invalidate the copied page to PoC so non-cacheable DMA /
+	 * driver mappings (MT_NORMAL_NC, pgprot_noncached) see restored data
+	 * in DRAM without stale or dirty linear-map cache aliases.
+	 */
 	add	x1, x10, #PAGE_SIZE
-	/* Clean the copied page to PoU - based on caches_clean_inval_pou() */
-	raw_dcache_line_size x2, x3
-	sub	x3, x2, #1
-	bic	x4, x10, x3
-2:	/* clean D line / unified line */
-alternative_insn "dc cvau, x4",  "dc civac, x4",  ARM64_WORKAROUND_CLEAN_CACHE
-	add	x4, x4, x2
-	cmp	x4, x1
-	b.lo	2b
+	dcache_by_myline_op_nosync civac, x10, x1, x11, x2
 
 	ldr	x19, [x19, #HIBERN_PBE_NEXT]
 	cbnz	x19, 1b
-	dsb	ish		/* wait for PoU cleaning to finish */
+	dsb	sy		/* wait for PoC cleaning to finish */
 
 	/* switch to the restored kernels page tables */
 	break_before_make_ttbr_switch	x25, x21, x6, x8
diff --git a/arch/arm64/mm/cache.S b/arch/arm64/mm/cache.S
index ab75c050f5..df513da73d 100644
--- a/arch/arm64/mm/cache.S
+++ b/arch/arm64/mm/cache.S
@@ -114,6 +114,22 @@ SYM_FUNC_START(__pi_dcache_clean_inval_poc)
 SYM_FUNC_END(__pi_dcache_clean_inval_poc)
 SYM_FUNC_ALIAS(dcache_clean_inval_poc, __pi_dcache_clean_inval_poc)
 
+/*
+ *	dcache_clean_inval_poc_nosync(start, end)
+ *
+ *	Issue the instructions to clean and invalidate D-cache lines for the
+ *	interval [start, end) to the PoC. Not necessarily completed until an
+ *	explicit dsb sy afterward.
+ *
+ *	- start   - virtual start address of region
+ *	- end     - virtual end address of region
+ */
+SYM_FUNC_START(__pi_dcache_clean_inval_poc_nosync)
+	dcache_by_line_op_nosync civac, x0, x1, x2, x3
+	ret
+SYM_FUNC_END(__pi_dcache_clean_inval_poc_nosync)
+SYM_FUNC_ALIAS(dcache_clean_inval_poc_nosync, __pi_dcache_clean_inval_poc_nosync)
+
 /*
  *	dcache_clean_pou(start, end)
  *
diff --git a/include/asm-generic/cacheflush.h b/include/asm-generic/cacheflush.h
index 7ee8a179d1..34db32c9e6 100644
--- a/include/asm-generic/cacheflush.h
+++ b/include/asm-generic/cacheflush.h
@@ -103,6 +103,18 @@ static inline void flush_cache_vunmap(unsigned long start, unsigned long end)
 }
 #endif
 
+#ifndef arch_hibernate_flush_page_nosync
+static inline void arch_hibernate_flush_page_nosync(void *addr)
+{
+}
+#endif
+
+#ifndef arch_hibernate_flush_sync
+static inline void arch_hibernate_flush_sync(void)
+{
+}
+#endif
+
 #ifndef copy_to_user_page
 #define copy_to_user_page(vma, page, vaddr, dst, src, len)	\
 	do { \
diff --git a/kernel/power/snapshot.c b/kernel/power/snapshot.c
index 69e526319f..9ada99b88a 100644
--- a/kernel/power/snapshot.c
+++ b/kernel/power/snapshot.c
@@ -33,6 +33,7 @@
 #include <linux/set_memory.h>
 #include <linux/kfence.h>
 
+#include <linux/cacheflush.h>
 #include <linux/uaccess.h>
 #include <asm/mmu_context.h>
 #include <asm/tlbflush.h>
@@ -1503,6 +1504,40 @@ static inline int copy_data_page(unsigned long dst_pfn, unsigned long src_pfn,
 }
 #endif /* CONFIG_HIGHMEM */
 
+#ifdef arch_hibernate_flush_page_nosync
+static void hibernate_flush_pages(struct memory_bitmap *bm)
+{
+	unsigned long pfn;
+
+	memory_bm_position_reset(bm);
+	for (;;) {
+		struct page *page;
+
+		pfn = memory_bm_next_pfn(bm);
+		if (unlikely(pfn == BM_END_OF_MAP))
+			break;
+
+		page = pfn_to_page(pfn);
+		if (PageHighMem(page) || hibernate_map_page(page))
+			continue;
+
+		arch_hibernate_flush_page_nosync(page_address(page));
+		if (unlikely(is_kfence_address(page_address(page))))
+			arch_hibernate_flush_sync();
+		hibernate_unmap_page(page);
+	}
+	arch_hibernate_flush_sync();
+}
+
+static inline void hibernate_mark_non_direct_page(struct memory_bitmap *bm)
+{
+	memory_bm_clear_current(bm);
+}
+#else
+static inline void hibernate_flush_pages(struct memory_bitmap *bm) {}
+static inline void hibernate_mark_non_direct_page(struct memory_bitmap *bm) {}
+#endif
+
 /*
  * Copy data pages will copy all pages into pages pulled from the copy_bm.
  * If a page was entirely filled with zeros it will be marked in the zero_bm.
@@ -1531,6 +1566,12 @@ static int copy_data_pages(struct memory_bitmap *copy_bm,
 			if (page_is_saveable(zone, pfn))
 				memory_bm_set_bit(orig_bm, pfn);
 	}
+	/*
+	 * Clean and invalidate saveable linear-map pages to PoC before copying
+	 * so non-cacheable DMA / driver pages do not capture stale speculative
+	 * cache lines over device DRAM writes.
+	 */
+	hibernate_flush_pages(orig_bm);
 	memory_bm_position_reset(orig_bm);
 	memory_bm_position_reset(copy_bm);
 	copy_pfn = memory_bm_next_pfn(copy_bm);
@@ -2752,8 +2793,10 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
 		return ERR_PTR(-EFAULT);
 
 	page = pfn_to_page(pfn);
-	if (PageHighMem(page))
+	if (PageHighMem(page)) {
+		hibernate_mark_non_direct_page(bm);
 		return get_highmem_page_buffer(page, ca);
+	}
 
 	if (swsusp_page_is_forbidden(page) && swsusp_page_is_free(page))
 		/*
@@ -2766,6 +2809,7 @@ static void *get_buffer(struct memory_bitmap *bm, struct chain_allocator *ca)
 	 * The "original" page frame has not been allocated and we have to
 	 * use a "safe" page frame to store the loaded page.
 	 */
+	hibernate_mark_non_direct_page(bm);
 	pbe = chain_alloc(ca, sizeof(struct pbe));
 	if (!pbe)
 		return ERR_PTR(-ENOMEM);
@@ -2899,6 +2943,13 @@ int snapshot_write_finalize(struct snapshot_handle *handle)
 	error = hibernate_restore_protect_page(handle->buffer);
 	/* Do that only if we have loaded the image entirely */
 	if (handle->cur > 1 && handle->cur > nr_meta_pages + nr_copy_pages + nr_zero_pages) {
+		/*
+		 * Pages restored via restore_pblist are cleaned and invalidated
+		 * to PoC in swsusp_arch_suspend_exit(). Flush pages that were
+		 * restored directly into their target page frames (including
+		 * zero pages) so non-cacheable mappings observe restored DRAM.
+		 */
+		hibernate_flush_pages(&orig_bm);
 		memory_bm_recycle(&orig_bm);
 		free_highmem_data();
 	}

---
base-commit: 47c288728a64eb14e1a8f739bcb6309dcb0173e7
change-id: 20270101-arm64-hibernate-poc-9e05693d899f

Best regards,
--  
Peter Favrholdt <linux@how.dk>


