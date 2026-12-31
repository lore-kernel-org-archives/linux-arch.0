Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798688182;
	b=whQgsrty3bo00ZoBIDkKUuv7b5e6j1/rhRFv/YG6XrlCf2FYEEGxiVdKdtYpvlc/l/0V
	 VgQ9r9GAwwUMHR9D/30T7YLk+sm1SgErNO0mbvGEJXiOiBbO1AzIVEyIkvwaw/yAdwkCi
	 LzbNg4xsEwdAr+I5MEs1XutqGNXG+NeDRdWfckkca7GSUocFm7SZDRe6+VHI/hFJYTdaZ
	 JDmDFsxT9oSeCMir80/wf3/nvTvKDetOVuz646qpTqXXEXSUqQAK6l2ScBIPshGg+CrCv
	 FDItFZ419KRm8RPJ9SESuhfL2KUonXzwftjYznpf5hpGX0cVOCfjxMtsBzsOd+DUcOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798688182;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:Content-Language:From:To:Cc:
	 References:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=NwI5LO6UO+852Qc7aiXhwfkuD7uPTlKFv7/N54BYRUE=;
	b=mwwOEfYwT7d2gnbSejVICVRw3lldljfH2WM7wulmWB8++oC3uUOvPZXNp2IL2DTpfJsv
	 brz4Ic/Zx6E02MUi3uWkfh84uC8ZPYyE+YbArTNESieHbhAq91JRwlJgyzqu+vhrN3/ms
	 sEjSJaBlakm0AyUAEgZ/QH9uovkVN1MwcJM3R1CeRF35CU/fE6mWSd3MP7IrAayWJzkH/
	 jtRIoE4PJGudSBimzEucXu2wmhFz1tTY7D2WX322p8E07oyTFTsYkocESoMbhc5I7tCy1
	 dma1xqCXRu+8ApWNf7n1peXJd73hHXynx6f94XzIxnx1nBKdWovAcIaRRWFjur+P6GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=allwinnertech.com;
	spf=pass smtp.mailfrom=allwinnertech.com;
	arc=none smtp.remote-ip=115.124.28.98
Received: from out28-98.mail.aliyun.com (out28-98.mail.aliyun.com [115.124.28.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A12D5606A683
	for <linux-arch@vger.kernel.org>; Thu, 31 Dec 2026 03:36:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A12D5606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=allwinnertech.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=allwinnertech.com
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.515245|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.105196-0.00291028-0.891894;FP=5328542659988373225|1|1|8|0|-1|-1|-1;HT=maildocker-contentspam033037071049;MF=victor@allwinnertech.com;NM=1;PH=DS;RN=10;RT=10;SR=0;TI=SMTPD_---.ka1GvEz_1798688170;
Received: from 192.168.220.176(mailfrom:victor@allwinnertech.com fp:SMTPD_---.ka1GvEz_1798688170 cluster:ay29)
          by smtp.aliyun-inc.com;
          Thu, 31 Dec 2026 11:36:11 +0800
Message-ID: <7e46cd1b-242d-74c6-d9ec-435ccd677869@allwinnertech.com>
Date: Thu, 31 Dec 2026 11:36:10 +0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:91.0) Gecko/20100101
 Thunderbird/91.9.0
Subject: [PATCH v2] ARM: tlb: make pmd_free_tlb() a no-op for folded PMD
Content-Language: en-US
From: Victor Hassan <victor@allwinnertech.com>
To: Russell King <linux@armlinux.org.uk>
Cc: Will Deacon <will@kernel.org>, "Aneesh Kumar K.V"
 <aneesh.kumar@kernel.org>, Andrew Morton <akpm@linux-foundation.org>,
 Nick Piggin <npiggin@gmail.com>, Peter Zijlstra <peterz@infradead.org>,
 linux-arch@vger.kernel.org, linux-mm@kvack.org,
 linux-arm-kernel@lists.infradead.org,
 allwinner-opensource-support <allwinner-opensource-support@allwinnertech.com>
References: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
In-Reply-To: <9ce3a23c-6481-2b4b-afca-8502607ef1ea@allwinnertech.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

With CONFIG_ARM_LPAE=n, arch/arm uses the classic 2-level page tables:
the PMD level is folded into the PGD (pgtable-2level.h defines
__PAGETABLE_PMD_FOLDED), so there is no PMD page to free.

free_pmd_range() still calls pmd_free_tlb() once for every fully
covered 2 MiB range.  ARM defines its own pmd accessors and so cannot
include asm-generic/pgtable-nopmd.h, whose pmd_free_tlb() is a no-op;
instead the call resolves to the generic macro.  That macro marks a
cleared PUD, sets tlb->freed_tables, and calls __pmd_free_tlb(), which
is an empty function without LPAE.  As a result,
tlb_flush_mmu_tlbonly() does not take its early return and tlb_flush()
calls flush_tlb_range() across a range extended by every covered block,
although no page table page was freed or cleared.  On ARMv7 this calls
v7wbi_flush_user_tlb_range(), which issues one TLBIMVA per 4 KiB page.

This was measured on an ARMv7 system (Cortex-A55 in 32-bit mode) running
Linux 5.15 with CONFIG_ARM_LPAE=n, using a populate=0 mmap()/munmap()
microbenchmark: a 16 MiB anonymous mapping takes 79.6 us before the fix
and 3.5-4.4 us after, while a 32 MiB mapping takes 162 us before and
5.6 us after.  A 1 MiB mapping, which covers no complete 2 MiB range,
measures 4.8 us and is not affected.

The affected code path is unchanged in v7.4-rc7, on which this patch is
based: free_pmd_range() still calls pmd_free_tlb(), the generic macro
still sets freed_tables and extends the invalidation range, and ARMv7
still issues one TLBIMVA per page.

Make pmd_free_tlb() a no-op when !CONFIG_ARM_LPAE, matching
asm-generic/pgtable-nopmd.h.  The real page table freeing path still
uses pte_free_tlb(), and the LPAE path is unchanged.

Fixes: b78180b97dcf ("arm/tlb: Convert to generic mmu_gather")
Signed-off-by: Victor Hassan <victor@allwinnertech.com>

---
Changes in v2:
 - Add Fixes tag.

diff --git a/arch/arm/include/asm/tlb.h b/arch/arm/include/asm/tlb.h
index ea4fbe7b17f6..543952c51e5c 100644
--- a/arch/arm/include/asm/tlb.h
+++ b/arch/arm/include/asm/tlb.h
@@ -27,6 +27,20 @@
 #else /* !CONFIG_MMU */
 
 #include <asm/tlbflush.h>
+
+#ifndef CONFIG_ARM_LPAE
+/*
+ * With the classic 2-level page tables the PMD level is folded into the
+ * PGD (pgtable-2level.h sets __PAGETABLE_PMD_FOLDED).  We cannot include
+ * asm-generic/pgtable-nopmd.h because ARM defines its own pmd accessors,
+ * so provide the folded-level no-op here: free_pmd_range() calls
+ * pmd_free_tlb() for every fully covered range, and the generic macro
+ * would otherwise record freed_tables and widen the TLB invalidation
+ * range for a PMD page that was never allocated.
+ */
+#define pmd_free_tlb(tlb, pmdp, addr)	do { } while (0)
+#endif
+
 #include <asm-generic/tlb.h>
 
 static inline void
-- 
2.50.1


