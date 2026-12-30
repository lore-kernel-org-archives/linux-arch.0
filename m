Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652280;
	b=IWwy5vPQKxJiCItk3zKIbb+zqNSoOGWdeVcrob0XdV1VegBPSOvtDWWvXA6WBankZfcw
	 GzH+03iJNKyMgxJNwQfXuzTPcz667fLt5Fb67yZXnSA+Nl4fUQn1/AXQivFT4pBajYp/b
	 li6iMUYyDkjlm/yHq8Re2ErVWxlcrcb7cWg1KWe3ccWSfS0UkOz82RhrvL96J9gcb25iZ
	 QsTrG1UirYitlfM/FWgBxULy3SXbM+ECs3R0qo6Xq4BY1h6lsAsJYmcoWAzOOGZ15FbTQ
	 ErepdOW+99ugZBSsL3+bTQT2c+HL/Twd+A3T3Sr1wPZCMlXHfs+le40gp3CAPaL44Mg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652280;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=lbTD7rZLimzy8qHEYnmtWXvieKA0jpY66x0KvlsFiPk=;
	b=LdzhFSIkQZ0iAgScCyuHegAPBGwV/GizFzJTEWewMXXBitrPYXkssV9clPvSVdYO9XdE
	 8pu6r4TaqUPEWqBbD5KiTpb62m7Ske1FPwWy/2mLQlXGH6hSzKStfH3akNdy0JlL8Nfjk
	 HP2mub9xmOT0wd43KmGbIz2VNRdd55sg28eZgbg5gC/jD/ewq3Ywh3Hh4ZpreCQjNM/F5
	 kYNEMeQJbLEnuc6Zx9h2nSpQjlpVHqfDZhZcgWnaxJQXudgTpYdYhAGSJY6Kjs0UKKGUe
	 pYp0xHt1WW/x+Yz/aWKP2fBXYE90SM1Bfl8hU7WHP7HL2JaSBnpFoQt5ZaUx+NB48rQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGoLRPlg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 857CE606A68E;
	Wed, 30 Dec 2026 17:38:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mGoLRPlg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0E8621F00934;
	Wed, 30 Dec 2026 17:37:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652280;
	bh=lbTD7rZLimzy8qHEYnmtWXvieKA0jpY66x0KvlsFiPk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mGoLRPlg+U9nn+hcBIR4dAcJWrX81Mc6Z4k4vAxx9+kYVq3q6Fmd/aes+2sq9kHlx
	 osu5cFG/DgBR9NgP5mLr6dQuvzYk07X43clfr5XEcaqXwlVxvHEtCnYMQHap7g4STk
	 Gp9/fNdzl0gzuWvqFUwJxmbPXIA7noQf4+qxj2TJM+ExBVwr8JUkXJdik6gE/s0wzm
	 vCzYPiFo435Bscc8aVgx2eHkS5AyRKA/+mmNGRSofMEDy8RLpEPSqLLT65aSFkaM8Y
	 Xry7/UzYtEYRNW4+4LaRHaiYdsSJQkmhSXdoK158NJD391Hy1q9/U3SrypArsvLbQQ
	 AyXiU5mF6E/3g==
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
Subject: [PATCH v2 1/4] kho: free restored vmalloc pages on failure
Date: Wed, 30 Dec 2026 12:37:53 -0500
Message-ID: <20261230173756.3150552-2-tatashin@kernel.org>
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

kho_restore_vmalloc() can permanently leak the physical pages backing
an entire vmalloc allocation when a later step fails. It restores all
the pages before reserving the virtual address range with
__get_vm_area_node() and populating the page tables with
vmap_pages_range(). Either step can fail under memory pressure.

Each kho_restore_pages() call clears the kho marker and sets each
page's reference count to one. The error path frees the array of page
pointers but never drops those references. The caller gets NULL and has
no mapping to pass to vfree(). Retrying the restore cannot recover the
pages because the kho marker is gone.

Call free_pages_bulk() before freeing the array. Release only the idx
pages recorded so far, since a later chunk can fail before the array
is full.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 kernel/liveupdate/kho_core.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/kernel/liveupdate/kho_core.c b/kernel/liveupdate/kho_core.c
index 055e0fa3e604..f185cf24f7d9 100644
--- a/kernel/liveupdate/kho_core.c
+++ b/kernel/liveupdate/kho_core.c
@@ -15,6 +15,7 @@
 #include <linux/crash_dump.h>
 #include <linux/kmemleak.h>
 #include <linux/count_zeros.h>
+#include <linux/gfp.h>
 #include <linux/kasan.h>
 #include <linux/kexec.h>
 #include <linux/kexec_handover.h>
@@ -1575,6 +1576,7 @@ void *kho_restore_vmalloc(const struct kho_vmalloc *preservation)
 err_free_vm_area:
 	free_vm_area(area);
 err_free_pages_array:
+	free_pages_bulk(pages, idx);
 	kvfree(pages);
 	return NULL;
 }
