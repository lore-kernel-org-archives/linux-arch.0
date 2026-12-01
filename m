Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144884;
	b=xvcAARmanL0V+UC2SjYma9SvWKLipp6PaoTztfzN5CPQOhS5qZPd3ot+4+2i8ojij98Q
	 mcL+rFE226xXlrmbzWxZc9bau3ZsGmFoGKBTEtZaO2Fs5hOSrEgYpeCjsYCXKo/ONkNmM
	 aiKra5QyI/YJatYj1XVrcOcvRG2VLreCGLlmixoQGojGhAvVEU1vB9IYetCoTKxxioIIn
	 NAzqtIf4CLekKrDub6yk7m6q73sqKuy+nxSyUbHO1nLIbe60V+BVGFYI5qLtIxgUyx5/a
	 uz0lXVU+z9RgqbIgrfJ0sfY6SguXjFQqFzY0FO+bGpEEVxpRbxQV1U6A96yNP36Kj1A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144884;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=Ebl72zPYJnv83zT+ROHmd1+UaAlOPlznTwGN4WO+q3E=;
	b=hvFrfob2N6+PCLkmIEGz8H4CUIUxGRQoJCh77luNKJ67n6/yJxkye4PmdWc2EFbieRTk
	 N6EDJCwYwwG45VcyT50MbiYYoGqCTfx4eHa6vegH2W+cbOWK4Hm+d3JwPVxsbELmEtUuL
	 XbjO60CriGtp85Cde/8xsxcVnsR1vHamPlBsTNEYyaI6P745gaIiVc2i772wknrX3f4ov
	 z8ifT1oentM97gBnkNsIJZCWE2OkuezPYHgydDxsM/0amMdEBUzkgU5NVX+lzqGbVxymQ
	 G0FfOaruNR8icFH1EpkdBBZslJ7pCpaZRI842w/GT7Eesw4DjqlM7NL/R3WlyAfVVKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUIH5lz5;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 6E6A9606A31A;
	Tue,  1 Dec 2026 17:08:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6A9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=mUIH5lz5
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 26D8A1A25;
	Tue,  1 Dec 2026 09:08:00 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id A20EC3F7D8;
	Tue,  1 Dec 2026 09:07:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144883; bh=kz4ZXhjUZu9J7WxShRFcv2duyuRCErBDG0WengZMfN4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=mUIH5lz5tkbV05VWx2jA5v8c9ZhWae0Px/skFZAalSNW7/mkhUcxjmHULTuTQ/exM
	 pFYRHUJy08JUcFi/hmGJkUZNDei+g1NK6rx7M2gSKpDdC7Dne2Hfk0gkgS8H9+Q4De
	 Yrh/QnC0yEY0df+cW+zHq4wLMix/19yYf71cMGi4=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:08 +0000
Subject: [PATCH v4 06/20] MIPS: mm: define pud_leaf() only when PUD exists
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
Message-Id: <20261201-dummy_ptxp3-v4-6-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1103; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=JkzSTe3Wy439uNFBDxLZI0rDydAfYFsUV7B9bYqv4oI=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68rn2Gv3Lb2XUa3/k74W74kEQK5IXxywmzB
 y5AhxapiraJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M6qzC/9cwOG/6/EGVlsMF5Wf4QMiwqWFqzC1Oo517AbmcOhcFjV6I3YdppwBi2umrhPwsSixIan
 h5U//fFn+7tiWGzgQZRPXcdRd5y494FjcoS5w0jnfrgrSMOGrazOTdKHgLcuvyMrgyLdUyfvNd4
 hbJX+L1y4Yk4hLHeFhscFPnu3YkCrUCd9PxM5Xzfn8VMGwAKnt+NXLh96NWo62ZBDGnG0y+k2Iv
 gJOC7heA8PmSC68SowScggqjY75+xE0v/lrMP3QiL5KJLU57shQzeZ7W3a1s1LzC8J+3atBwILN
 chB9uaD3jqVRqPngfOwx+rw7jrdee+sqQS71l03yd5IqKjxFwRx0lLmjClGYiE12MvRkuQzYT4D
 jTp1Bd+MTSf3w7Q7o82SNo1SK2l9Av4TZ0CpO5DYZ0nOIO5ggNo9Imls7pTzkxm9QfNEam7eNXx
 iapHtUM0j+afV96WFjmafqOSkrK5b1zzgONFPquSEnLlXh3Xy/5Jev65FNZBPlzC1DIMc=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
to return false as inline function, but it misses the "define pud_leaf
pud_leaf" part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/mips/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/mips/include/asm/pgtable.h b/arch/mips/include/asm/pgtable.h
index fa7b935f947ca..151f4d15bd12b 100644
--- a/arch/mips/include/asm/pgtable.h
+++ b/arch/mips/include/asm/pgtable.h
@@ -745,8 +745,10 @@ static inline pmd_t pmdp_huge_get_and_clear(struct mm_struct *mm,
 
 #ifdef _PAGE_HUGE
 #define pmd_leaf(pmd)	((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)	((pud_val(pud) & _PAGE_HUGE) != 0)
 #endif
+#endif
 
 #define gup_fast_permitted(start, end)	(!cpu_has_dc_aliases)
 

-- 
2.43.0

