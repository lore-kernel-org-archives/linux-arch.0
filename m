Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796144864;
	b=zs7co9htTTIsH8LYmjby4IVP2n61DVPbaqMA048yyup/UU1OUbeGco4MNd6rXz8Ql7Z5
	 LN+Pggl6Rtu+nXimPmVJKnQmYdqutaNkie/MDWyqgpx3VTNa4EBGskjFpu0BS2fG95alx
	 hX2iFMpfNHgp+Ii4D+5jwqDYW9yw3VAlInTSbi8q6c+YaN9sq/arRUewrzZceAfhIqmLO
	 eTInQb2S5CVbeR0LlqKm8ye3se9kkZPBHWrfbM1koBqnjOXvz1UPd/BaZnahD+NARbdZS
	 EFQZFuCR23HSOVTnl6GviJfXH/Nv+eIvVDsun+jkJXyavCqLtPu40OGKXL9lD5gpVSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796144864;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=kbvcLQIwqX8NraqrJfTTSf/IOGnWzkBhy2HtBnE/MR4=;
	b=2DgW7BQTFo4AHPQzelP/oSzWGXVhsKJ7oyjtkXJ9ed/yE9fQsizWLOd41ALO5S3/C6us
	 6YsG1FDU2dnyKP40xtIoslnMP3PtaL/y3nlVUy3mp/ApziwDjuyn6v7hfW1vYU3vKsImt
	 CN6pIn7kSB/c+EENYacTuvgwE/jUmUnYZu653QE+/P88TdKnyDmLHSsJADeST8DmDqKhf
	 n+YDEcQZGlSnXplOdrGuSPRD4Lx3w0yVIh5+6ICICwbK+8OBRFreusD/JwUFyCVbVAR0T
	 BCJ9X9rfNSQBvKbK6oJWmtej9ao3kCQVijYvHb0XpV+AsTuWV2fJlU/CGmkcvcYOEfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e51Hj+oE;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id B73EB606A32A;
	Tue,  1 Dec 2026 17:07:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B73EB606A32A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=e51Hj+oE
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 4C28C176B;
	Tue,  1 Dec 2026 09:07:40 -0800 (PST)
Received: from e129823.arm.com (e129823.arm.com [10.2.213.3])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id C255A3F7D8;
	Tue,  1 Dec 2026 09:07:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1796144863; bh=IYGqOn3OiEMxFvpBXeKQLmIAqTqOahLLaWmn0aBqsi4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=e51Hj+oEkel7rLIKrHlbADouCqNDuPM7kwHp0WcO4DuNCElsOXvVyqx4zrfO/PJdD
	 tPyfV0lr7XfZqZyUkVXN285D3wN5nEEQckr26iFCyz0L3xYr9QG8KBFOO7ykNa6D33
	 2+C/GtbpF7kZXGyPWwH/nJ4gRg5YhqF0CfXPHIgQ=
From: Yeoreum Yun <yeoreum.yun@arm.com>
Date: Tue, 01 Dec 2026 17:07:05 +0000
Subject: [PATCH v4 03/20] ARM: mm: make 2-level pgd_t a scalar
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
Message-Id: <20261201-dummy_ptxp3-v4-3-9dec1da6a49a@arm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2160; i=yeoreum.yun@arm.com;
 h=from:subject:message-id; bh=TDyymnvxBqGCZZmuf68K/ZNQJu4ir0J6P79PImY+MI8=;
 b=owEB7QES/pANAwAKAW3Vw9FaxTEzAcsmYgBrDv67QI8huX55uTaG9i75oKloBJrJXhB4REyIo
 tmuABaTzn2JAbMEAAEKAB0WIQQtg+CS3QUzuFh1pJ1t1cPRWsUxMwUCaw7+uwAKCRBt1cPRWsUx
 M+QJDACtKx7LiYujV+NTUA4yGGe+DOFmmxJHQJPLNhGTqwpqp+vzXdzgv1MSXrI12ERVDLNy7iG
 UA5P06HUuFyIwZv0ZGw1rFvsJBpGemP2+vfe4mEHhB4rksoc7knUxn6YOG7IwYglSOlsYQCwOSV
 91qbpwYIj8sAQF/bstddkLOZ82AskMTjhM9GlONadvuU+QbSuxT5pv5sLGhR4JeZt9TvuHocI2+
 IEmVEAUA+/hwHENMVSrx2ZxCe/qR6Iy+1+NsNVUNpENUNfS1gXXyGSW6ASe21Sb3t0My5NeyxFa
 swidFleRd7S+YV+9kTvbj3fOYnorneX6rYylbFUZxhJzRHk7piDwrH5J+GTDZl2neX4SnMktPq3
 Uh58xHRfXDdcqcsOnQ3Vzo7tZRgFt2RO5qN5gxNBz4QwdcJIhVb04YzuL2j8BW4vjx77YtW0Usp
 8IIU9BzjsWMYjoX5L5XCKVYRXwd6L6KucER6XOQ8OA6WXReZzVKXFR6gNaBigNl27zF/w=
X-Developer-Key: i=yeoreum.yun@arm.com; a=openpgp;
 fpr=2D83E092DD0533B85875A49D6DD5C3D15AC53133

From: "David Hildenbrand (Arm)" <david@kernel.org>

As pgd_t is returned from a function like pgdp_get(), pgd_t shouldn't
be an array.

So, just use a u64, and extract the right 32bit value in pgd_val().

Leave the STRICT_MM_TYPECHECKS case alone for now.

As an alternative, the STRICT_MM_TYPECHECKS approach could be used here
as well, but using a u64 looks conceptually cleaner, even though
pgd_val() gets a bit more involved.

Link: [1] https://lore.kernel.org/all/0019d675-ce3d-4a5c-89ed-f126c45145c9@kernel.org/
Tested-by: Muhammad Usama Anjum <usama.anjum@arm.com>
Signed-off-by: David Hildenbrand (Arm) <david@kernel.org>
---
 arch/arm/include/asm/pgtable-2level-types.h | 20 +++++++++++++++++---
 1 file changed, 17 insertions(+), 3 deletions(-)

diff --git a/arch/arm/include/asm/pgtable-2level-types.h b/arch/arm/include/asm/pgtable-2level-types.h
index 650e793f41429..805044ea315b7 100644
--- a/arch/arm/include/asm/pgtable-2level-types.h
+++ b/arch/arm/include/asm/pgtable-2level-types.h
@@ -25,7 +25,7 @@ typedef struct { pteval_t pgprot; } pgprot_t;
 
 #define pte_val(x)      ((x).pte)
 #define pmd_val(x)      ((x).pmd)
-#define pgd_val(x)	((x).pgd[0])
+#define pgd_val(x)      ((x).pgd[0])
 #define pgprot_val(x)   ((x).pgprot)
 
 #define __pte(x)        ((pte_t) { (x) } )
@@ -36,14 +36,28 @@ typedef struct { pteval_t pgprot; } pgprot_t;
 /*
  * .. while these make it easier on the compiler
  */
+typedef u64 pgdval_t;
+
 typedef pteval_t pte_t;
 typedef pmdval_t pmd_t;
-typedef pmdval_t pgd_t[2];
+typedef pgdval_t pgd_t;
 typedef pteval_t pgprot_t;
 
 #define pte_val(x)      (x)
 #define pmd_val(x)      (x)
-#define pgd_val(x)	((x)[0])
+
+static inline pmdval_t pgd_val(pgd_t pgd)
+{
+	/*
+	 * A PGD entry actually corresponds to two PMD entries in the PMD table.
+	 * Both PMD entries point to PTE tables residing in the same physical page,
+	 * but at different offsets. See include/asm/pgtable-2level.h for details.
+	 *
+	 * Historically, pgd_val() has returned the lower of the two PMD entries.
+	 */
+	return (*(pmdval_t (*)[2])&pgd)[0];
+}
+
 #define pgprot_val(x)   (x)
 
 #define __pte(x)        (x)

-- 
2.43.0

