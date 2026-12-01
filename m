Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144877;
	b=Fzp/weTifEGXaujRNTcU2OzxfyyYXrd7EeVm3xYUTtFsP3HCt6sK3DQySdHt2EiNXnMg
	 M/vd93CbKYptBeJmRJLucZoEK1mhtAhnw25BhOf9qWEE9zGa8A02H2Pjrup3pj+O8yCjz
	 mwTzYgx7G9SygGiTyzcTz+85xlcA8Eou9EmjZ7Pg7vm1JX3g1GGuG/adAUxBOlclEP1Ga
	 Spe4IwY16S2ATjB8EKA+XP5jss/kP+F8CAMVgw/qHqZg1lfS6M5Gam5Upj1aqLpX2GT4Z
	 vt5DzwixqOVDzqIEAkCezHn5IEeVSU/kl4x2+I436hkD/ClVRyBj+NVVq31yNmWi7AQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144877;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=NFwF/jtRAMTq1auJhPypj1Ccss4bZAvagBNmgH9FGpU=;
	b=jzgmJTodRCeAKmpez0lPQm4rVkEnkymGAToT9xkCO8I53FiE9KViUokFRcbWkLFbS/b+
	 R7pkGW+IcWhk89aib7EysMPGkfnBAgWFHZdrWCdQdKqDNLvhr/WEeUFr5IILh6rMtEpi7
	 uwngItYjWmsWQGNlSn+9HakdrDHteLaL9NpwkthcG9hloDKJHR975pIi3q38ELvuk7nH2
	 RSwMsJOlOH1eObWoZIyc3l7QPKSwG84bUUCOn20SD3T2fdwLPFlncGEg3/8PG3CIok6D+
	 63c3RJ0JAIAl6iIGNkeys1H8oPdHubbANBZBk126OeUy47NFlsNYOULxqgoNApbcr/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pHZ9fbtu;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 0F2B1606A32C;
	Tue,  1 Dec 2026 17:07:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2B1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=pHZ9fbtu
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 862CB1A32;
	Tue,  1 Dec 2026 09:07:53 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 09AE43F7D8;
	Tue,  1 Dec 2026 09:07:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144876; bh=0fBMuwHYaINnYx1+J7sj1BmCiwb3jFJ0cTx39rh2yb8=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=pHZ9fbtulFYP09BnensPUWjK+GSOlPOhqm/fLYhRyvtZqk/VTGrWmkmuKVJU0w8e1
	 74M2NtqU1PcFo+r37GvmY/tbKvQEolR4xvIwWWalYRqNfnTLuWAdVXOZa8FpqadXK3
	 R5EDGAS14ecHuGOo2I3zoBpScmAqrI5TFsQOjg6A=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:07 +0000
Subject: [PATCH v4 05/20] LoongArch: mm: define pud_leaf() only when PUD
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
Message-Id: <20261201-dummy_ptxp3-v4-5-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1136; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=k72D0Ya4a1Y8njty2cEYY3pJSS8gc1HQypTtr+hLqrY=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68fBRPRz2sNagZJG3fzWXCi6kVZH2tcP3eW
 k1CP5jwYiuJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M7XUC/9QSRzL44mqhWsELwi9Xv1AMfqPZKU/SVbDfQxE9661+Fe0eZdcTyuHrEl+NHsDOau7hhY
 qg6YMh6Y4d1rzBjvDxp+8u5/jmjhtLzXN74bXTQkKLC6r6Yb9fLpKCptzDGu8427+A9K7UzxKDp
 fQP5vgf1atisXMLQW9DXDDednbHPAzhzvKGup7S0iBguM6HqpMpNkJXvhfdGdv+DUq62mO5tNmH
 0OSrACiRhccZp/KHNYyUPmt4vfayq21ravhQUADo3fdZPc0rMv8PUdeiBlaHNazhuiXmvHE8vsv
 yYldLkUIk00OpA7VXWMB6+hd0cqP5B8PaVzMgSNEwhe2R925hHM/ANxZhdFw672qD2X+uwhPegR
 b8K3KZg46Dwgt76SAu2/mOIAnFq24lz/yy0tqHRDr4/IXPSbZ1uwQ6hRtYiPHh4dnI7SvdAmOD/
 SXSFwNzRAEaMFbBLWWiDa8Lxu5fmARRQa3qjvnYOKgZO1P4/8HVpn8KBFUhxtrIyqme7Q=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

In include/asm-generic/pgtable-nopmd.h, pud_leaf() is hardcoded
to return false as inline function, but it misses the "define pud_leaf
pud_leaf" part.

To prepare for fixing that, define pud_leaf() only when
__PAGETABLE_PMD_FOLDED isn't defined.

Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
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

