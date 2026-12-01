Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144857;
	b=OTIjfXfQskbtRC+/9E04PMPj4qPwLDZpjdZy28O4gcIjpEL+d8fj6y1/K4EwKzNR0AJH
	 RoNeCW5I87QRMybdQvR30trNn4AO/nUTIQpNyUJSKwfBmg6nQnGeMvxlSnXobBV9GSXbf
	 8DiLC/3hMDt/J7mhDJldBB4Gf2YpiovjGqUuGmniWgY2wUnGbie7rs0Ss/4W3AkXdRSuC
	 /gS4sPFiePYNXPd/slxBgNk+HLHiJI+qtj5t6WMfft1waJtkpKbKHRs/DvlvyRwWIt2yD
	 IMcUgenrbFZjYvje7K+3r90VuHxSUGLChyqeLt5vPc99NEJ5w12TkPOOe8g+Ih8vTvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144857;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=YVjICWaPTbdZcCP1RVjiM8tS8qUEqHkDgeo8/9ZjbYE=;
	b=uvZEftkUQaqIAYYxzLJwAW/iZAY5omwJUHAhsMU1Q9eKWjEURYj74lcq42WApZBaU9Ml
	 zXiU7OK2dBOLA7Q8PHgClMv9s9P0gd1ANFdP9Yi2SpNP9/5Osz5Kvj8HprwYCvpN4zGui
	 OEIQVMHB8MBXPnbqkUabclFoPaOuy1m+/QR+h1vFjE6NZStdetFKA2KJRgZNEz9FmP8h9
	 CK/8iJLeK/6EoZ9dHNdOB6P5rNkP7RXx0F8/PQ6hMvEpS9tFDqfRyEsGSCi3Sb9xAhOfk
	 Y+S2/0CaD3EpRQ9ImN8QkKVd9DS8phe1XOJtl4GcQTZRzPF1qxVO2rY4hMgkQPg2I1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrI8uxSV;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 30888606A332;
	Tue,  1 Dec 2026 17:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30888606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=hrI8uxSV
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id A773E339;
	Tue,  1 Dec 2026 09:07:33 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 2A7E53F7D8;
	Tue,  1 Dec 2026 09:07:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144856; bh=30sEdWEuXr/m5Tcg9PrTsykxnwOkMwsGhrnP0b7pPWU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=hrI8uxSVfad6W+Q/sqgbFNvM7N33y7HaEBnDSuLuFobUil68EbZr6Gel2+T6fPjpj
	 3sZLNUvsgQ1+Xk4RMkoBWAg6CMymV3AHFwQ+k1yPLP9xNllTnm7lQqvT2d4+vxU56f
	 mpyyZ9fi1REtX21aAvOHUIkcHBU+FoR0yChyKBHQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:04 +0000
Subject: [PATCH v4 02/20] ARM: mm: make nommu pgd_t a scalar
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
Message-Id: <20261201-dummy_ptxp3-v4-2-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1232; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=sgeRHLQR54d+XN0vWgpHxU5D0a/iE3Ad4JPjWWBz8Zk=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv67VSzBvfyBnza0yutGXQH52osl8BD4pcGDu
 T8dFULZ5HWJAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+uwAKCRBt1cPRWsUx
 M4r9DAC7I/gnF17LHlIcXsdQbMOD22DN9P4IMd9t6zepa55hHrPjTrLdx13yNgQXztrQR/M56ql
 9idq6kL1H39fvP3EY/Q39rc1AlZEkH1Nut8zJobhfBrwLTK04HeJoXIJq3HHRo0AWG1Mh45KmcZ
 hf7u3u0J/+wvKxBBjSmzQQ42uEAj/tgvewMKIebg2zAf4gqaYb0Bzc8ufInjlFVTj7bTdWHzSjt
 eYYh9RSzlGRfVm7n289mv59vKmPkc5FIxWDhc1qPA9Z3W8r86RzQ5ggHsL+vuWhSAyVj17GcFx0
 a5bkzgoBR9JJ7a+N8Whd2tKdv3jOwg+njV2jiiI0ovRyIRkiOZHDwuj2fmLZ2laQF+m5qwdgWP+
 7neAVfqT3SCcvHfp8OJ3/mhnXbyGSpcq5SKveySmxxKxZYwC5rm8cyE29iXCswnttslJBTbaGP4
 Lti8vjnHJqdz2h7RHa3PtnnZv/RnbbtDA6+m3hkOApOpsW55iH3qFYntPCPMbO+lYaKws=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't be
an array.

There is no need to match the actual arm page tables, because with nommu
there are no page tables. It's all just in place to make the compiler
happy. Making it a scalar will make the compiler happy.

So let's just use an unsigned long.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/page-nommu.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/arch/arm/include/asm/page-nommu.h b/arch/arm/include/asm/page-nommu.h
index e74415c959bea..88659b38e2364 100644
--- a/arch/arm/include/asm/page-nommu.h
+++ b/arch/arm/include/asm/page-nommu.h
@@ -18,12 +18,12 @@
  */
 typedef unsigned long pte_t;
 typedef unsigned long pmd_t;
-typedef unsigned long pgd_t[2];
+typedef unsigned long pgd_t;
 typedef unsigned long pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+#define pgd_val(x)      (x)
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0

