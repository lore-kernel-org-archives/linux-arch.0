Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652283;
	b=oFZP1D4Zud7O6VFzGYUK/VvyEZTqptkLL/YqwLanTKeqWbgyz1r5+c+zAUeZ796oGsvL
	 Odq4BMzrlBiK7Q3IvX8VwIxjUNea7IFiAw4x63JLNJgUmfm27Mn7L1X8ivnzJ1nFZOXn2
	 gO++CBEkHyX5trySBl6J/shUrkC/LoHgosfFQr84FIker8SBqAHAYMUdYhE6Coh62iCzt
	 nuvSev8OIK8wIR5uYFP4gf/GafLHB5Jp6GTNuT/DFJwElNrWkmYaBsf9Sc0B/zCouZANK
	 3INqjPX2CP/hmTwhkgN1KUUJJ+NjzOkqCBfqunzY/hEwcxoE2mcfK8KNwqNlx72OpDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652283;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=sPvf+WMEEsDp93Z4qYTLW7vfnbZbdXSCYwFoXZvf0xw=;
	b=kUSYIgEUrLmnXjLe1UPHpcVBnezZI3ysOYUERPFKJNYIVKnY6Dc5lPcOBP+S6FwUXG9w
	 wQWZXHIVPU1Y+O4QJNRbps8j/JjFSnJU232r6JBJfWH6T6MIP8w62vapzhCAjGHNoWbmH
	 qwss+5iGyW2SaXoZURpXWVF+oOAwe8hB0oCOg2RoT5fdia7eJplDwpHxBUo1NAZabb7zj
	 60M4/Ibq9Alby1q1knxHiYqeEtgY3HTWWsBTaUBH+8HgZRUFgZ9oi2DY5NayiwgTIe3pV
	 tg2uZFSLmJ0V2FFjahfyqJIEzQh6sr/Oq4lx2lnjvq289FHaM49Q5Vrx6K4iMfgq7Jw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC1UYSeo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3226E606A697;
	Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FC1UYSeo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9C7B31F00934;
	Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652282;
	bh=sPvf+WMEEsDp93Z4qYTLW7vfnbZbdXSCYwFoXZvf0xw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=FC1UYSeoWNLaktfaZziTXxxyB68m0jAonY6E0L4AnkYfD89ZksHlgH2abowJcG8K+
	 eB1eUIxSe5HO7rI2Anh6z5t5fIB61KkbsEmMjgCC/aqKFq0kPIx+tA/g4ejNa3kYVF
	 9n4BMDc7iVVqemnLlxxUUsdxNfQAkS5KVwkMvwynKWPfG7Ug4mdstTZqDcghBpgPwO
	 +itESVrSMEbfYDoRlEdT+hqUPS9fKoN/Y2paalvjeqNSxPZQvJN6YCgmvuoW8Bmv8c
	 nS6hYnz90tYYvcYCEJevi3+xYd80zHPIoufjzAxNJ7IsyE5c2wDB7nhcutUc3zTdF6
	 ZePTzdLMj1KTg==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 3/4] kho: validate the bootmem array address and length
Date: Wed, 30 Dec 2026 12:37:55 -0500
Message-ID: <20261230173756.3150552-4-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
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
index c19700b0b485..d18273a202a9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -10,6 +10,7 @@
 
 #define pr_fmt(fmt) "KHO: " fmt
 
+#include <linux/build_bug.h>
 #include <linux/cleanup.h>
 #include <linux/cma.h>
 #include <linux/crash_dump.h>
@@ -33,6 +34,7 @@
 #include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
+#include <asm/fixmap.h>
 
 /*
  * KHO is tightly coupled with mm init and needs access to some of mm
@@ -52,6 +54,7 @@
  */
 #define BOOTMEM_ALIGNMENT_BYTES (PAGE_SIZE * MAX_ORDER_NR_PAGES)
 static_assert(BOOTMEM_ALIGNMENT_BYTES >= CMA_MIN_ALIGNMENT_BYTES);
+static_assert(NR_FIX_BTMAPS * PAGE_SIZE >= KHO_BOOTMEM_MAX_BYTES);
 
 /* The magic token for preserved pages */
 #define KHO_PAGE_MAGIC 0x4b484f50U /* ASCII for 'KHOP' */
@@ -2056,13 +2059,20 @@ void __init kho_memory_init(void)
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
