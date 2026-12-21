Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849821;
	b=So/L6y8GYqM0FOnb3tOOYKiUp/8glr4KSNlp0ZThmhwgJLcZ+xq7Tl6Q0Cx6eDr2bN1g
	 oCVYlq2VTfLnr3DFhH20WhOa2IArNSN9jh564MLAroE0T5MkUtBgYvzOo+biTwbcAYR74
	 gDJMdHUvUDRXltrTJuyyk4HHM/ZiMzxHw55ipfmm2yyhCXH1paGKHzgzrPH14tczand+n
	 xXnuxUmSiB3DbkBzzor+5osa9rZyvIpbL0ldL8TuSWX/8LdFlR5De3VEU2X+KaZUczOpg
	 x+4Y2oldCzBbgWmyzKVcVMPv+303nLVfdxvUhK6kbCWbM+m6pPVcs6WgZ7kxjnh3dNQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849821;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	b=T9hbLBaLi+9xh/eoXgXioHb8MO12Dlbfr3gOU7MYUIo2OdXKN2/rm7swelj/nZ1T1svf
	 1AnFgYR0u/qMG3n1aSjytLt1m/vlmauaZoKGVnquHV6Vw2F1DbquWgVgBNQ1P9NFJBhtw
	 3bpzrlVoIxaxnwvYyEXFlkgRmdZM3Syiw9o63QiOXRqpXPPvyPuHNLi2PK8tZKbCVNVi+
	 baSOMaS85dUkOC6Oau1pbtjr6hzvCSaaPm6s0HFv4hB7brAW3Nuy27HdN0CxB0pTgTLRb
	 lh0X/VXuOFF12HGhI2FSvLdAukvQHvgKTN2YBtKlZhIXjsy9oMzh1SaD+F3/vc6JqOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgzhaMPH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79488606A31A;
	Mon, 21 Dec 2026 10:43:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fgzhaMPH
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849821;
	b=RKSgMxPaXRcLMFyergkqTrU7cWYEqFp/MQlAZ8URvVRhPuejQLUX798hRlBk64ypXPwa
	 FtsF8AfNa/MCpmPPwibxp1U/8hZrCkPZL94s6CqI7RSxZw2oCYo63m3Xr3iNH99MMloyN
	 OB2zqJWbykgqVGr0pQ7Hb0MbuXGMO7EB/OYw7AsEx3LblGIIgkQd8KO/4OkQ6iDfXTSdn
	 8UP3HQTT0thHc8URu0ReJj/CpQVY7x4k5azqsh7wM/9CD9QsEiFSWDSaZzOX/mu3TTeVG
	 2M8dQiiYqLsxjByuwOvQ6VEN/RyaTch+iS02VWQmaQsbmLSfMxlswLWM3KHePP8+fow==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849821;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	b=sP4RwRN69sjK70vBIP57BnSGt/dqOBCaqfTN6oTxV6286gxE3tHzEiwl4fQTRgFW1hAj
	 8n2nEMFCEXvxBtGRDxakbkMZMSzsrj2SCGVPQLrJ5BY4QkDsAkO+c9uJY3jyMo8veIZMa
	 7Pqo421tE+6UGeRDgrJWmuU8zjjIgPRHK5TwYI0oxlLXZ6ZGwxHzh54RIgIXV+jBIn++8
	 AWpMZtNKnLggbCwWMy21YxKrF6vh8wycXJFr7XoRnxV1WcGNLdGk6o/DiXX50lJWW82CB
	 TX0pllUycfOM04ufAKFVH86T1ETpvpEjC67B6bpnzRh2lgqaTJ/DCtMRWW3OwlOPWjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F3D8B1F000DD;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849821;
	bh=t0ivJ9yEKMixpBvlYwYUYfD3nypVfR7SxpI+ppOne4I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=fgzhaMPHNzi/LKpm4mKhJFST9ZqtBiBgKlYLn61lATIvR+dC2j9+/M7bHT2hNux3H
	 jIxZAHicsQdDleYyBrvfpo+aDeUq1dHCCS2QOJBqG7l7pt5hhTeK6KMjr2Dh91Yidg
	 tEnO4aBbH/Dnaeyr5HwPBXHMzqodoZtgiAsiol9tfFS01hvJIuaJ0Ll1ms94hHeKoK
	 NWoVYIOoCsJtXomKcgSlMnoH42sQAHLJjxvDqI/4TAiPsrSIMzWzt2ouRfV7zPEwJ3
	 FZ4mWpCFyPt3ZV8fjwTnr6a9JfLdrkndxfEmzDSI3fTCXkX3VeYTgB6oGjFCInLMoA
	 7+U19Af35pR7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7A37C561B6;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:37 +0800
Subject: [PATCH 2/5] mm/gup: honor userfaultfd-wp on huge PUDs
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
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-2-ad2d165c88a4@gmail.com>
References: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
In-Reply-To: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-0-ad2d165c88a4@gmail.com>
To: Andrew Morton <akpm@linux-foundation.org>, 
 David Hildenbrand <david@kernel.org>, 
 Dave Hansen <dave.hansen@linux.intel.com>, 
 Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
 Borislav Petkov <bp@alien8.de>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: Lorenzo Stoakes <ljs@kernel.org>, 
 "Liam R. Howlett" <liam@infradead.org>, Vlastimil Babka <vbabka@kernel.org>, 
 Mike Rapoport <rppt@kernel.org>, Michal Hocko <mhocko@suse.com>, 
 John Hubbard <jhubbard@nvidia.com>, Peter Xu <peterx@redhat.com>, 
 Jason Gunthorpe <jgg@ziepe.ca>, Leon Romanovsky <leon@kernel.org>, 
 "Kiryl Shutsemau (Meta)" <kas@kernel.org>, 
 Guillaume Morin <guillaume@morinfr.org>, 
 Anshuman Khandual <anshuman.khandual@arm.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Catalin Marinas <catalin.marinas@arm.com>, 
 Will Deacon <will@kernel.org>, Mark Rutland <mark.rutland@arm.com>, 
 Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, 
 Madhavan Srinivasan <maddy@linux.ibm.com>, 
 Michael Ellerman <mpe@ellerman.id.au>, Nicholas Piggin <npiggin@gmail.com>, 
 "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
 "Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, 
 Shrikanth Hegde <sshegde@linux.ibm.com>, 
 Alexander Gordeev <agordeev@linux.ibm.com>, 
 Gerald Schaefer <gerald.schaefer@linux.ibm.com>, 
 Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
 Christian Borntraeger <borntraeger@linux.ibm.com>, 
 Sven Schnelle <svens@linux.ibm.com>, 
 Martin Schwidefsky <schwidefsky@de.ibm.com>, Arnd Bergmann <arnd@arndb.de>, 
 linux-mm@kvack.org, linux-kernel@vger.kernel.org, 
 linux-riscv@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 loongarch@lists.linux.dev, linuxppc-dev@lists.ozlabs.org, 
 linux-s390@vger.kernel.org, linux-arch@vger.kernel.org, 
 Pavee Zheng <pavee.zheng@gmail.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=5073;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=G7oTM7myMn17DznFuB7Q052PNUwctG0XCJ9jjOfw4Kg=;
 b=rkkXSLQbXDaP6QCbQuvZk6tf8wBuNtLpBhks3wv5SPTVdAgyDn5jTD8SWmx0j8CnhMPXiYHpi
 DFyQwmww9AyCUtP2IM3eO+kmuV9EHOCdmkTkvFaoP7AY1ynRCkwlyOL
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Unlike can_follow_write_pte() and can_follow_write_pmd(),
can_follow_write_pud() permits FOLL_FORCE|FOLL_WRITE on an exclusive
anonymous read-only mapping without checking userfaultfd-wp. As a
result, debugger or /proc/pid/mem writes can silently overwrite a
userfaultfd-wp protected 1 GiB HugeTLB page without triggering a
write-protect fault to clear the uffd-wp bit or notify userfaultfd.

Define pud_uffd() for all architectures implementing
CONFIG_HAVE_ARCH_USERFAULTFD_WP (arm64, riscv, and x86) along with a
generic fallback in include/asm-generic/pgtable_uffd.h and
userfaultfd_huge_pud_wp() in include/linux/userfaultfd_k.h without
depending on CONFIG_TRANSPARENT_HUGEPAGE (so CONFIG_HUGETLB_PAGE=y with
CONFIG_TRANSPARENT_HUGEPAGE=n builds cleanly). Check
!userfaultfd_huge_pud_wp(vma, pud) in can_follow_write_pud().

Backports prior to commit c0ffe79eedc1 ("mm: rename uffd-wp PTE
accessors to uffd") need the _PAGE_UFFD_WP (x86), pte_uffd_wp(), and
pud_uffd_wp() names.

Fixes: 052ccfbcc6cd ("mm/hugetlb: support FOLL_FORCE|FOLL_WRITE")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/arm64/include/asm/pgtable.h   |  3 +++
 arch/riscv/include/asm/pgtable.h   |  5 +++++
 arch/x86/include/asm/pgtable.h     |  7 +++++++
 include/asm-generic/pgtable_uffd.h |  5 +++++
 include/linux/userfaultfd_k.h      | 12 ++++++++++++
 mm/gup.c                           |  5 ++++-
 6 files changed, 36 insertions(+), 1 deletion(-)

diff --git a/arch/arm64/include/asm/pgtable.h b/arch/arm64/include/asm/pgtable.h
index 635199b5180a..1831e77f3aec 100644
--- a/arch/arm64/include/asm/pgtable.h
+++ b/arch/arm64/include/asm/pgtable.h
@@ -599,6 +599,9 @@ static inline pmd_t pmd_mkspecial(pmd_t pmd)
 #define pud_mkwrite_novma(pud)	pte_pud(pte_mkwrite_novma(pud_pte(pud)))
 #define pud_mkvalid_k(pud)	pte_pud(pte_mkvalid_k(pud_pte(pud)))
 #define pud_write(pud)		pte_write(pud_pte(pud))
+#ifdef CONFIG_HAVE_ARCH_USERFAULTFD_WP
+#define pud_uffd(pud)		pte_uffd(pud_pte(pud))
+#endif /* CONFIG_HAVE_ARCH_USERFAULTFD_WP */
 
 static inline pud_t pud_mkhuge(pud_t pud)
 {
diff --git a/arch/riscv/include/asm/pgtable.h b/arch/riscv/include/asm/pgtable.h
index 8c5baf3e695c..055267c6043d 100644
--- a/arch/riscv/include/asm/pgtable.h
+++ b/arch/riscv/include/asm/pgtable.h
@@ -913,6 +913,11 @@ static inline bool pmd_uffd(pmd_t pmd)
 	return pte_uffd(pmd_pte(pmd));
 }
 
+static inline bool pud_uffd(pud_t pud)
+{
+	return pte_uffd(pud_pte(pud));
+}
+
 static inline pmd_t pmd_mkuffd(pmd_t pmd)
 {
 	return pte_pmd(pte_mkuffd(pmd_pte(pmd)));
diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index e239ef3e5b79..c321dc41aedd 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -652,6 +652,13 @@ static inline pud_t pud_mkwrite(pud_t pud)
 	return pud_clear_saveddirty(pud);
 }
 
+#ifdef CONFIG_HAVE_ARCH_USERFAULTFD_WP
+static inline int pud_uffd(pud_t pud)
+{
+	return pud_flags(pud) & _PAGE_UFFD;
+}
+#endif /* CONFIG_HAVE_ARCH_USERFAULTFD_WP */
+
 #ifdef CONFIG_HAVE_ARCH_SOFT_DIRTY
 static inline int pte_soft_dirty(pte_t pte)
 {
diff --git a/include/asm-generic/pgtable_uffd.h b/include/asm-generic/pgtable_uffd.h
index 30e88fc1de2f..8f6fc7a880dd 100644
--- a/include/asm-generic/pgtable_uffd.h
+++ b/include/asm-generic/pgtable_uffd.h
@@ -29,6 +29,11 @@ static __always_inline int pmd_uffd(pmd_t pmd)
 	return 0;
 }
 
+static __always_inline int pud_uffd(pud_t pud)
+{
+	return 0;
+}
+
 static __always_inline pte_t pte_mkuffd(pte_t pte)
 {
 	return pte;
diff --git a/include/linux/userfaultfd_k.h b/include/linux/userfaultfd_k.h
index 54850cdabf5e..447e33ce2875 100644
--- a/include/linux/userfaultfd_k.h
+++ b/include/linux/userfaultfd_k.h
@@ -234,6 +234,12 @@ static inline bool userfaultfd_huge_pmd_wp(struct vm_area_struct *vma,
 	return userfaultfd_wp(vma) && pmd_uffd(pmd);
 }
 
+static inline bool userfaultfd_huge_pud_wp(struct vm_area_struct *vma,
+					   pud_t pud)
+{
+	return userfaultfd_wp(vma) && pud_uffd(pud);
+}
+
 static inline bool userfaultfd_pte_rwp(struct vm_area_struct *vma,
 				       pte_t pte)
 {
@@ -390,6 +396,12 @@ static inline bool userfaultfd_huge_pmd_wp(struct vm_area_struct *vma,
 	return false;
 }
 
+static inline bool userfaultfd_huge_pud_wp(struct vm_area_struct *vma,
+					   pud_t pud)
+{
+	return false;
+}
+
 static inline bool userfaultfd_pte_rwp(struct vm_area_struct *vma,
 				       pte_t pte)
 {
diff --git a/mm/gup.c b/mm/gup.c
index 8d081a47f102..b3ae12ca0d1e 100644
--- a/mm/gup.c
+++ b/mm/gup.c
@@ -730,7 +730,10 @@ static inline bool can_follow_write_pud(pud_t pud, struct page *page,
 	if (pud_write(pud))
 		return true;
 
-	return can_follow_write_common(page, vma, flags);
+	if (!can_follow_write_common(page, vma, flags))
+		return false;
+
+	return !userfaultfd_huge_pud_wp(vma, pud);
 }
 
 static struct page *follow_huge_pud(struct vm_area_struct *vma,

-- 
Git-157)


