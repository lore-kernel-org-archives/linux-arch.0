Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652281;
	b=xy5ZUMj/iJDxbHH96LY1g7havtbZCiFsLT6VAIBMMePfVn1EDB+GXiTMmtMpcjZwLm02
	 FbDcsAEfgSiC1nIi+8ZWpNLXbJUTmW9hPyqeerHrRBxJqCtFOdUCi3OGGvuCc+wSkRAx3
	 JV1UJsvLt0EVz+SDQbx24Ots+DvH9k2hffwZCOKTwfAC8F2ZdwPPsaBW4jkXn2m7WzXai
	 SiuLmJNTsok/p5kby69PI71yGW6xTL0cucfI8lLyUP4PNBW/aSuptiKbOrlQKEeT8noEM
	 fhhRxPMyv2pZDtScym0flV8FMhUJ67G+JkqzJIJOZZNx4eNTwZQv35AQcQ+1Cpe8M0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652281;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=1FdN/OJzMqXJAvs3JpuDssrD5sLawRwCN3iG9XhIEGo=;
	b=ujoXuv203bIVrnO5b25elmyw64UVCjRmRwZvqf7odx/3RL6zwg/tRwBLiiV91qkKEYy/
	 SCoz2iG6LrhmbuT7l7iRtn/QqczZ0rmgOx2zFCe9+UT+8ioo4Qe+A00KchnkWvvv2cChu
	 0BY1yub+rvY+13De+JjpIk6FNAeyHSlSkH4D/OHD8Ly+9eaBBHwbmGWt9nuHQAjsgkNj7
	 G8rVWqaIjtKHapmJ6kC/E7Gp5se9orpi078/FIWilSJICCFFF+0m6iJUYzjVX8IIQCNY3
	 22okMEnWOe0P1fBAlH9XqgAqwOtCRSaw4cMfjU5uxQIVd95JY42hXUopB+ZEWql/X/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="God9b/fj";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD17A606A68B;
	Wed, 30 Dec 2026 17:38:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=God9b/fj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 51EAD1F000CE;
	Wed, 30 Dec 2026 17:38:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652281;
	bh=1FdN/OJzMqXJAvs3JpuDssrD5sLawRwCN3iG9XhIEGo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=God9b/fj31PKYGvmXo61HZOUh5lLhYAEMcKE9PSKjYgSG7ICFLXCLFDpHp5phiuJN
	 7AHhRw0Pb/ylAaFSogSMfoZ9kHwZdCwwlFWeV3Q2CzX0eorM5eNLOmb9dM3Mcy4qKf
	 hfw/qWqj4axmIwUX10KYynm3rB8pxKhgQkhWG+hUUEIoYOD4hFPgSjCcrd/x3vQgZ6
	 3NVdQyPRyrkt0GyG8xV1KWOYQIcyeYXN7Y+qF99ff/SvienVPpaJFD9njJzEExceVO
	 JC2uLZXMLn0+MC1jE0uhpz99eRHx70yjs0QreEcaDrN1sLHXVIsEJOdJC01FelGrZD
	 7fR14voVKTF5g==
From: Pasha Tatashin <tatashin@kernel.org>
To: arnd@arndb.de,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	mingo@redhat.com,
	pratyush@kernel.org,
	rppt@kernel.org,
	tatashin@kernel.org,
	tglx@kernel.org,
	x86@kernel.org
Cc: akpm@linux-foundation.org,
	graf@amazon.com,
	hpa@zytor.com,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	liveupdate@lists.linux.dev
Subject: [PATCH v2 2/4] kho: account restored vmalloc pages in NR_VMALLOC
Date: Wed, 30 Dec 2026 12:37:54 -0500
Message-ID: <20261230173756.3150552-3-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
In-Reply-To: <20261230173756.3150552-1-tatashin@kernel.org>
References: <20261230173756.3150552-1-tatashin@kernel.org>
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

Charge each contiguous block of pages once on its first page, after the
mapping succeeds and before publishing the vm_struct. This leaves the
failure paths with no charge to undo.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 kernel/liveupdate/kho_core.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index f185cf24f7d9..c19700b0b485 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -30,6 +30,7 @@
 #include <linux/sort.h>
 #include <linux/unaligned.h>
 #include <linux/vmalloc.h>
+#include <linux/vmstat.h>
 
 #include <asm/early_ioremap.h>
 
@@ -1561,6 +1562,10 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 	if (err)
 		goto err_free_vm_area;
 
+	/* Balance vm_area_free_pages() when the restored mapping is freed. */
+	for (unsigned long i = 0; i < total_pages; i += contig_pages)
+		mod_lruvec_page_state(pages[i], NR_VMALLOC, contig_pages);
+
 	area->nr_pages = total_pages;
 	area->pages = pages;
 
