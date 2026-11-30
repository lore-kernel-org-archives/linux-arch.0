Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796059211;
	b=HEfltRcBn5GOsGCl7Vcv5Ik6PTILEHp1zKWAYjpMuXLIbRXX8YNcTq1dRJIPWvfrgkya
	 QSe1xMwShn36h7Tva38u2re62nl71inf3rrAq5pMlrJifZ2UCF4AIpGe4cCpqVTdfw+MQ
	 RDTym2dakX0UxfFYQMhhw3ufgBRxHenXnOLcArzcSFCFaE74ziZxFU79fAtNFmQZe/UTm
	 KRxyzAJyp0EksWbctRXEIY7lTtHG4O/kKHX/g8YCmTMTZN05BGAOJwlTjP+HBWIZBT+GU
	 iiIGsTukOvC9F7pcVnUtwAzwEAOJLk+Hw34dg0Cw1KcE6zlGoitk/xGBUxnl8g7IKtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796059211;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=OIY1t0oPGMjY8wdeN25SmhCvTiQ+irrDhx4HcT07Fl8=;
	b=FpOAwjTAJ3s/AYckHDoHAeigPKAdkVCdELGfdg4i3CI3y4jwxA2CaxGkCNcYxMIkT/s5
	 JjqYe++aQdqadV1KKURmsZwVdwQHiS+jolE7GPpQCETP3x19yjK028R0pFRE+oraB03hN
	 GfAr9QJFOGke0Wu7GTK4FlhIpZV+4+d2ENIDNVSBh8KM9hNARuj8+ICgWJvhQTu50eICU
	 Wp0I/MsYOQGf/u0MImPPwKC3XXHu7PPmtlrh7sy3SlTWVHHI2XoAIy9mkzc9F/SyaBgay
	 lvldzEpMPzmF7BUyGe0NaM8YTKhEuOpLQmzim7yRHW295Ouz6PmH72rYhA9aUZZmoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BNRHqoGJ;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B1922606A680;
	Mon, 30 Nov 2026 17:20:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B1922606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=BNRHqoGJ
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 48C341655;
	Mon, 30 Nov 2026 09:20:07 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id DDA623F86F;
	Mon, 30 Nov 2026 09:20:01 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796059209; bh=kV7fmntEBngzWjlRtt0fXgbabk4vgoYlOIhmmgX++kY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=BNRHqoGJ8eeCogRSmkhXrM4BVpZaAK9ieH9kq/YWSsdzo2uu5d5QPn1N/NHWEoGm4
	 pbk4pOmUdDeirvwrYfejgn1R9siheZYYi1vS73bLBDBOj8QmoweAuin+0WTvI5hiI1
	 sRrQns+7FpIN59UGMd82fQuyGm3k2mJFn9CEwEkM=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Mon, 30 Nov 2026 17:18:38 +0000
Subject: [PATCH v3 05/20] LoongArch: mm: define pud_leaf() only when PUD
 exists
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
Message-Id: <20261130-dummy_ptxp3-v3-5-456081a8ed0e@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=993; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=u7CkBygp3t9kTReuMDaCmZH0s2byLy+RqHAVuQrH24I=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDa/3cmZC7Dgk+09w1+LspIYSW8om9eXprgaIa
 UdngVxUfN+JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw2v9wAKCRBt1cPRWsUx
 M/TvC/4pgHqQy8d660U0D1Ijvvo8RZvcP/+4cCzHYHn/fWKXXFS8Kkq3I8ShsZic9mn5xTVrTHJ
 GHrd47XaQyINaju4/xa+Z0plBpAdZrM2XSbqreRfzRQo/KZ1b13xk4TENc6PWQG5doUvu/8nCcb
 AWbr+5O1+G56rr+76QowXl1MDnHYJe8RpRxd6OtZUg0OaWnkvhbwr7tXlqvKdElD3FrcgJgRYpB
 6m/J9c9Myodg7fhwb2XKE6aVHje9G8ZR26vFgMbv7dzCsKByKagBIx71h4Dht1OXh3Kp2R+M+pi
 ZWPsQc9aJu2L8+R3JKlRo5b58EvUqSPzEOefrnPddp5wlf34+utQI5yizOJrWW2BYWwRwoVIuvS
 i97ul4kx5VLXLR+Ym1qdNaitrpE2AM4gCns9Ro+Plpk3gTTlpD/LgoUkOsYfdW6gcx2rJeiideW
 oZTGImDziMiR66kzG1KFvor0Bgl5p4+VqG40MwQCR9/ym1Ww7noS0aw1+6yUYh4cYM2DE=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
to return false as inline function, but it misses the "define pud_leaf
pud_leaf" part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/loongarch/include/asm/pgtable.h | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/arch/loongarch/include/asm/pgtable.h b/arch/loongarch/include/asm/pgtable.h
index f876031351319..9a62b87c246de 100644
--- a/arch/loongarch/include/asm/pgtable.h
+++ b/arch/loongarch/include/asm/pgtable.h
@@ -631,7 +631,9 @@ static inline long pmd_protnone(pmd_t pmd)
 #endif /* CONFIG_ARCH_HAS_PTE_PROTNONE */
 
 #define pmd_leaf(pmd)		((pmd_val(pmd) & _PAGE_HUGE) != 0)
+#ifndef __PAGETABLE_PMD_FOLDED
 #define pud_leaf(pud)		((pud_val(pud) & _PAGE_HUGE) != 0)
+#endif
 
 /*
  * We provide our own get_unmapped area to cope with the virtual aliasing

-- 
2.43.0

