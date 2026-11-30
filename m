Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059302;
	b=f1hn7IH4RfCxWl2CqVgis6BZLBa1H176a1tiYWN+ClKthBUbeIE9Ai9aHuFdvW5qZkb4
	 Au/1OaJBNyQ+CxjLMDf/S3eQB+TLQygRdS6La35r0x+KoEpQiLbqzGShTZu20Y3h/lHz6
	 6zTPpQa+OgsigelnDRnbzgTBPMBSNft8qZsGlWlg+EFnovyvUnGG5d+1aWsupq+jjS7wr
	 hVEjj+VyVxOpugUamNbRKcN1Iv5yvKxV808kg3OJG3o6QoX9hIdsBUxLQU4v6jRolEar+
	 bV7vUFyaYNz0kmpNaPmETaO9ZxeenYyQuq0Hb6g+iVyEPxqHls7eczE+KIsMUwIAgGA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=61mOQB/NPnyS6WFT1v6qj3vnbL64UK7nj4+n5n9dFHw=;
	b=Y4STejjnzbSGkmKZhh+3p5wDS9Unwl9iZqUqufBNhpTLzU1KpGcWzrUO2RxQ38cFnB+W
	 HA4abgseej56co5/mbAvEZSMHjly76hQ2g5rE8QJkrVNH/uAMjevY7WRl2tGCq2ZeYZ2D
	 noS6Wh36RK9OMmAq9JHnmc/76tAeqCa72eW1nlmNqLebZOb7DoIGv/nGG38+4rE4GjIBZ
	 WDFRwb0A+FYLgUbiLhvv86l1KSiI/FKKHTZP4ZdHIp3AQTlKFAuZTzNaYq16Tt709pCip
	 QhOJq9dSj7VEyl3KKpbqtl16hPRwpMc04smGKuyAhv0orQLvQlOcC+i1H7bfFkwusCg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b="GDs/Jw97";
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 7789C606A32A;
	Mon, 30 Nov 2026 17:21:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7789C606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=GDs/Jw97
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id F07FC1650;
	Mon, 30 Nov 2026 09:21:38 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 42DF93F86F;
	Mon, 30 Nov 2026 09:21:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059301; bh=fSF1q0uZ2D6D7eSotmHP8T3BZdnaiPG7UdplRIp/5/4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=GDs/Jw97DkdnbttRBYVdKEPTPTuyEOyZXKsOLSkQ8hZNLchKaxiBuVJunCUnyfOBS
	 5z/qAgaJANdj8RuJyX1gyI1wkJ/GFuf/ZFocezPIde1v2ULvYHR/cd+HJ17L3qXb4r
	 mmFVt/T1XbrYgM+1Z+cKzPEGLc2Kf40mk6EtPGlc=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:48 +0000
Subject: [PATCH v3 15/20] openrisc/pgtable: drop __pmd_offset()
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
Message-Id: <20261130-dummy_ptxp3-v3-15-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=883; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=HHmjFCiPkfuAa6Yg+gCAN1VqpmgkbnXOKSW8+pCvqDs=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/8iVeYRCsr+O/9YzqEocIGTfL8hto+llvP8
 IEBiFxOq8CJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v/AAKCRBt1cPRWsUx
 M2R8C/9fANGJDcy9GTs03fTjfoQPsvzrzBE7UJxpaEWeDtRVHnpzwzanJYiJ97HDfJ171EZ4ApN
 9Hmbma9OER3CO21xFLLHaWZ8fYqBJibPngMwAdLDygAY6F/7aIBXHLr9XI5YP1bK8iVe0NSK6wl
 5dHS1uSg324TIfmO5UFKU0br1/UmmU1ppMb6A6sK2Ca2ZtMAI1GZ+AxrcS3Ym+59H3U5v7fUByE
 rKPd/SxCZ2gIDg5n1Nb8wjOwdAN/hJpekUbDI8HHh6+ClYlCVZS3kN11+CH2VA5piW2V0c3GDlx
 sy31R3NJjGjBKFdNG6nIvUZ3KhArRM73WcsRS6PAeFsE4VAfO/7tJUwZyAGoBdsmcvD1DzflBTf
 fqPfxsJv1v6rqaIXlI7pd83yErlhYDc2LxzvXqM0SWp0r1/X6psP2dcmTtGcdTsJRXG7jlsB7Vp
 cQTyiSi6BmGaSdzaGt+m1IORJYu+h+qS1Scb3UL4N7D2iqcTxhuxzLd6kEHh2QRaTCaT0=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

The macro is unused, and will collide with a folded page table helper.
Let's just remove it.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/openrisc/include/asm/pgtable.h | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/arch/openrisc/include/asm/pgtable.h b/arch/openrisc/include/asm/pgtable.h
index 13afcc0bd8631..7fceed641610c 100644
--- a/arch/openrisc/include/asm/pgtable.h
+++ b/arch/openrisc/include/asm/pgtable.h
@@ -331,9 +331,6 @@ static inline unsigned long pmd_page_vaddr(pmd_t pmd)
 	return ((unsigned long) __va(pmd_val(pmd) & PAGE_MASK));
 }
 
-#define __pmd_offset(address) \
-	(((address) >> PMD_SHIFT) & (PTRS_PER_PMD-1))
-
 #define PFN_PTE_SHIFT		PAGE_SHIFT
 #define pte_pfn(x)		((unsigned long)(((x).pte)) >> PAGE_SHIFT)
 #define pfn_pte(pfn, prot)  __pte((((pfn) << PAGE_SHIFT)) | pgprot_val(prot))

-- 
2.43.0

