Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144904;
	b=xjW4dbVVzvcZ8FjhQKxKJdAeplJN8TNIka39iuxiA8XpoZ7W77VYXCeZ4JX9MEIwySGA
	 J1hlVoq4sis8sX5MlOA2Zacd5DZGXfDcYQbXtG89EFZ1YXm4ggPWKVmUIps79eZiZbfzy
	 H6CPtO7c+PZAEesesPzsVWYgGmGfMDu1KLpzFVelqx/zA6/Z66U4q2f/emv54YOuwOAbh
	 PQGXDbJ9MpQL6qODn0vzQYcQoQqXX2XrizAR8Pghc8w7dE8sQl3mMKSfF8pQcj80/axdx
	 j1jwygDpq+V8sIyMCAxaXJortQKbGmIwwtR7H6Ni4rhVesBknIGBiFeobFuK4fsUnOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144904;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=WJKXydm3RcZqe2swptu8gjbuaO5y1v2wEvf20UDfTsg=;
	b=oyZMrC8a1XWXgs0jqEDlzJgFSrSbUUc2bNTdHXdRF0hdLHX+DRzoHETcTI5x4ZTGNNxS
	 07YNEPrPNzK+ES+smSqViLdDHiZ7AEN0MCiEbHAnFVSQS5X7EcWdzf4iYDxcjUArtwI0v
	 qzsAiMa47fthk4dfXE+6WI4ycDHgoOBaizRjTwAVtzJ03Tnjm1MJTDcSaI+tdzbLQI0Ni
	 ZysJRJdk9+JZdQeP+LSPk/EIsGN69W/sh9uCnqaK9evmy4FPJXwpRnvrOkwRYPot+zUQH
	 RyiRcctmys6t8UErBVADF5F7rYuW4xFfrdti5CMPtf7RMFWHSxcVAocdxxKjmwuuLFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=enNFmfva;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id AD772606A320;
	Tue,  1 Dec 2026 17:08:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD772606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=enNFmfva
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 422D71BC0;
	Tue,  1 Dec 2026 09:08:20 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 9E1F43F7D8;
	Tue,  1 Dec 2026 09:08:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144903; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=enNFmfvamhTUgzyEzVjW95bpGZb0WRX1PXP7JirWoYBCgoXLvzReXCakOZR3NT1mF
	 QmcStUyS4oJ6Ad9isJGw7glL0MmhPiXGePOqa9Lz9+/079Re9UPS9JOvyV4e2lIgkG
	 AMONtEwF0GCmCNHiiifBrh/xVcT1Ube0a1cQ1/Gw=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:11 +0000
Subject: [PATCH v4 09/20] RISC-V: KVM: Don't pass stack copies of pXd to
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
Message-Id: <20261201-dummy_ptxp3-v4-9-9dec1da6a49a@arm.com>
References: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
In-Reply-To: <20261201-dummy_ptxp3-v4-0-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>, 
 Yeoreum Yun <yeoreum.yun@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2213; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=lhgzLbwcXpI+isaWkTv9eT0oLI8tcMV5RkIve7EUEww=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6+JytxXXV4wI3Q677tsXIQ+4QaG9+F7uLNj
 agc+CaiMHeJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vgAKCRBt1cPRWsUx
 M20LC/9oVNKlpANgy64GgKBjyZ5H/PXRiZYq88AS9xUbbcZkPSmxaR+Iz0bW8hT7iZHTHq4U+zQ
 baZ0Xuif22gcw9XA+RVQwtcSjW9s8CBe/qkRN7iNi1QEB9vpZWtNdez8kFQbCTDHYvcLzsmpk0a
 XuuDlyFO53cwoxeVyFPRQcoSusjcz6jCrNwFg/59y8gPSd8AA1jz1SgAD2f0dNBT5NDOxws+Abo
 bbpxDX4deYm1oHgJd4CtLOe4/iCS+UGVUZJ0dF2Osvg3KOqBhEXPQjL3Y27ohrwFxsiDUKC/o1w
 lWZhj1WZ5y4qECAUv++x7VGijXWPZHPKKoajEkki+7DO8zbUC6CgARNMWPyCX9/Shfv1gcA4BPH
 ttROsQyjjwUhPoSs6rWNMlhzlQsKyv84sPlw3VI1fP7M8jKbaHPRBRTw6/iazpoTTJ96SS6pOtB
 sXBqGt83Fvw2TrKqfrbGLmYeWCJuCkpN19P55mPySMKcxctD2M5f4tzQpkwQxOj65E4p8=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework get_hva_mapping_size() to avoid
passing the address of a stack copy of a pXd to pXd_offset(), so that
the folded entries' value is ignored.

Replace these uses of stack-based pXd values with pXd_offset_lockless().
There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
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

