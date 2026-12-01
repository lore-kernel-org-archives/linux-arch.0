Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144917;
	b=TnQ52XgtL5XNGS00F19panQN85sKXhGkElbbAe1a/YQWcFHkoAaAeh2Huv5QcGvfhBE9
	 cp9QiZRnZdLynPytZu2WrDiKB4zIXXXKIpHpu+x7Mw1Ie/xNQ9yaECo24QlzTyXyGxtHV
	 nxSoFDxYcVwI8p5/7+a4xVDkMKw7qAYdg2m0yT6ajCiWSLq/o+sR/qB6chB/3B3rSQLJV
	 dAT/Wp02Vsfe/zTd0eVzePryBe4DJvW8L3brv0ePwWLUaZ/yjahZuSNGdTeEKtLfbPdPB
	 Fhkizj2LeLsX6vTj09xd/jmJhFi6N9dkdTxLef/SROM/0CkdZenP3ZW/Y+clV7lPsdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144917;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=RriUHNTNili33xDh1zpUckZbW/igmvwMO/XCBnclFlc=;
	b=pU2Ta9vb/VrjLLL5ZwTqYks3oSmRQokXJGFqwv43mMuuKvlXEhlGUbc5uetq43YRhLGK
	 bbDmAyMOGFUM5QpOIpEfuLlHZVckxvNtpQsrcdaP3lfyExd4ndTQQuwwesVm7FMS7fctg
	 hzNPNzWnqfoFM8XL8jYsP8K2C34giyUWcSey5noQRTmjJ0CX8JiVqzTXVyYqA/JK2A9ow
	 K3fNxNO9++vIOKn/gBMpRYIepCB+VtYwO6ARn1l8muOd5Fq2AHErkQ8iFeXTKw+25AwaM
	 E2oWNN2UwCVeCZJPQPVKmLnMG/L1tLI2Z2U5EDOEpR7fPoVZqMpQ5zOFleQzax+uWww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q1utAoGv;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 42A5E606A680;
	Tue,  1 Dec 2026 17:08:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 42A5E606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=q1utAoGv
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id B81471BCA;
	Tue,  1 Dec 2026 09:08:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1F3E03F7D8;
	Tue,  1 Dec 2026 09:08:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144916; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=q1utAoGvb0zKL1m/DkhwW2OVa7X6qsrORzMIW+Xx54i4DLovYrZXcDMhPsy+J3NxI
	 Bm/ug7Jj7IJbhcnxAKKTfZUeO3vKQzWNLNIsJX2X432880AgrzjkccFm1D6OX88LFP
	 nfQrj/919gsJa/CbRz5DXtsL8yhRvuqcMUrTTXr8=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:13 +0000
Subject: [PATCH v4 11/20] mm/pgtable: redefine PGTABLE_LEVEL enum with
 ascending order from PGD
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
Message-Id: <20261201-dummy_ptxp3-v4-11-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1412; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=Hq34e5h3Z40xi4KtnU/jbsIC3frVxnJ2jp996dH0+6M=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv6/630xNxMw4UHioXmFRUztLuQDwH2RtLZQo
 FKdVwssMw2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vwAKCRBt1cPRWsUx
 MzI1C/0S6LEwPadstrB1tIQtFHbegqfDQRE1FsmUy+p9/WuzAHjk1fdPuMSraUVQicvm7S5bxN4
 fmCgBJmgxGr9FnMaVC5WE2nCaaWrWQ/LsIY7LHAWWFn8FY6Ja/q6aPN5PAQvLRqwtW7w1CSSA3D
 AZd9LV5qeC8WuH3ySo3OvqGfALRkfWE8u3IBiIQUbJNnVwuVJXFWBSqdSQVI5ah/szndm5UZgxr
 zvbFdCT28dJ0ua2Eaz0X9xmEXjIQanAIEO5uZDdYcHNulYB0wUYCs+XF1YFSy9rGwL3NbBXCcoo
 WOqU0o7ZxeW94Y+ceymn+W9FjywsfP0xyvNv3AsVx3ADkhofVLPxTZbmSlS6txYNOjhlCRw4mch
 oDc61ib45nRuLiphCohOPJJtoAsLYfJzSm/aguKCxNgcT1yZ8VckSkp2ZmuCZEjCb/ShLIdokAV
 qThbuL81R5SS4GmNMSorQzL+CGCNvw9rfiSEmOFiR9DOJ7xTqTBlbudefqnAYj6bdUEUM=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

The PGTABLE_LEVEL enum values appear to be ordered in the opposite direction
from their intended usage.

Intuitively, higher page table levels should have smaller enum values,
but PTE is currently assigned 0.

For consistency and cleanup, reverse the enum value ordering.

No current user relies on these numbers to be ascending from
PTE->PGD, so they can be changed to be ascending from PGD->PTE, in the
direction of the page table walk.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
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

