Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144931;
	b=c99/bpnnspygMyA2pJ1BGt5kWvoez7XuMJk4FTEaAJSr/0ov7cCOk9hBAeoq9sOosF7y
	 jkS8x0yPB1zLsHWN7AjTFp6LWkESQMzeu+58Ypw86YexMn8A9w6nLHEo2F+y8Fja5COo2
	 0cEAqMCjW5af2dOKSCdEHOuPEY8eFdeHieB3+bjj0RM4DlvKgz4Tbmh03TZvLwSnD3frO
	 3U1meq56sbkA62+junuMJyNJfP7zDSCFMPHtJSKUGwV9eWKuW0WTIiXZ0S9PU4OjWmAv+
	 i5YX5RVFfOB0AzsSOtAVeS8nq3uxnHaUfiQ49TQI1PVIoWTdGdfJkPEOM2VGtlfoIUg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144931;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=/agqu0GgUlytCY8Ns/j1PFhbPtJTUXxDKgeihgGRYVc=;
	b=SbZ24Pp2mOvy9UDmHnniXkvHYZd236Pl3sBHKbtdM2uBHscokA01HDb166atos4kAQMn
	 n7eQF25bbPXFO1p7hbkgl5bblaF5LFnGjr1KgDNpHXSNFDuFvLQN3vUzZsJoPDlloIF0S
	 AzcZyMooYvnTMnAjtbXzUpD7gr1hBvr5XFDxxSs54oWpxG+dWD7GYE/a/5hqFLvUKSiNO
	 pRk8OM40VuxHsyky5TpxxhImbvN9g5CHbOdPHOFUCPUQUJnJWSmOrbtMinhn3YcK0qwDc
	 CreC2mcMfuCqVANyZraaAPi0LgwrJ7Gev8kcm1S2gOuU+NePaIF1i70onZuNj+kVRJg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I0yGdOdS;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id A0CB8606A320;
	Tue,  1 Dec 2026 17:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0CB8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=I0yGdOdS
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 3854B1BC0;
	Tue,  1 Dec 2026 09:08:47 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 926EB3F7D8;
	Tue,  1 Dec 2026 09:08:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144930; bh=CS7S4qyDEY/ym2/jNhqB1KEfzImwEZdl1mbLKXxYkQ8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=I0yGdOdSRNtYt3zSBTl2x80BWKArq+oYYkjctUibkV60dJKfnHSbL3sFiSK7bu750
	 XuqEDcCidpFiZShBrCmV7fPBaYUZiNmH8kzcB1yjjuyT4XcFSwVwSo7cxShnppwMct
	 rNnPROPHFRg5unBQzFT06HVRnSwm3wQeVYGTjtBQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:15 +0000
Subject: [PATCH v4 13/20] x86/mm: Use pgtable_level enum in
 effective_prot_pXd()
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
Message-Id: <20261201-dummy_ptxp3-v4-13-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2640; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=CS7S4qyDEY/ym2/jNhqB1KEfzImwEZdl1mbLKXxYkQ8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv7A79ZYuoF7R0KrxXEnMxqK5rwgj0BBwSrgZ
 5OpuFrpCNiJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+wAAKCRBt1cPRWsUx
 M2TODADUeeLbdb8YsKX/gzQd7Y6kbLS7V3e8l7RmxlUgALCGJRnVPRZ0Ybmcdsy/drQX2qafnuS
 PeVNz4CzhxktS1jlfpAVBkPVIbSlV0ltRtI2px40mDb/LqxkNtpjTE6tH4wUUCiAjX6HamU1EHY
 4WGOTZIJt4jxB+CO1wBFXqC7+68I+5VFcwylGYpeIN8qONzOOk6ZqB5k7DDz2Gu/yo+ccOwcs+l
 ibjAWjpS46I40A5/flaAWFTSn5TmBzVwA0ThXbsheYAb5t99Cwu5O5eFzSuWxaipghE4aIWG3V+
 /kjZ+FH59ENHjaOG4W8P+x6xZa16StYJNoXKhpNXUr+W2Gg13lI474Nr/0T3Gws78mS/3rxvl/o
 APejGMgWuCef2sGdjaXHVfMwYei1RJ2oxA44vXBmY+OeNPXWkjwI4Ubp/kcmc7q+akMrY+iY4Wp
 CVrN59sbd1gihktHGWmK4mCCwRh3cm2NzjM7EvRtUo0r45D4Ab6uhDdOozs2vjzJRxq/U=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

Instead of using hard-coded integers in effective_prot_pXd(), use the
page-table level enum so that architecture code does not need to know
the numeric value of each page-table level, while also providing type
safety.

This also prepares for using generic MM helpers, mm_first_pgtable_level()
which use symbolic names for page-table levels rather than integers.

There should be no functional change.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Dave Hansen <dave.hansen@linux.intel.com>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 arch/x86/mm/dump_pagetables.c | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/x86/mm/dump_pagetables.c b/arch/x86/mm/dump_pagetables.c
index 2afa7a23340e9..a18a61e732c3d 100644
--- a/arch/x86/mm/dump_pagetables.c
+++ b/arch/x86/mm/dump_pagetables.c
@@ -248,13 +248,13 @@ static void note_wx(struct pg_state *st, unsigned long addr)
 		  (void *)st->start_address);
 }
 
-static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
+static void effective_prot(struct ptdump_state *pt_st, enum pgtable_level level, u64 val)
 {
 	struct pg_state *st = container_of(pt_st, struct pg_state, ptdump);
 	pgprotval_t prot = val & PTE_FLAGS_MASK;
 	pgprotval_t effective;
 
-	if (level > 0) {
+	if (level > PGTABLE_LEVEL_PGD) {
 		pgprotval_t higher_prot = st->prot_levels[level - 1];
 
 		effective = (higher_prot & prot & (_PAGE_USER | _PAGE_RW)) |
@@ -268,27 +268,27 @@ static void effective_prot(struct ptdump_state *pt_st, int level, u64 val)
 
 static void effective_prot_pte(struct ptdump_state *st, pte_t pte)
 {
-	effective_prot(st, 4, pte_val(pte));
+	effective_prot(st, PGTABLE_LEVEL_PTE, pte_val(pte));
 }
 
 static void effective_prot_pmd(struct ptdump_state *st, pmd_t pmd)
 {
-	effective_prot(st, 3, pmd_val(pmd));
+	effective_prot(st, PGTABLE_LEVEL_PMD, pmd_val(pmd));
 }
 
 static void effective_prot_pud(struct ptdump_state *st, pud_t pud)
 {
-	effective_prot(st, 2, pud_val(pud));
+	effective_prot(st, PGTABLE_LEVEL_PUD, pud_val(pud));
 }
 
 static void effective_prot_p4d(struct ptdump_state *st, p4d_t p4d)
 {
-	effective_prot(st, 1, p4d_val(p4d));
+	effective_prot(st, PGTABLE_LEVEL_P4D, p4d_val(p4d));
 }
 
 static void effective_prot_pgd(struct ptdump_state *st, pgd_t pgd)
 {
-	effective_prot(st, 0, pgd_val(pgd));
+	effective_prot(st, PGTABLE_LEVEL_PGD, pgd_val(pgd));
 }
 
 

-- 
2.43.0

