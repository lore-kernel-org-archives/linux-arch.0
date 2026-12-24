Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144130;
	b=Ea0VggkEp7S1wWzfNFAavIJ/lmWE0OXdGMEOAa04reCIfgNJY48V+Ggl9lei01tyPTaS
	 fq9/WLk8/Lh1CXY6/K3TxsVBa9H7eB+bXHrRpLMc+3nXUVf0/LcEjCopRGb1EAzB2diqZ
	 vrVKZqLIzeiQtcBk5DOaLzWXkjAsxHSVY7LObVv7j0a84nAH2OYrlklQekRxoEmePZbJG
	 3/7+lwfQxpVavK+9bXziOGuoKziYV/wo3cwMTflIL5iLxAujF31HuCurkvpqcv51uiGpA
	 qe6y/aRnMpd1kdrRIP7tu/hVhtDdaEajE5WeGd+iHcjBVaLyhqzJWDBrDZDPXmL5D0g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144130;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3PYz0yNNmhhAh5Mg75LXm9O9fwl87w4DwHuoeV7DEqo=;
	b=akNeBh/mEffnzB3p2TrzY8PTdTVEH/MbpS9fGixZGtUxs0SuHwGz2bMGvDJXp/Lpj5VM
	 HJVxybYYGLG6Mqsh8x/Ej0PpO/p547CBGpi5E4RWjwwIFC3OHdoP44FRjJ0SrNdmo1vWr
	 2nAwAJQX4ZqIK7no1yYt6ZmMQ0DdqrYs3TTmcFio9ZCgvxesazir/z+nLBuWmRpYRjkAn
	 rvS7DpVWwFqNdqdTzXgVZAyLaHWKDfUXfTm+0c+LgDtiu5ThHsrm4VOf142q2rVI8IqgJ
	 1YjyCxhar6cxASgQNkvj5wvNPUdHjAan9W5S6wyaerfCcSG6BmFYc0iK/qo7IhPRc7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmFDwyUr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAEA9606A33A;
	Thu, 24 Dec 2026 20:28:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PmFDwyUr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44CA91F000DC;
	Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144129;
	bh=3PYz0yNNmhhAh5Mg75LXm9O9fwl87w4DwHuoeV7DEqo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PmFDwyUrsvf8RnvH2fYef8kxm39pGueywQgralLviUCQ5FfCBc8tdDwEaS4dUnPzw
	 Za5vcP9kMzlTux0VcqtOggZbt1O61Q8+MQzrZxg5wrCOxiJpNzFaQ1Vfmi9i5kp4n3
	 j+MDHyN68ADF5ZWW7OiNQ0EtiqlE+ZZwqOeQexebxX+7jJLslP+9UeM96O4KYQdyCn
	 PjdT26ERyHZdnPduNS3jIh9BL84TIVY0+6GhnQC3ZKCBjSe2m4DWQMpkP50bXX7UzG
	 N6aNKt3U4pvjveqwAgghLL7rYxJkaI23anvf4TcuSHhrC6rudaafGA8arhnlJMw8Ah
	 C1P2Dag5hSPMA==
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
Subject: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before counting pages
Date: Thu, 24 Dec 2026 15:28:36 -0500
Message-ID: <20261224202839.438231-5-tatashin@kernel.org>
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

__early_ioremap() converts the rounded mapping size to an unsigned int
page count before checking whether it fits in a fixmap slot. On a
64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
one page truncates to one page. The caller receives a non-NULL pointer
but only the first page is mapped.

Check the original byte count against the space left in the slot after
accounting for the offset into the first page. This bounds both the
addition used to round up the mapping size and the resulting page count.
Reuse the same slot limit as copy_from_early_mem().

Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 mm/early_ioremap.c | 21 ++++++++-------------
 1 file changed, 8 insertions(+), 13 deletions(-)

diff --git a/mm/early_ioremap.c b/mm/early_ioremap.c
index 6215b90dfef3..5c257aa1a1f7 100644
--- a/mm/early_ioremap.c
+++ b/mm/early_ioremap.c
@@ -76,6 +76,8 @@ static inline void __init __late_clear_fixmap(enum fixed_addresses idx)
 }
 #endif
 
+#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
+
 static void __iomem *prev_map[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long prev_size[FIX_BTMAPS_SLOTS] __initdata;
 static unsigned long slot_virt[FIX_BTMAPS_SLOTS] __initdata;
@@ -136,20 +138,15 @@ __early_ioremap(resource_size_t phys_addr, unsigned long size, pgprot_t prot)
 	if (WARN_ON(!size || last_addr < phys_addr))
 		return NULL;
 
-	prev_size[slot] = size;
-	/*
-	 * Mappings have to be page-aligned
-	 */
+	/* Check the slot limit before rounding up or narrowing the page count. */
 	offset = offset_in_page(phys_addr);
-	phys_addr &= PAGE_MASK;
-	size = PAGE_ALIGN(last_addr + 1) - phys_addr;
+	if (WARN_ON(size > MAX_MAP_CHUNK - offset))
+		return NULL;
 
-	/*
-	 * Mappings have to fit in the FIX_BTMAP area.
-	 */
+	prev_size[slot] = size;
+	phys_addr &= PAGE_MASK;
+	size = PAGE_ALIGN(offset + size);
 	nrpages = size >> PAGE_SHIFT;
-	if (WARN_ON(nrpages > NR_FIX_BTMAPS))
-		return NULL;
 
 	early_ioremap_dbg("%s(%pa, %08lx) [%d] => %08lx + %08lx\n",
 			  __func__, &phys_addr, size, slot, slot_virt[slot], offset);
@@ -255,8 +252,6 @@ early_memremap_prot(resource_size_t phys_addr, unsigned long size,
 }
 #endif
 
-#define MAX_MAP_CHUNK	(NR_FIX_BTMAPS << PAGE_SHIFT)
-
 /*
  * If no empty slot, handle that and return -ENOMEM.
  */
