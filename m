Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144131;
	b=xcv2jqhuwchNNmcWo2bhcbFuPI9FOLgaUNHv8XXg5vSEhZzAXpSnlUtoEwfuHUb0SJvD
	 n1FQ7hnGxJmkMt9J7+GA9xLJx2i214VLq6ZXmmBTBjMrtSD5cLZclyg46HFK+UT4B/2YP
	 rOSd8pnQ15sRnnTBKtmG/8JB4SKk3cWNLeoXTlc30EQy8zb6cjSeIYNQajrXsuNfcCn95
	 2sQPcKmzvzqPC715YfpTMBJ7gbmBqdlNDa3WlEnN5jecGixJq0E+R6teQ3BJaLhZQ0MZb
	 oPQX1ADXjZwem7WH48yXa7p686CXpms8SyJyUhem+3HxOa+Hhnfi7ytCrS/i/f7f0Lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144131;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GGficX8wtVxq/jNGtxD36Zv2pIaaAQP9Mla2JcN0vd4=;
	b=D9nAevhDUMTO5lvYigf0uEMXS6ZM+4b7busoDW6bujTYqlUQ8Z9g/ffarOOY0VqYDndE
	 8lwABczIanBtZGqz2hEGhmbsL3YEQmj4mSKYQFb+pQ2Qx1E0BL6DR68mfspEiuAVCNhsb
	 qpUHm1M3vkA8ScubMxUKf6p3X7L0LfKpreIGTJIuth9j0B5/71Qg4GLPUZ70chaLpkuGa
	 1+hibNMACUyH7n40LfqjYqaP22qlFb2V+R4N0dMneiB5ewcHC22sjGw0H2vIMq2SWBb5F
	 ocItITquWSFgHnqnOzQpSgPKX2zIdwD/l/rwEWQU1IjYaMB96wgYaDJxE68L6SnUQoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5+bpmfh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB274606A689;
	Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H5+bpmfh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DE5DD1F008B5;
	Thu, 24 Dec 2026 20:28:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144131;
	bh=GGficX8wtVxq/jNGtxD36Zv2pIaaAQP9Mla2JcN0vd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=H5+bpmfhXeFZG8ufhJ5KCekoJiEfhcRUBqB/RQ29dXCskp2yhAJQK/lArF5O2BrG8
	 ndqV5QHk88F1/il5XjdMgt+2OZsXwhuMBusUfeselGsxpTufL83Vo1dwYHpjIVisXX
	 a/fKaAjuxiwcMA+cQg/bvHFEsjxzcc6zK/Bhc87B0cl8+2nb5NbKyaGe11IbEjD5t0
	 YA65fFOrlLa33kLN2YWu5CJpjYY+9hEZEjYHItjm4Hzx9DnwcUdmviAaPnPznh/oSy
	 dZNQOr5D0CuzuCo2ANYlTb8kr8SF+ZrYBf5p861FiU06Kgz87w4gnnRhaZzO7nsjIV
	 L+QHkKAudAdyw==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 5/7] kho: validate the bootmem array address and length
Date: Thu, 24 Dec 2026 15:28:37 -0500
Message-ID: <20261224202839.438231-6-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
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

early_memremap() checks whether a range fits in a mapping slot, but it
cannot tell whether the address is aligned for struct kho_bootmem or
whether the length describes a whole number of entries. A partial last
entry would be silently ignored when computing the entry count.

Reject a zero or misaligned address, an empty or partial array, and a
range that wraps or exceeds one early mapping slot. Account for the
offset into the first page when applying the 256 KiB limit. This lets
kho report invalid handover data and skip revival without triggering a
WARN_ON() in __early_ioremap().

Put the checks in a shared helper so the x86 decompressor can use them
before choosing a physical KASLR slot. It reads the array directly,
before the receiving kernel calls early_memremap().

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 12 +++++++++++-
 2 files changed, 25 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/kexec_handover.h b/include/asm-generic/kexec_handover.h
index cf73d9b34c3c..06b0052452e8 100644
--- a/include/asm-generic/kexec_handover.h
+++ b/include/asm-generic/kexec_handover.h
@@ -2,11 +2,25 @@
 #ifndef __ASM_GENERIC_KEXEC_HANDOVER_H
 #define __ASM_GENERIC_KEXEC_HANDOVER_H
 
+#include <linux/sizes.h>
 #include <linux/types.h>
 
+#include <asm/page.h>
+
 struct kho_bootmem {
 	phys_addr_t addr;
 	phys_addr_t size;
 };
 
+/* The bootmem array must fit in one early_memremap() slot. */
+#define KHO_BOOTMEM_MAX_BYTES SZ_256K
+
+static inline bool kho_bootmem_valid(u64 addr, u64 len)
+{
+	return addr && len && addr + len - 1 >= addr &&
+	       !(addr % __alignof__(struct kho_bootmem)) &&
+	       !(len % sizeof(struct kho_bootmem)) &&
+	       len <= KHO_BOOTMEM_MAX_BYTES - (addr & (PAGE_SIZE - 1));
+}
+
 #endif /* __ASM_GENERIC_KEXEC_HANDOVER_H */
diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 282821eab729..d2202dd4c9f4 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -34,6 +35,7 @@
 #include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
+#include <asm/fixmap.h>
 
 /*
  * KHO is tightly coupled with mm init and needs access to some of mm
@@ -53,6 +55,7 @@
  */
 #define BOOTMEM_ALIGNMENT_BYTES (PAGE_SIZE * MAX_ORDER_NR_PAGES)
 static_assert(BOOTMEM_ALIGNMENT_BYTES >= CMA_MIN_ALIGNMENT_BYTES);
+static_assert(NR_FIX_BTMAPS * PAGE_SIZE >= KHO_BOOTMEM_MAX_BYTES);
 
 /* The magic token for preserved pages */
 #define KHO_PAGE_MAGIC 0x4b484f50U /* ASCII for 'KHOP' */
@@ -2059,13 +2062,20 @@ void __init kho_memory_init(void)
 void __init kho_populate(phys_addr_t fdt_phys, u64 fdt_len,
 			 phys_addr_t bootmem_phys, u64 bootmem_len)
 {
-	unsigned int bootmem_cnt = bootmem_len / sizeof(*kho_bootmem);
+	unsigned int bootmem_cnt;
 	struct kho_bootmem *bootmem = NULL;
 	phys_addr_t mem_map_phys;
 	void *fdt = NULL;
 	bool populated = false;
 	int err;
 
+	if (!kho_bootmem_valid(bootmem_phys, bootmem_len)) {
+		pr_warn("invalid bootmem array at %pa (size %llu)\n",
+			&bootmem_phys, bootmem_len);
+		goto report;
+	}
+	bootmem_cnt = bootmem_len / sizeof(*kho_bootmem);
+
 	/* Validate the input FDT */
 	fdt = early_memremap(fdt_phys, fdt_len);
 	if (!fdt) {
