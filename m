Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059202;
	b=k7kF1G/ceSV41Yl/hY1gjVrpvVXg4timZ8gsrEJWF4bHjH7Bvewramk2ehNRfu8LE6Bp
	 lJqg1R14zmn2k7zTrRnZ1OYtoWDCx13Y9ftF8hqLjWNo15SNzdLTpAYgv7QS1mmOgVUOX
	 nXstjiXP/8gZwXdQ524hibeawY9ARudk+Som7sYUhjH/VsMRdyTLulAsRCVNNKZzdKcB7
	 9O+rpZfGl7hfUCICFe0H4fAvfPpKXGAkEQDrx8MPTtSsjfMNqU1t7eGjwGz4caxEVJ+yl
	 IQvQZPtLd+cVQCUCu2FRrKiK90jXG0S25CJKoCC9k51nZfAyAYc8jpB+E8KrUoO/HCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059202;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=JJr4pyTBUPDwtFxqouKNlkLHudO0sOE1ps0QHQE9jbo=;
	b=Qh1zni3OP4h707Sjt2aDE7iUNAKRcQnGh1o5TJ0KcQ/3Vqr9ktqv4rjI4UsWXggW9oii
	 bagvFtj0k0pAU2mcaTBitdJnGWbdwv0bZVeVsMEv7Vu/aG7BG6A7VawUnCjYHqeHCaiKs
	 AqGrDgS/TeiIcWP2UAlR+qEnweyjgaT8UpO7B6mPs2Y5RJJ6cyngJML7b/toU0WXbT194
	 KmSaFdumLiKVgGEjR+j6YAyUnI+RE59hK/0p0lwk2BDWiw5xeCmDJskH5HiXEr/NwBcSO
	 4r/G9UEKXbtGRZNJzaos4D8ANt9t7uk++jr4qVCks9J4vfQ0siz5CFo/VvVV2tCMH2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oTLTjevk;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 80108606A685;
	Mon, 30 Nov 2026 17:20:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80108606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oTLTjevk
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0ECD21595;
	Mon, 30 Nov 2026 09:19:59 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 19E573F86F;
	Mon, 30 Nov 2026 09:19:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059201; bh=pfH49/wekZWH0tUlmAGPYfXLPMYhwWIki53rOu3JrVc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oTLTjevkRafjX8BViYqMrJSCIVaxL0gHMTpkLACc5RZyEj6SboR6yVxqRSDJQEPi8
	 MT8oNaOKfDyWuBNPp+wlJaIASeI68RY6BMcF6beBPJ9kQFW5usa3M+AGiM6OJFxIH9
	 0EAVoNYGDvqCMRaKnxow2meIcesBWtxGPHZtvv1o=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:37 +0000
Subject: [PATCH v3 04/20] ARM: mm: remove custom pgdp_get()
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
Message-Id: <20261130-dummy_ptxp3-v3-4-456081a8ed0e@arm.com>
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
 linux-openrisc@vger.kernel.org
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=794; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=yi3BzhiHjasTHpKXh1MmDEBzfM1jM8lRPSh1W8s2lTo=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/3Ixq0Zgr1ANiPlHZQ8eUk2mV2nlDLPL6rj
 5TP/2LXZvuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9wAKCRBt1cPRWsUx
 M40gC/oDf4LbrvXFGaSoOxdnFQdllBU5V8g4dbgyuwVmlsgPXv+9roiZUajoZgXG2VopgrsdgBO
 c+GNDn4yVVpL/iZTVRoaqmLVa00Gq93vW9Aj4UZ9F91Wh3BU/phliewTJMKyMazggjE8aEIUF/F
 mjal+X2ZrrGsSRSdfsQZiRMiwxK0rI7cyZD2ovKBYOBpitRvkQNav4mMVa6Rv19nlQ6uCJnBfJj
 Tvg9ZFrp7wCkaA/rzb1kuI9WBiaLQ0Qp9njH16brf04TCbS/2Sl5BIxuCaTlFkyRhuC2szSt2dT
 6H6fIzTooFXfzefLDVfVsmHcms7iaDiQeO/4YIK/L/0OI3ULryA2aNnyos52+RdJNJ4ujA8cnii
 fImgvRLglo6bQX/qvg8SJZHKfCYmVKeCEmtws3sNe9JqxurswAM4VnqO9WaEtrS5sXURbevbh+/
 TvmdmaFpXFY190zX8md/VaqYIPPuxB4FGwoULkBvJ+NcC9r5yNrMnGWP4hkPATOuuMi1k=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

Now that pgd_t is no longer an array and rely on the common
code pgdp_get(), which is a static inline function that returns pgd_t.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable.h | 2 --
 1 file changed, 2 deletions(-)

diff --git a/arch/arm/include/asm/pgtable.h b/arch/arm/include/asm/pgtable.h
index 8dd17d20faa33..ff3868acea945 100644
--- a/arch/arm/include/asm/pgtable.h
+++ b/arch/arm/include/asm/pgtable.h
@@ -134,8 +134,6 @@ extern pgprot_t phys_mem_access_prot(struct file *file, unsigned long pfn,
 
 extern pgd_t swapper_pg_dir[PTRS_PER_PGD];
 
-#define pgdp_get(pgpd)		READ_ONCE(*pgdp)
-
 #define pud_page(pud)		pmd_page(__pmd(pud_val(pud)))
 #define pud_write(pud)		pmd_write(__pmd(pud_val(pud)))
 

-- 
2.43.0

