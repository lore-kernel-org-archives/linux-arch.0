Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144871;
	b=m15ozwUH3oe49PmQ2E4V0R5SUH+poALJmZ1rgqeo7zkCLliuRAWiI3uUPBaG7cyMWNop
	 fql0SIX55fiZX200vCqX/Evw8mtjXQIM1ANR6w7t07JJfrsJ3+7xO/qzAJb75jZPxugBk
	 KAsQaIqrJyNqF1z8QkH4XHky0KgP8kOP/ZnTBGUUI0/um+gRyaxH2oe2mGFL/BJWgT1R2
	 yILFwte1IRPvjveJJfXD71zlnTex+rXnEGggYnDqpnYVwmFxZfOkEg2ej4IqZX7DgbFFQ
	 x/c+NXdyVvmHS+TRUf38jxvDxbACYpiF+E7m98Be06kxzJYAQ+fzLzjkse4KRsmoM3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144871;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=GYIhG4qXbhiNNTUHCEPlQlNzjD2IIOu2VXVhd75pLJU=;
	b=q28ZLOa6697cfNiKW1537hYh2GMXTdkiUKCdWAkhU50j2dWkMGI+9t51RzFw1X9PqmCV
	 xjhsMwvmrU7rMw7zNO/jt+yWyC3Y0KbaE2yrAwC/H5CLFSRQJ+lMnOiOFp6j61teiu4iT
	 YYT7KVEc/Dlp08QSNz7n3q1ex/ePPFMORT2pQEFdpcqrSQV6CYOUhxz29LSldmnRBhAAx
	 XHcZ8Z3JH4c5UFabf2o/hacBOb8gy6kSsjrtB09F07dV93uX7uu37TquAyHJNmXmhaUlK
	 sX68aWBdmlbI+SAZ2A5qxMMlLxCsR2Iq+CaFNkVh+GzgKlN3YZ/0pOI6e3lWGORm7OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jKbylz3T;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 833A2606A337;
	Tue,  1 Dec 2026 17:07:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 833A2606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=jKbylz3T
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id E290A1A2D;
	Tue,  1 Dec 2026 09:07:46 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 667A03F7D8;
	Tue,  1 Dec 2026 09:07:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144869; bh=0g6eQ/StGyI2KDkDWO6IlvIfnP8UrVS8sx1teq53cmw=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=jKbylz3T0QKem3jHDRvts5aX4KS9PN/05UoBbn768pSXVMloAHG1II6elz9yLD8IS
	 3d04Jm8/7gXb5a0hZ+8pUkAG2rCmvwm3wjPOCHJ0TahSJ/AmudYaTO9pkOQiLKZzM/
	 Ze0Sl36LOcwuAYJxGM+OSl23X5+BBUAtFVxerXsA=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:06 +0000
Subject: [PATCH v4 04/20] ARM: mm: remove custom pgdp_get()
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
Message-Id: <20261201-dummy_ptxp3-v4-4-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=934; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sMJM1JPs1rT7voiWe3yxYnbDaRCrKkVFCHxzTGaUF3w=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv68WOxhv8XnKiv/WuGP0WZKEdWcgTSrTcyeP
 qG8LQR4VTyJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+vAAKCRBt1cPRWsUx
 M5zJDACqNlLVlzti2LWX+MIqkPZlQDpl4TOHUg8ZcfeHiyVipLrvjdyADb2wc5dtumy6Xc6bwEn
 DIWh3oj6+N0ZyH88g7vOCEKD46aNkPyHRbOlNMufvkEJDP7jt47HCZrOoAuWDIRObgraCI3D42G
 lQAdAmGxIU+oytLGson1D1M/Jm07pp4dGDPKD07OyhB88OFbl/LUyTTYsS7O3z7cDE2V+kfIfgr
 cWskJSUnYFXwguF6lRXo6ao1tS9DS7tRwKla8OAnOL3voTRC+KtjR5LypdNCkRUj2Ocu6W9V0s8
 iND1d0jXyB1+t7W5iiMEB7ghE/veBqPgeRJ+/6wiZ1eimHrTXqXP8CaP+1iVPbOW26ydEBfAf+F
 71lyZrPyWqitprdKoTp6HsLRtyaByU2Sy6gwdhy3WSemar9nJPWcmqCF1k3gALpYCxGLi4Co0QM
 xOqYXCMVEw/COzr5W4uiAYZwDHoMdygLN43wLjB7JaX71ByaeuWC1iRUAHMrWNwX67XLY=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

Now that pgd_t is no longer an array, rely on the common
code pgdp_get(), which is a static inline function that returns pgd_t.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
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

