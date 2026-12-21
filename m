Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797849823;
	b=Lc22vjUerFLuGvJ2ur0n5tzz4+pusYzYkcdvWrmu+G9Zx5OBdYltlwQyUlJkVFd3iPOL
	 l+FSQxvFQnkzwu0rTq16XElyv+Wri+rWvW12U2JLAwKnzUCUMnvxHOiTL53VwnFBOaTG8
	 ta9HXKTDI9dt3t60gJQXDOOzCb74U/g05buVrCg895S2mgTNo3p+dm1n6fApRZ6Fn+xai
	 gYh6TeBs+E98bOYKJhT+Kq+12jxRTYmYjg7t6SjAuRm3bSHJfYujevq3g+sx80pC9JND1
	 g+SfwHc+i6QGKEvvrWwgPjI5U4OE9W5VRxfFOfhuBY7w2pY/iGCZPWolETh4cZWfChA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797849823;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	b=1dd+bHn0Sc783bCWHwh2Jvr+0x1WvB2dTKzIO/eKOYDsov3SqZI/Fnaoo/sAt1lMUHOD
	 Ax26P61NR5fno2ukn8mHT42zVFCCHWJtRIIMLunt7SIFNkAgXRbzDvHD1uShmr6rErF3R
	 F9JFvdvoNx/iOiUBq0Si4Ur/8PvTMKuGiu8f9/dX1SBrnCY2vHZ6iI2yscOeWFnnGu3nA
	 X1ZpxDX3OB9GI4nUoX0c1+SeIs8B66RdCVLMN75TwW98k4ecpoyM+WLG1Z34hOtBh/zux
	 1w/tYAlW+XjKwRpRBemOLgY5pQ9XsFY3B2PhD3iFoMN/lSkmPuNcaE5Jv4E4TKqXbUA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcU6MP4H;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 71EF1606A698;
	Mon, 21 Dec 2026 10:43:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IcU6MP4H
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797849823;
	b=lQAwJw0OxzWM2gzWcrtG8hMgxAQbFt7xkRWPcWw4xBhoyY3D1Agav9YD1dpRcmHyj2HP
	 jQkQML1GxGTACNdZd8dFRna4fUHfBaDwwSPWzhBwMc9fLgleSk7tRfiEisd41RoeIYfMq
	 ILe1EGgvrSocC2Q4LPHIDFOvH0aLOFgokTNwJrKByf9KSfayL8NSkFL6iRcXnEUyY9SLu
	 F28LQefPpvNxfCkHi+nXELT5V0T/n2bscPjZexeRJVKsc3YhYLQ+AjNz0JqUrxr8yhnhY
	 usTRKYrGrQVtFVOl+RNEWvyqLAwEZA3gSzwn7xlEP3EX4LbwekHmxIeu8j6/avjhK+A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797849823;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	b=h19hbpV95j/EpOSfPLKc3BVmYTPnzlX5Xy1uLL0vrY5GotShfAoMsVcgtwnu1YbdHWrO
	 Oq+dYAonfpMGE3BrI4v36+N0NCxtOUN+Devm9a9yVWsNWUM7HqTR5YXUebOTCkAidv1hB
	 MWz3FFdYN878HhZzmpDD8lfQLTStSGnGSwaq+Zjjz520TxnIEUizHL66xhzcGqp/CxwoL
	 fl/41oT5Pek4ypnzHfsek8HoyxqZlEAYHzn3yj9fxaezcYyFPE6WbhJSO7BphlPhl07EO
	 MPBIRuQE166nMXxl+dySjyagJvH0K4hcaOD4mMntI3xfXOvvHu39zBHCIO8dTh2TJjg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2A1781F00AC4;
	Mon, 21 Dec 2026 10:43:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797849823;
	bh=SNs2TzEQsbvRl9rYggQChntu2dRxUVME33+zJlvqFiw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=IcU6MP4HH67dc2vtGFOsk0mA0/yWS4AfSEs4XR7mgULaDG4yER5ECTXTwNds7AQCe
	 Zu3mK44Gb6Ad/boTgOd9TkTyBSv5AuRhPr6SIi8Bw1fP2PwMECRGqcUjQ76anGgDi7
	 /+lRZd88hq9DUZWq6spG96ztP7KSeh8fIBZ/sKMZ+Tuu6NFKGNgvQfC69ByltIy7+v
	 tcx3EhqSsoM41YhaYw4b8l3IkJWHcx+tzjxL7gVmOsIQ69HZ2KmKyE11Xkcfv3LNDW
	 HvkdrUZf7kdRwYRjD3PXtCoC3pouB20G2mor4jFeh7S5GiyuvdvwfL1mWev1aZh8S1
	 0Vj6I1e5oC88w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 3A539561C2;
	Mon, 21 Dec 2026 10:43:40 +0000 (UTC)
From: Pavee Zheng via B4 Relay <devnull+pavee.zheng.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 18:43:40 +0800
Subject: [PATCH 5/5] mm/debug_vm_pgtable: add pud_protnone_tests()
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
Message-Id: <20261221-patch-fix-mm2-pud-hugetlb-gup-v1-5-ad2d165c88a4@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797849817; l=2015;
 i=pavee.zheng@gmail.com; s=20261203; h=from:subject:message-id;
 bh=0U3T0iu5LLMZnNQeKAeHUBWbOYRppgESX8bZ+L5XZRE=;
 b=KmCnqu36/31VydkFMi4CWAVArLqE595dYXZtjU9thHHEeCTxt2qvA0vrYA915ekG8bPZM/YM+
 JfbYicm2tMRCzF9239DZO9x5oQKtiUDzKiNw4INqsvJce6ZTqvr0YiO
X-Developer-Key: i=pavee.zheng@gmail.com; a=ed25519;
 pk=tKWX/JHvHgKJscWsVefc3+t39eSysVDI8/ZkQl1Rlyo=
X-Endpoint-Received: by B4 Relay for pavee.zheng@gmail.com/20261203 with
 auth_id=1729
X-Original-From: Pavee Zheng <pavee.zheng@gmail.com>
Reply-To: pavee.zheng@gmail.com
Content-Transfer-Encoding: 7bit

From: Pavee Zheng <pavee.zheng@gmail.com>

Add a boot-time pgtable helper test matching pte_protnone_tests() and
pmd_protnone_tests() to verify that a PROT_NONE huge PUD entry satisfies
pud_protnone(), pud_present(), and pud_leaf() on architectures with
CONFIG_ARCH_HAS_PTE_PROTNONE and CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD.

Signed-off-by: Pavee Zheng <pavee.zheng@gmail.com>
---
 mm/debug_vm_pgtable.c | 23 +++++++++++++++++++++++
 1 file changed, 23 insertions(+)

diff --git a/mm/debug_vm_pgtable.c b/mm/debug_vm_pgtable.c
index 2875fd22d7bb..403894df1c28 100644
--- a/mm/debug_vm_pgtable.c
+++ b/mm/debug_vm_pgtable.c
@@ -696,8 +696,30 @@ static void __init pmd_protnone_tests(struct pgtable_debug_args *args)
 	WARN_ON(!pmd_protnone(pmd));
 	WARN_ON(!pmd_present(pmd));
 }
+
+#ifdef CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD
+static void __init pud_protnone_tests(struct pgtable_debug_args *args)
+{
+	pud_t pud;
+
+	if (!IS_ENABLED(CONFIG_ARCH_HAS_PTE_PROTNONE))
+		return;
+
+	if (!has_transparent_pud_hugepage())
+		return;
+
+	pr_debug("Validating PUD protnone\n");
+	pud = pud_mkhuge(pfn_pud(args->fixed_pud_pfn, args->page_prot_none));
+	WARN_ON(!pud_protnone(pud));
+	WARN_ON(!pud_present(pud));
+	WARN_ON(!pud_leaf(pud));
+}
+#else  /* !CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
+#endif /* CONFIG_HAVE_ARCH_TRANSPARENT_HUGEPAGE_PUD */
 #else  /* !CONFIG_TRANSPARENT_HUGEPAGE */
 static void __init pmd_protnone_tests(struct pgtable_debug_args *args) { }
+static void __init pud_protnone_tests(struct pgtable_debug_args *args) { }
 #endif /* CONFIG_TRANSPARENT_HUGEPAGE */
 
 static void __init pte_soft_dirty_tests(struct pgtable_debug_args *args)
@@ -1315,6 +1337,7 @@ static int __init debug_vm_pgtable(void)
 	pte_special_tests(&args);
 	pte_protnone_tests(&args);
 	pmd_protnone_tests(&args);
+	pud_protnone_tests(&args);
 
 	pte_soft_dirty_tests(&args);
 	pmd_soft_dirty_tests(&args);

-- 
Git-157)


