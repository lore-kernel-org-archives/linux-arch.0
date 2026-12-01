Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144890;
	b=mJFYqkEDigkaluY1MQ8dVQLpjLQPz5MOQ9Jy/spWotBMD0m4yWqzIV2FHRrzA0SqiIXL
	 /TtqD2Odn5r3kBfcZHPxHPrtNzr4Bzk464xLsuZUIiCubfpz9eFhNRvY/4Szcg1N4hXCo
	 Q8WVoCHht+m/lG4BdRwmrtnYNkYhLHKe/ErLYe06ZqVNjVfX5j8uVSUI4QybtDQz4kxVZ
	 u1ViSs+aSBVoF/q/LgpIFEH2FXv3pPa2+FfvYvMLDaGTsTnHSwXsok7fINQhdCbl1kPo8
	 S/ck46SdwfUcGkKQV2PrKvouZV6Gmiqc5nFIjUWGSI0xtHWWQ041CQX7NFauhYnSN3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144890;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=58JGN75X9d5/tbJqgSjueP1A0blVW99RkrVmcWKvObI=;
	b=pKkPdbo5tYj63CtivZvYAy1RncY3yoOlE2FPGpnGKBr+mRupVbM+k3AOCVM4XYuvM4Q8
	 0dg+6jbC9eLVJjDG74RFinRPziYhXTMa8joRqXW+7YRxOck4PK+scWRTHdpOq1sqlX2hQ
	 9ejH6/oUHSGeK+ykiobGRG0WmxA+IF+7b9ODa5uLPk28PwyeTbPAMMjsi4Lm+UWEa276u
	 9FqYz4zHktS61IOunGnVA80UOFSAM/PIbNyAiYScgqvOCcCd1oKK2jvoaOHfLO/ClV61Y
	 4niT8kTS58Smu5RSjE0ucwwfh3vsKBzHQHoN2N6J9yvM4lfzRSutVO96mymAfQae+5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oucjcoLF;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0AB8B606A335;
	Tue,  1 Dec 2026 17:08:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AB8B606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=oucjcoLF
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id C25CF1570;
	Tue,  1 Dec 2026 09:08:06 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 453D83F7D8;
	Tue,  1 Dec 2026 09:08:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144889; bh=tAXVa9jSWvhf/R6u2WWvtSTtyNDe5OybMZCKb9rEI2A=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=oucjcoLFdqUgM3s8oioWqtX6XzDwAiuBeReWl+oKnxWbUBfRZvoiZOyegS0bLvT28
	 7IJ3GX/tvaD3FMOSP0PBElV4uatfgAThuwBlw89omGtFMHh00HA+08Hf6rnfMu0RJF
	 zTG6SOk/v3uw/BxDHnAbiKKYVOdLQbEKIZxyaqlE=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:09 +0000
Subject: [PATCH v4 07/20] mm/pgtable: define (pgd|p4d|pud)_leaf() for
 folded page tables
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
Message-Id: <20261201-dummy_ptxp3-v4-7-9dec1da6a49a@arm.com>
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
 linux-openrisc@vger.kernel.org, Muhammad Usama Anjum <usama.anjum@arm.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2701; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=9BapTUMq2Oy/MRKVLr33dRm8i4ryW2jQRo1L2y2NqYQ=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv69msqy+tqLpBv5AjeA39Qpc9ZeQr1TwlQIl
 oxmzzdrfwKJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vQAKCRBt1cPRWsUx
 MylKDACIa/HQtITUHsUCMrugXDCxhx1ejOLLw5zBo8hAkssupLhCgjSCbW82T9NkqzIpp+BLJy4
 eSH7nhYZ2jIBM/Zfd/UZBNNIXfLchLNFkYdrpUoCUpk2QS2A9xDvvsiCm+OMYYTRoMi9IXCUzH8
 yCcSgK31p0I/bYQhBryO3E+Prr49UFvbn4S6sgmjN7iFyxE25niRE+MPwZx7lpi48bEZSi1+WxA
 HrN/As5LRS3bzsSCoqgm/z3YqcbhXCOXL4+xoYE6OxVb3oN/ootDxc2qLkZpVrXt4g8G0a5/2YZ
 2qkmfVX899/5SLkFwsvkbCtr0YPjTBcbzvIq0CacMHgALkyBtWWgXc7HEFFbJsV2OWNeO6BWily
 eE03n+V5ewS/sk+Dkx749YoeD85mO0BoetHxetiqzd7IY0/C7d4MuImNsNTrc9ZO3/CM+1pQGG/
 Z55fNL4pjfXlMq1S6Hh16rdg3fJcwkh7/fxsEIijg3gjpDRYXPJOnChz8RqEJy7Lc5qMI=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

Define (pgd|p4d|pud)_leaf(), hard-coding it to "false". Note
that the "#define pud_leaf pud_leaf" was missing before, allowing
architectures to unknowingly overwrite it.

Still use static inline functions (type checking), and while at it, just
use "bool" as a return value.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 include/asm-generic/pgtable-nop4d.h | 2 ++
 include/asm-generic/pgtable-nopmd.h | 3 ++-
 include/asm-generic/pgtable-nopud.h | 2 ++
 3 files changed, 6 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/pgtable-nop4d.h b/include/asm-generic/pgtable-nop4d.h
index 9a912545a7b92..2613d56a63cf3 100644
--- a/include/asm-generic/pgtable-nop4d.h
+++ b/include/asm-generic/pgtable-nop4d.h
@@ -22,6 +22,8 @@ static inline int pgd_none(pgd_t pgd)		{ return 0; }
 static inline int pgd_bad(pgd_t pgd)		{ return 0; }
 static inline int pgd_present(pgd_t pgd)	{ return 1; }
 static inline void pgd_clear(pgd_t *pgd)	{ }
+static inline bool pgd_leaf(pgd_t pgd)		{ return false; }
+#define pgd_leaf pgd_leaf
 
 #define pgd_populate(mm, pgd, p4d)		do { } while (0)
 #define pgd_populate_safe(mm, pgd, p4d)		do { } while (0)
diff --git a/include/asm-generic/pgtable-nopmd.h b/include/asm-generic/pgtable-nopmd.h
index be7f6599d24e0..1dd5b165234be 100644
--- a/include/asm-generic/pgtable-nopmd.h
+++ b/include/asm-generic/pgtable-nopmd.h
@@ -31,7 +31,8 @@ static inline int pud_none(pud_t pud)		{ return 0; }
 static inline int pud_bad(pud_t pud)		{ return 0; }
 static inline int pud_present(pud_t pud)	{ return 1; }
 static inline int pud_user(pud_t pud)		{ return 0; }
-static inline int pud_leaf(pud_t pud)		{ return 0; }
+static inline bool pud_leaf(pud_t pud)		{ return false; }
+#define pud_leaf pud_leaf
 static inline void pud_clear(pud_t *pud)	{ }
 
 #define pud_populate(mm, pmd, pte)		do { } while (0)
diff --git a/include/asm-generic/pgtable-nopud.h b/include/asm-generic/pgtable-nopud.h
index 68df1a06b570c..9e63e4c96f720 100644
--- a/include/asm-generic/pgtable-nopud.h
+++ b/include/asm-generic/pgtable-nopud.h
@@ -29,6 +29,8 @@ static inline int p4d_none(p4d_t p4d)		{ return 0; }
 static inline int p4d_bad(p4d_t p4d)		{ return 0; }
 static inline int p4d_present(p4d_t p4d)	{ return 1; }
 static inline void p4d_clear(p4d_t *p4d)	{ }
+static inline bool p4d_leaf(p4d_t p4d)		{ return false; }
+#define p4d_leaf p4d_leaf
 
 #define p4d_populate(mm, p4d, pud)		do { } while (0)
 #define p4d_populate_safe(mm, p4d, pud)		do { } while (0)

-- 
2.43.0

