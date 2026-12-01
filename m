Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144898;
	b=RfD5f9BD0kaC2nZzKzZ5TLOWEJ4eJY3kDsPhNfa1ndbke6V66GAUVS9PRiOYhLfUvVMy
	 A2AOECvZKwYqpCTdevf3/q6cfkFJrdlKbECU0B3hyoe1s79+r1NHf58i1oNou8m1fy/Xn
	 KlCPjcVFukPDRWUOHQh7pUxCccjerUF1UCpgjgXpEBhMZhyEPdZ9KvTrk+FMvXBRjvR9e
	 xMy5EhsMSTyQnI0VisfkQ9jWXGD/+7ebbEQGcIdhULy+tV3rI1yWXE8mBPXfZ4As+Fb8V
	 R3V2EgMNx49uBXOAapSpv3nX7CupnoH70McWpj7jsEdU2xAQEZDwR9brRLIlHPubebg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144898;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=tOfjUKwpu/cO7FMg46mBhCeN32XUYuxhNKvMbO3+RYA=;
	b=Gt76gBQOwfGeoy+vcd2NtooG3Fam75uFHjPVxWlKS1guKXlgJsxUIW1qyYcLJr25eMLj
	 9A2TCgE1sfjHDtVaB+reClZXcNBAbNMNJQZ7jruHfDbCxl1TVSJcR8eO1SuSD1sfdnTmx
	 ITSio3SjKrQx8L3TFftj59D4zY8EBSN5ChxuJW0M862OFIsGZbteK7KdUJwaPfy7kcFEO
	 KWxk1a8r/YBcSQIr0lKfy1L1ZHZohuhPVf7F7JWDoMXJUbTjcmC76kPMlzm88RVkYNMbH
	 nniPjIeUDNJCfY4P31ubxLiGwaaVMkbP+pVHDCyXzuo3d+OpZFUoiRSRkrhYyX2a40Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W4wHvB26;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id D9BFA606A33A;
	Tue,  1 Dec 2026 17:08:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9BFA606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=W4wHvB26
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 828731BB0;
	Tue,  1 Dec 2026 09:08:13 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DD95F3F7D8;
	Tue,  1 Dec 2026 09:08:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144896; bh=s0qw3clmLdX0dGI78PHq/VQQT45qT+sDy3tU9Ss6yx0=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=W4wHvB26tmFBWN5vx6m/KDJbk7HLLJcgt85HEFEHDnOJXGbg2RR1h1LHl7SPXfZeO
	 j/B6tYLsF1rEnBsacDbrxJHBAggtcwtwtesDmY3Ghy7jMQvuyoGENGZ9iJA+hGAeZy
	 TY4VkmKXUI8gil2sf4mP3Gax7YTXLbPgbcUO8VB8=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:10 +0000
Subject: [PATCH v4 08/20] LoongArch: KVM: Don't pass stack copies of pXd to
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
Message-Id: <20261201-dummy_ptxp3-v4-8-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2183; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=s0qw3clmLdX0dGI78PHq/VQQT45qT+sDy3tU9Ss6yx0=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv69vxjzGMXrdGrc47K3JRHLTSESs3YdIuShd
 likG0ossI6JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vQAKCRBt1cPRWsUx
 M8t1C/49kvbYoYjN5xZo3nSDzzWldSjSYrDpMkJvKJcGy2Wn6Wvj9FeGkGSUcQAaJQpMQIicJKW
 9SdVws18F0H+J4pmjsUXfn0xECQKyq8GuUpVNi+r4rDZLhNAt7CnHJV5IRZsSY1gvOgdV3U8qEf
 6L06FlM3Ve0lXp33FtgeUHdb14i3ebslTQ92uOQPzx5HrOJ+mchdaaA0MzKDaFM5lUbtAwC/MEo
 2P2DWpnXOimvOioD6e4pls6Wa+EkiZ9twNhTvMBHSZAHkAhHs0OMcUSeUSEz5LGtZu0ZVjZfpzS
 w7K1GIcHjHk2mvNQiHkNXr/YaRDnrFWb4AHjCRgiKcY3iaEGg/d5JUgPYkigqxosrfYCCPYYa8r
 Z/1cw2zL/unxriy8J1Y7k6qtXG60skplksf0L/Xjpy8Dlr3o5ztWq/4tvh03bfrgg5YwSJKJMW1
 7/mmF0GgCnxFrJjXLfIai7zBoSmT8tQCw4imHPHraceB0+qUqbb/jNP+4hKK/ylcYSYmk=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

The behaviour of pXdp_get() will change with generic compile-time folded
page tables. To prepare for that, rework host_pfn_mapping_level() to avoid
passing the address of a stack copy of a pXd to pXd_offset(), so that
the folded entries' value is ignored.

Replace these uses of stack-based pXd values with pXd_offset_lockless().
There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/loongarch/kvm/mmu.c | 20 ++++++++++++--------
 1 file changed, 12 insertions(+), 8 deletions(-)

diff --git a/arch/loongarch/kvm/mmu.c b/arch/loongarch/kvm/mmu.c
index 64fddd9f0ada1..ab0a06b73e8d3 100644
--- a/arch/loongarch/kvm/mmu.c
+++ b/arch/loongarch/kvm/mmu.c
@@ -679,10 +679,10 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
 	int level = 0;
 	unsigned long hva;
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
 	 * Note, using the already-retrieved memslot and __gfn_to_hva_memslot()
@@ -708,19 +708,23 @@ static int host_pfn_mapping_level(struct kvm *kvm, gfn_t gfn,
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
 
-	pmd = pmdp_get(pmd_offset(&pud, hva));
+	pmdp = pmd_offset_lockless(pudp, pud, hva);
+	pmd = pmdp_get(pmdp);
 	if (pmd_none(pmd) || !pmd_present(pmd))
 		goto out;
 

-- 
2.43.0

