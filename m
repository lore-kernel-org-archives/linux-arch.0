Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797914686;
	b=GQaerkxPOjfwf4oP/JSGGMgSTzRisrCMn1WHhm0AKy//y/nw9OmC++NszF7XkR9lyfhE
	 jhSUWomHK/XcD0tlvoQ2ztQmCaJDdhv0LnxALrAxpN/k7w3HQaFICPaX2LYb4a5s7XMU4
	 +za16QmmGNIRiLhRHoFR35SDlFmSQ2Ej+B15s+W/tV5X3W24+J2hUzshaiRtyGQ7HaT6L
	 Crz4d2G0SkZPkU3oBSb4Xp01TG1MItAaKAfXMvo+VjQur8n0HhTgw2OQrYC7vQ85B9HO7
	 7Ljwg3GBukSMXrS1wfn7Atq2P1veVIpk0Z/W5by7YN2k3Bopk6qbje1p8PHySTYi8kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797914686;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DI5TwSgoSB4nBGGUuFfUpD4lQgXEOlpRFSkuaLgWA3A=;
	b=EkkdW5tFvK+CNb16HqNPwhLQgaAzoaN/Gda5p9QdaiQzyWZA44ndHwbf++VsWPRQCMzx
	 sUL6l5eHWWCMCZZilLO3v+5LTfBKuZRYm6nkAzppAIkl5hkeDa1Qpk1kU6LG/FIDHCtfo
	 5wQ2lPV5gsAKw3emzs7QDgDh94T5EFiTbTmTiT8F4ycNLIHKlL7eVZVfjp9mW4aqEWUWM
	 Gv2lO/8mgz2gqTFNoqwCrP2A1w3GgseFQrjulR4fmRX0k2Q0KALtFHof8qY6vq4ZwT3Vu
	 lEscDyWXh4fnaLpjnl8Hh7+1x5polHoWInaIlc2MCdm08bq61UcNKOWneraqsYAzQ2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l89rKIrY;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 76E53606A336;
	Tue, 22 Dec 2026 04:44:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76E53606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=l89rKIrY
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id BB6251576;
	Mon, 21 Dec 2026 20:44:42 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id 12A873F628;
	Mon, 21 Dec 2026 20:44:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797914685; bh=ptoBBSPHiss4Y8xYrNI/EOLTM5ofNHIGMTUokMGGAmI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=l89rKIrY09oAZVXAWXPtEk8tdj00r01NCF/Tia1m1zZ2LDJCLCzGblPjYlUEw79yj
	 G0LEFYD1Pf95+V0kb90W0RQadz4JmhoOFzYN4p/jmVNgQhKHg8ssHRak9+67BPilZy
	 hK4Ngw//36TXfn5cudMw0wkrPlLbfZOk2UXBkTXI=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	David Hildenbrand <david@kernel.org>,
	Dev Jain <dev.jain@arm.com>,
	"Aneesh Kumar K . V" <aneesh.kumar@kernel.org>,
	Nick Piggin <npiggin@gmail.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Jonathan Corbet <corbet@lwn.net>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	linux-arm-kernel@lists.infradead.org,
	linux-mm@kvack.org,
	linux-arch@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] arm64: Remove level 3 TTL hint from flush_tlb_page
Date: Tue, 22 Dec 2026 10:14:04 +0530
Message-ID: <20261222044404.275475-3-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222044404.275475-1-linu.cherian@arm.com>
References: <20261222044404.275475-1-linu.cherian@arm.com>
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

flush_tlb_page API callers do not guarantee the cached translation
to be always present in level 3 of the page table.

Fix this by partially reverting commit 752a0d1d483e
("arm64: mm: Provide level hint for flush_tlb_page()")
to remove the level 3 TTL hint from __flush_tlb_page().

Fixes: 752a0d1d483e ("arm64: mm: Provide level hint for flush_tlb_page()")
Cc: stable@vger.kernel.org
Signed-off-by: Linu Cherian <linu.cherian@arm.com>
---
 arch/arm64/include/asm/tlbflush.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm64/include/asm/tlbflush.h b/arch/arm64/include/asm/tlbflush.h
index a05520d3a013..618ec7480242 100644
--- a/arch/arm64/include/asm/tlbflush.h
+++ b/arch/arm64/include/asm/tlbflush.h
@@ -347,7 +347,7 @@ static inline void __tlbi_sync_s1ish_hyp(void)
  *	__flush_tlb_page(vma, addr, flags)
  *		Invalidate a single user mapping for address 'addr' in the
  *		address space corresponding to 'vma->mm'.  Note that this
- *		operation only invalidates a single level 3 page-table entry
+ *		operation only invalidates a single last level page-table entry
  *		and therefore does not affect any walk-caches. flags may contain
  *		any combination of TLBF_NONOTIFY (don't call mmu notifiers),
  *		TLBF_NOSYNC (don't issue trailing dsb) and TLBF_NOBROADCAST
@@ -647,7 +647,7 @@ static inline void __flush_tlb_page(struct vm_area_struct *vma,
 	unsigned long start = round_down(uaddr, PAGE_SIZE);
 	unsigned long end = start + PAGE_SIZE;
 
-	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, 3,
+	__do_flush_tlb_range(vma, start, end, PAGE_SIZE, TLBI_TTL_UNKNOWN,
 			     TLBF_NOWALKCACHE | flags);
 }
 
-- 
2.43.0

