Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144126;
	b=ztB2vObqUs02ifAAmIU0/uve941ISk/JYe8LFfdnG+bnZ3iSbRj+2rlSGJtKETkKszoY
	 AMBMuQL0eIdZmsCNTIeYMkwlxGKYGSpSDOiBgaTdmgmupQwOy+7aN5SF6JervmCzIJkKe
	 OSRDSN0DR3kqXyVqd5908s18E5Kwlgj0WkDe60+JPxxPGOGY29td5qj0tuwRaycZstS5h
	 aijgb04kP0iygYyrSBaQ1KQTDAD6T0SLxXKTITbrvMgeQzM3hEGrA6dPy7ImA+FJC93Lo
	 3TW12sA0FHQDSBCqpid4S7n86CMB12OVzIqlJeL7QAG/264dhQ6MgMKEHXYm0ttqA1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144126;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Cwzu/p8QS20MybeNb64ffVBqO/0YWBuMLg9vMV1ftJ4=;
	b=eYSZ0glwNfiwxtH6aN2UH10fBMvEOauXZsG6m2n8enph5l02FWVw3KIk59p4Jbpem30U
	 hBHC9HiU3CfGhot109NE/sXGLzpcbMajm0Vq7z5WSO3yDXcXoxPbvWgINV/Djae+rJuNk
	 yKmDpl+pxGBb8oF8Ur6Ukkn3H+Ca8hGO51jvkaQdolC73WfTMtZHU+o1Q5aTKef1zCMFf
	 fBi0r+L9BPA9jroEB2zLggNux0+yRV+VL/X6Wu9fYIR8rFu4/jyVZ+Wz/srXU1QVIhCWJ
	 C103se02uUDFJpAyb5fRlmgR+2UUUtUPjF2qc6r6IW3kN5uZ2d5V7eXaMcjRB0QniWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY3C2e3+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA3D5606A327;
	Thu, 24 Dec 2026 20:28:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PY3C2e3+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 064E51F000DC;
	Thu, 24 Dec 2026 20:28:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144126;
	bh=Cwzu/p8QS20MybeNb64ffVBqO/0YWBuMLg9vMV1ftJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PY3C2e3+qwSSwgbyvUl4K3LVcZkOjFQSUDsX6Jm5UosJGmWuJYd4wJmGGx2AY66MY
	 N3j/Kd4q5wMCpIHo92c13ln8XflD4/fOLtakmbw/XHtJ41d8+Dd8dWxQRUhZRc4AI3
	 dUX7odtfY7YMqXZpiAXFyH178ixCOWKh1d5k0jnfYKNm/xFLi1s8B/6fiA33p6Z2Vx
	 87oNDKoKFUZKnQU6UtAp5tAr8e2sl/aEPEwjzDWtKzQC5ZGfvQ6UyR1CVVrOtF6LSV
	 RBeoo9F7RY28VPkru1QPIBm5d0cGDFnrH36gPpuVDMI9qwaegsF2hzlIiggJVXFw3z
	 4cKSHXhQShEnA==
From: Pasha Tatashin <tatashin@kernel.org>
To: akpm@linux-foundation.org,
	arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	david@kernel.org,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: baoquan.he@linux.dev,
	catalin.marinas@arm.com,
	graf@amazon.com,
	hpa@zytor.com,
	liam@infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev,
	mhocko@suse.com,
	msalter@redhat.com,
	nivedita@alum.mit.edu,
	vbabka@kernel.org
Subject: [PATCH v1 2/7] kho: account restored vmalloc pages in NR_VMALLOC
Date: Thu, 24 Dec 2026 15:28:34 -0500
Message-ID: <20261224202839.438231-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Restoring a vmalloc area bypasses the allocator that charges
NR_VMALLOC. VmallocUsed therefore omits the restored pages. When
vfree() eventually subtracts them, the counter stays too low even after
the area is gone.

Charge the pages after the mapping succeeds and before publishing the
vm_struct. This leaves the failure paths with no charge to undo.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index f185cf24f7d9..282821eab729 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -27,9 +27,11 @@
 #include <linux/list.h>
 #include <linux/memblock.h>
 #include <linux/page-isolation.h>
+#include <linux/sched.h>
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
+#include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
 
@@ -1561,6 +1563,12 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 	if (err)
 		goto err_free_vm_area;
 
+	/* Balance vm_area_free_pages() when the restored mapping is freed. */
+	for (unsigned long i = 0; i < total_pages; i++) {
+		mod_lruvec_page_state(pages[i], NR_VMALLOC, 1);
+		cond_resched();
+	}
+
 	area->nr_pages = total_pages;
 	area->pages = pages;
 
