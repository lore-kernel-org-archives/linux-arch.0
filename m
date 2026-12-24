Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144125;
	b=e5KAoz1OEpdA4ojuf7CNNFlNACx1u6nBG+lPYTpx5nXzTI7l/1IyjUvvLoPBD9VVgT2z
	 MJp5fy60+biYV8XABtLWp5AH3dKx9JpiJw9PkaY0tqDy55Q2JN4hjYF47TsZvgfRI/vVC
	 utAr6W0SJOhHVs1T1nf6OFI6O4hC8r5g/iT1aRdnhde+cMMbeE7b1HEHJABuEYt41VT3H
	 Wc/WODvm3EBC+2S3pIGL5nHZdERS90ccZ7ETgJ3u3jzqAsEN53IF39lqAZaanIUNG8Cd+
	 SnHGEOzxPf5q+sq3BwIc8dmLt9b5ZBYpa/iUZwHze9QOdYAoH6rmNpuDiUkasEwQQAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144125;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rCBzl2PUNYesnFLODzuFEkqiMo/igTQ6rSesQkJH+6s=;
	b=yTHUo0Po5P8sHJfDIFRxx/hSNEU92EoOZFOfEuQX/vNgPuFPCD0mofnbl/3x49BgezLD
	 jRL7jujn68S8PsoTOl08FWdBdfAhbFw2hVcuXolDhtRrXVS1bd3vMqp59lUFNnOpiag3d
	 zEOQSP+pbtN/kJj3dIhByAQ+254YlRmBuDQfPoDOHJC8BD6TZXvWCr4IW8QDrxCRrYw5y
	 NNbATk2ixwJ2xIX0fGyAX4ZFHXVgjnNDBCDhlT4Rj6Gj9kWBzuFVDVG83hLR4q0zMl7/v
	 nSeqHxoNqpvimBcyS3OxgucSAlhQKApRollegFH9ZZIyaQQnqFTUFy8pN6VVXg/ZobQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuFPx8py;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16195606A680;
	Thu, 24 Dec 2026 20:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MuFPx8py
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 608FF1F000DA;
	Thu, 24 Dec 2026 20:28:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144124;
	bh=rCBzl2PUNYesnFLODzuFEkqiMo/igTQ6rSesQkJH+6s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=MuFPx8py0woSwHVTo/XdLMKLF8LP9G1jCQbjFFAMaEd+qeCrzWLgGIUUXXsxKj7Zf
	 YELdHxY3wcutj2yqOu8bQuW8JUFgcpwtiGJ+QsNxHrWnjyYAmJ4c6Nzvzw4vmsSEVm
	 ptHUQTsueW5s8bVpiUMS30M4l0CtB4qPfJyEkLh/AcnGpjFeWijci9G6eeRcnbrH2U
	 MJlpYPTE4L/w/ZGXyDwIzppVaHVCo4CgCbUgI6jFUaL1QbRBtfqJxhVSbLVLSjj9xB
	 Jx4y77NLnNkM47Mldms0/FluT1Qxf6D3FlYIoSBOKPZtmbAhJEdVEYoY6IRMKp/PBi
	 gRU6OLXpLUAAw==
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
Subject: [PATCH v1 1/7] kho: free restored vmalloc pages on failure
Date: Thu, 24 Dec 2026 15:28:33 -0500
Message-ID: <20261224202839.438231-2-tatashin@kernel.org>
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

kho_restore_vmalloc() can permanently leak the physical pages backing
an entire vmalloc allocation even when the handover metadata is valid.
It restores all the pages before reserving the virtual address range
with __get_vm_area_node() and populating the page tables with
vmap_pages_range(). Either step can fail under memory pressure.

Restoring a run clears its kho marker and sets each page's reference
count to one. The error path frees the array of page pointers but
never drops those references. The caller gets NULL and has no mapping
to pass to vfree(). Retrying the restore cannot recover the pages
because the kho marker is gone.

Call free_pages_bulk() before freeing the array. Release only the idx
pages recorded so far, since a later chunk can fail before the array
is full.

Fixes: a667300bd53f ("kho: add support for preserving vmalloc allocations")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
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
