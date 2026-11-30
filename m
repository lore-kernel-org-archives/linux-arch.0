Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059246;
	b=qSkhSiKTBWqhG64MoJGoD56K8eMpSCeqACdBKJloAf9zalHo3KhW96w+a9zRUU56kBwc
	 zB12k5q9C1ZPagy1CA5KfqrGkVI2Tp2BHVclC5KzuJX70IKRs0DrjpRJSoBHX3iAsjIQU
	 WELXfT3d0OkrplQfGPrIw3PgHaFuBGEQT6o3q96b2bbFxHZ7otpMs0Ckb+1hNE5O6Zj4d
	 mCOa3AnJWmb27dKJ8jth8BJ5PkJiMBuLA201tGL+hnznE5vcxxTt0xFXV3H2D4aTx8qaG
	 aYIsfa1R1e/bDPCDbN2NxJw3FInSEOzx6rQ/PG7DNovRkM7sFE/RxVKO8cpyXvwo/rg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059246;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=jLsMKeXy5f8m29maBRTPf/rXymBgI6fozfGJSdFHqI4=;
	b=CTiZqZbOwosmzb1qcCI+3eiSW24ALAzQFKCNXM+assLB/ig+/iffhVl5tlV7uqN8ITRV
	 3o31xZiTgbX9udPtuA6viPMEOI+VPuTb3cgc4pkQCeNANHlToXuPH7+yeMDDsKCAUyIYB
	 a+Z6ICsfI18ELPs1WYT3SaHYOC38D6MX9Pw1wQpijj3LI/hoaKKXde02kT9Hf+R0+1j9a
	 yEJV/HdNOIjs71kIcfPIUFzVTDpjGNNEX0i6oOlHWaXNj4vT9tVNZApbvniMIcTHVz0RX
	 GdupRZ7n73oOHtzt/26J9a3Xm07NVcdFZRzNFvWeFr3VRi8SNt+3UUA170gPXQ8AZeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G6d8HFDB;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id E124A606A327;
	Mon, 30 Nov 2026 17:20:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E124A606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=G6d8HFDB
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 89554169C;
	Mon, 30 Nov 2026 09:20:42 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id CFDFE3F86F;
	Mon, 30 Nov 2026 09:20:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059245; bh=h8uFJoFN4sPze3ooOsYh9QfWjCYGi3MCja1R4RKgRz8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=G6d8HFDB3miA5Rk+eXu7QtPtvGgRQeiah9sRUlsmsk4p7NpcXvLtUcVaf4D6ozOon
	 s2R88Skwu8G0Im4IOqLNZxj5DtCIujCl2K3RFTDOdLImxyqDBppmWCmr3fF/Dpgjm/
	 3VTfeUVp0ToWAG+isAm5VVxNTotOJt9p98rBQAkI=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:42 +0000
Subject: [PATCH v3 09/20] riscv: kvm: remove stack copy address of pXd in
 pXd_offset()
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
Message-Id: <20261130-dummy_ptxp3-v3-9-456081a8ed0e@arm.com>
References: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
In-Reply-To: <20261130-dummy_ptxp3-v3-0-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org, Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2080; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=h8uFJoFN4sPze3ooOsYh9QfWjCYGi3MCja1R4RKgRz8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/5/gszXNCoM9KU5123VLymKvCw4Ybm5mLew
 5jdDoUzLy+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+QAKCRBt1cPRWsUx
 My4QC/442RwZnIj2CcIoucJeNd6WW1YYDxgHBCvCg0Id2q9zSSyqNcXxYLRe4RKIQxJz9p6loDy
 Y1luLlFAODFOe/KdqDoUflO5/q+AurFvCOsXiTt3pWFkrApDzJ/2wKJTEXqSRWwepy3slOCTkWF
 UMzezwkJ5fzJNzsVsLcn1pqLk5ALpcp5oohw5oX6KUeYQIJVMv1uiHiWQs+NPFYSLT8CckZux9p
 hhxJlbEMvxQ/YXLgwIOWj0T3hTZxmsYZ+yVKvnKSGik3QCaISDw5lidbSmfhRPRWNF91NU+wMok
 KXb+bQ1CmknHvNd6hAwi5Kj9tPVVSI5o6TOzthCk8bttToxtJMxu6AMJxsZDpICNOm4T/2zRel9
 Qa/Ji35usD+kskzncKeumNbg7Zs7zkEgPhFZ8nQkDPz3F9k3S4Vzpl3EPqSW5WNgUk8zjTFpXYO
 Xtj48FQ44b4SFYl2QcohmDaIjfoMs/HApgXsZ0tbE2f0VT3WVrkVuqbY3RALXXTexD+is=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework get_hva_mapping_size() to avoid
use of a stack copy of a pXd and pass it as argument to pXd_offset() so that
the folded entries value is ignored.

Replace direct uses of stack-based pXd values with pXd_offset_lockless()
and there should be no functional change.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/riscv/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/riscv/kvm/mmu.c b/arch/riscv/kvm/mmu.c
index 738d9ee1eac9d..5d5225f006ee5 100644
--- a/arch/riscv/kvm/mmu.c
+++ b/arch/riscv/kvm/mmu.c
@@ -450,10 +450,10 @@ static int get_hva_mapping_size(struct kvm *kvm,
 {
 	int size = PAGE_SIZE;
 	unsigned long flags;
-	pgd_t pgd;
-	p4d_t p4d;
-	pud_t pud;
-	pmd_t pmd;
+	pgd_t *pgdp, pgd;
+	p4d_t *p4dp, p4d;
+	pud_t *pudp, pud;
+	pmd_t *pmdp, pmd;
 
 	/*
 	 * Disable IRQs to prevent concurrent tear down of host page tables,
@@ -469,15 +469,18 @@ static int get_hva_mapping_size(struct kvm *kvm,
 	 * value) and then p*d_offset() walks into the target huge page instead
 	 * of the old page table (sees the new value).
 	 */
-	pgd = pgdp_get(pgd_offset(kvm->mm, hva));
+	pgdp = pgd_offset(kvm->mm, hva);
+	pgd = pgdp_get(pgdp);
 	if (pgd_none(pgd))
 		goto out;
 
-	p4d = p4dp_get(p4d_offset(&pgd, hva));
+	p4dp = p4d_offset_lockless(pgdp, pgd, hva);
+	p4d = p4dp_get(p4dp);
 	if (p4d_none(p4d) || !p4d_present(p4d))
 		goto out;
 
-	pud = pudp_get(pud_offset(&p4d, hva));
+	pudp = pud_offset_lockless(p4dp, p4d, hva);
+	pud = pudp_get(pudp);
 	if (pud_none(pud) || !pud_present(pud))
 		goto out;
 
@@ -486,7 +489,8 @@ static int get_hva_mapping_size(struct kvm *kvm,
 		goto out;
 	}
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0

