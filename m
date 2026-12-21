Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849822;
	b=wGw4+WJFeHMI1DEwSjJXRDaFrzhhPIWg5snpGYzJ8nZx6Om0al49Cw1yKOb8+Yb4knTY
	 rModbfso28E2q+q8jVod7lE1qs+xknWVS4g12yj38Sz+AHq3j6lfQ9f2zLkoZCBmlwoIS
	 yRDt+vd3f7JoQQYCDsuIgakQe1XG1RTM/BHiF5YR4BWaWIj3KId4xJOg/ymLjH+Uo50j2
	 AaV4jm1m85hFkAHzX7sTzH6jG6EQsDTzxJXM9dLHDVuOtJFPee9qfzJRn3DGeHwb8wUJW
	 j0vqOTJTYNCHiYrq/FmOcWHPkv1wHqflTFiprSJEuu/xh9IXzrqewNP7ALMFOHv7Spw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849822;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	b=b7HoPOyxM21pBVN80uWPD9b1XRmU64U2kiO0sol++m1UAiNB42+YIB0CqwECmksH8Oq0
	 6XDHncj9fTNS64RUqAEwNGsJ6F0fO7B003nezFi6eimYzZoCgGAGI8aW+i444oCbWIHb/
	 aRPT52+bGqxIV0xvc3ybsk7sVTRbFMMZNzCxd/qawOOEd5gN6ap8WumA0p01dUgrcB/EZ
	 T+cFWPzt1F0txRKGTSjOvv3eV2u/hIaWzvcveL0/zBsKD4+SqKzCIqZeJCsUkJF0mFhMr
	 7jMEOtmPOvaxTItcal5s45Q6UP4Jdb/JtSyb0gfJLnNRDOgWYwnn/LW9qHXMoh0f2hw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiRXVnFY;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE7ED606A685;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XiRXVnFY
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849822;
	b=LFucHlYkgHjMKMEfzHNKF7Al0AI11RiHVYTX7QT9E3D53gKoAmze//M5EwgFuvRgLX0D
	 rb3mAMHYCpIzO10NG4y6yPvvYVLl9MlZBlz5Ce/9PrkJmkmfYeAR1sSJxFW83CENmIg2a
	 dX6i0A63XTwI0S2+tFDC5p6Rm8jlzlRPgbOF0/vCFaaIhuCgzJoxFM1xWoDEg4H9DGety
	 UKUuzoEu0D7J0qAxly5iaVKhPqo3QQ+OKhF7NwxgsyfRO7bSvYj8fgAItz1YN1omCyYX9
	 8DlvrKemMtaWBVeOyBCgg0uVMXxH/gQYsCrN3tLVrJ0c0WgEjDthhUwaS/gCuvlP4kA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849822;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	b=wBwyvPsspADY1S5loV8DnPY4Aq9z21PM5wxty4ejb7pzeV+YKCeR7kAEn+knMXXemSsn
	 B9tkN6IokeYFqtadPvAmi6mR/BS3yl0dUIbRvP1P/hgK/8MnK3+pel/iYnc1gN05jkDUr
	 oF80aOgfGHTJgaZHIEr2hNZ7oIuiI1onBPziNSCMdPERsNqGRmUS3PpdFqKZnUJWOMxWS
	 xiKRCArR3GnQPxiPw0XVY3dDb+KqeH0hBpQPT3i0XSKo/dVqzRbBqr17nPqZmapuGv/CA
	 yKKTtERara5vrodg+C0jdMu0UE1X940HwSnk1kuhj5EM2fLM6ezlkYKy6WmoVYYi4Fw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id EF3261F000DE;
	Mon, 21 Dec 2026 10:43:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849822;
	bh=0UpKSoNTb3sJWMFIN1B7E0aZD5pugGKiGih9HJHF//Q=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=XiRXVnFYCHWFrpmgTTMoP5E0Wh6ZkXYCZ8f1pvTJkBnIecGVf1KXXQzx4coNGC17z
	 9mR5ta0C2tk26o/ai2BbefuiJQZeI/0kSRRrlWgKZFqkwjHm0uIVgaEVi9qqAlJisM
	 Bz1UPlq56Ow+jxslm/h7gggHT8Tv1LwHxzssVyklehmFZVZk9jN9gq+0MHCfnzh5iz
	 cWSAGq860XmIquH0AOxZ3x76bcPivA7TDTfwZhGhHyjRhXB0GkTmpG19SEYWpS7okm
	 2YmFRHBVIvtMh/lImdKXUYL4DQxN8PNruF3YtyMMpq7WvHQ6bhJyQ8e2dCggMH36/4
	 HLZpOEBD12SKg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B622E561BA;
	Mon, 21 Dec 2026 10:43:39 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:38 +0800
Subject: [PATCH 3/5] x86/mm: treat PROT_NONE PUD entries as present in
 pud_present()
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
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-3-ad2d165c88a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2387;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=z2qJKY3oiAzVnUD29W/KARciQIzpSdIgYt9kWzG5isE=;
 b=ZhE0+35o3uGyBcG8WSgSxPD13L7kjsYtUG77FhuYLsqRpyQCaydwmQHL6KhvN5WcSdr+12Cin
 MbkSGsBm/bFBTPmvuHaLRevradODs4WlN5gKwrCG3deL7yR7QNxCRS2
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Unlike pte_present() and pmd_present(), x86's pud_present() only tests
_PAGE_PRESENT and omits _PAGE_PROTNONE. This violates the generic
pgtable contract documented in include/linux/pgtable.h, which requires
PROT_NONE leaf entries to be treated as present.

Since commit 9cb28da54643 ("mm/gup: handle hugetlb in the generic
follow_page_mask code"), 1 GiB HugeTLB slow GUP walks through
follow_pud_mask() using pud_present() instead of
hugetlb_follow_page_mask() which used pte_present(). When a 1 GiB
HugeTLB mapping is protected with mprotect(PROT_NONE) and accessed via
FOLL_FORCE (for example ptrace PTRACE_PEEKDATA), follow_pud_mask()
returns NULL because pud_present() is false, __get_user_pages() calls
hugetlb_fault(), hugetlb_fault() sees pte_present() is true and returns
0 without changing the entry, and __get_user_pages() retries forever
until SIGKILL. Similarly, pudp_invalidate() and zap_huge_pud() warn on
!pud_present() when operating on PROT_NONE huge PUDs.

Include _PAGE_PROTNONE in pud_present() to match pte_present(). Unlike
pmd_present(), omit _PAGE_PSE because there is no anonymous THP PUD
split racing with lockless walkers, so pud_mkinvalid() entries remain
non-present to GUP-fast (while CPA and swap entries already keep
_PAGE_PRESENT and _PAGE_PROTNONE clear). All pud_present() callers
across x86, KVM, KASAN, and core mm either operate on kernel page
tables or guard sub-table descent with pud_leaf(), and generic GUP and
HMM paths now check pud_protnone() before accepting present PUD leaves.

Backports require the preceding commit ("mm/gup, hmm: honor
pud_protnone() on huge PUDs").

Fixes: 9cb28da54643 ("mm/gup: handle hugetlb in the generic follow_page_mask code")
Cc: stable@vger.kernel.org
Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 arch/x86/include/asm/pgtable.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/include/asm/pgtable.h b/arch/x86/include/asm/pgtable.h
index c321dc41aedd..526d32b69788 100644
--- a/arch/x86/include/asm/pgtable.h
+++ b/arch/x86/include/asm/pgtable.h
@@ -1054,7 +1054,7 @@ static inline int pud_none(pud_t pud)
 
 static inline int pud_present(pud_t pud)
 {
-	return pud_flags(pud) & _PAGE_PRESENT;
+	return pud_flags(pud) & (_PAGE_PRESENT | _PAGE_PROTNONE);
 }
 
 static inline pmd_t *pud_pgtable(pud_t pud)

-- 
Git-157)


