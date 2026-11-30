Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059265;
	b=CWX1cw1jAzFas5SM/95+0mkrsKFIiC1fnxnc8Nveox48napZm5iQ7f6n7KdUTqimd71f
	 uMiCDvTIAQCKOtuS+vTWpUn2CCbYM90zP3KUfGbaskV/NNAQ3wnAPbPrnmbIAL56B242M
	 iwyOyR/eSQzU5bfrFlkTMCZP8I3m9r06f83FxuJ6XKPeNlGVQLSS7wI4iNXcoQ2LkA/Zb
	 jawWmwMPjL/ws6skwPNLhoBhPHqYaz3jBsNaUZT+OLIrV0qpIro+YK5+rlmO+kSAGhwYq
	 wxeJV6/CNWjqBH0pzooHl+F8QA/iPXKy4/FXiIFgFmGgB/M3T/yMJxkzteB8qjsPxgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059265;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=+8utG8rE8g8VPv2VDwKQCrGpBoIv6uhLep2ikuzIUKI=;
	b=psqzWTr3S+Mwa91OSLVxYSmtZYMRcXoacJjmHazaZkc04jR+0Bb3OQ2mx3oLWblWLQym
	 5tMx7BbbPaTObii8+7rHs4xQBGNhze/tXDCiAKUdJDFWt1StXCfuBAh2Fl56fyR83dZce
	 pp+Y5PH8+YOAx0FPIB9e/BTxXwlPQkfNh3awUlM1i1ke3rFypFsEvEb41NAKhuQPKiajX
	 he0hh+OGavdif/RggOPPClNMQrSvMW7H8r675V7JRDK861UNgZ4aQo0/KvfUC5fKKdTfV
	 FE+wjYK726zZCYNgKgVIsqE3IzHaLpvcz63unhpWMPfDUCitiHYUpFL4RVyiVbNE2NQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YSIzyqXU;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id C065F606A31C;
	Mon, 30 Nov 2026 17:21:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C065F606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YSIzyqXU
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 692241595;
	Mon, 30 Nov 2026 09:21:01 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 3C9EE3F86F;
	Mon, 30 Nov 2026 09:20:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059263; bh=v/MnJDmsC2dmjzefmZx5eg7YIplamH7fESN9seIgUIc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=YSIzyqXUhsOtHToX89U+3CcSDw7Ew8VeR00s3BVnD84ntYBDC7zcokFtPXCDfP3t1
	 hP6mYHm1rdsQVnqeXPHsY/lFqsLRNeDFRIygUs+/ttMsTGSSNusWyGnGJXWqhL2ySY
	 AEFm0JhupNPMN/Bv4Gv8Sp8oSjOSUMvSsLoq6uQc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:44 +0000
Subject: [PATCH v3 11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with
 ascend order from PGD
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
Message-Id: <20261130-dummy_ptxp3-v3-11-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1282; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=v/MnJDmsC2dmjzefmZx5eg7YIplamH7fESN9seIgUIc=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/6sE4QPnWJjtEFNEQbhwDpa4n2cBFnzaHpT
 ffS4zHCtHCJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v+gAKCRBt1cPRWsUx
 M5crC/wJsv4nVkT/POKHXSaxPSZWriIN1llHpjy4480AlSscXFUAjkSBP9J8tRy8g1DDmJHleYP
 gsSSyJkYSzd6QOb9ONLEd9czmEWQAiQW9iHDh6hhlC96LUwCnc6YRlfaDlYt1yCC4s1y8c0Qe8n
 PBgOlH3BZ3JEjulMwYjuJrDrhY1RzhLGDdtdqGgHTjrTKmyNE7z2nIqwtkX2uxBtkM5MmIE/g+c
 w9uOa57ZSrB1euIgsHBmQeqY4JbkJ/OC+LcJw3djYeIl+WL96cwwgYBnXf3R4MYqwv7OhFCSrFV
 Y5NMQmN2J3jtYo9/5IfxRvfyBBKkzpHLFlBTlQAAMKP+Si99obvmsGXrh+U3uMh26trsqbA45YG
 KNw88RaMfKampWw/cgMckX673CGKjxHFygHhQVD3Jag7E8j7cjoVv4ragY30qmqgXhycI6eiphM
 0yoO/p3NiuE4cSYoliaGRW0foGrj03PCfkbE10Rbla5ei3hgA4OWyuolTeTs7EGvTX+KY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
from their intended usage.

Intuitively, higher page table levels should have smaller enum values,
but PTE is currently assigned 0.

For consistency and cleanup, reverse the enum value ordering.

Since there is no current user relies on these numbers to be ascending from
PTE->PGD, so it can be changed to be ascending from PGD->PTE, in the
direction of the page table walk.

Reviewed-by: David Hildenbrand (Arm) <david@kernel.org>
Signed-off-by: Yeoreum Yun <yeoreum.yun@arm.com>
---
 include/linux/pgtable.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/pgtable.h b/include/linux/pgtable.h
index 66d369870a740..abe14728d280f 100644
--- a/include/linux/pgtable.h
+++ b/include/linux/pgtable.h
@@ -2312,11 +2312,11 @@ static inline bool arch_has_pfn_modify_check(void)
 typedef unsigned int pgtbl_mod_mask;
 
 enum pgtable_level {
-	PGTABLE_LEVEL_PTE = 0,
-	PGTABLE_LEVEL_PMD,
-	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PGD = 0,
 	PGTABLE_LEVEL_P4D,
-	PGTABLE_LEVEL_PGD,
+	PGTABLE_LEVEL_PUD,
+	PGTABLE_LEVEL_PMD,
+	PGTABLE_LEVEL_PTE,
 };
 
 static inline const char *pgtable_level_to_str(enum pgtable_level level)

-- 
2.43.0

