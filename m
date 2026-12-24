Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144133;
	b=wNqK9/rPPRTaNukxpeEYshyYPrwfsBzxZSVVX3GSuKN6bws5cXxCq3/T+NIzSztxChGX
	 lmko15o69x4fow7wn1NaKGlrAe7e6kX/So231Q0pBX+rpz0J7k78zwwMxJnXDQSXJeMXJ
	 7FXwbyBgxegFk7cXH8NohMXJ+pemNmul1JQPZnrUMYTJOnHSRNQJsAV1wG6/2GVm243n7
	 9Ijiodn3TrL/g5GqkGRxiKEiDcue3m6kXNXIwKl4JHAW1594cfs08fDME3DU6ysRkijmx
	 UVJFGphMvSoUtmyR/YPz6HeKSK3qPM34Hf+LiKHmlNbEKLq+wkSythKe+8NTILzIgtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144133;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Z4NQDMdBZu/d+SnnxQTgP+hRn4fmOXk1C3hwrOwIrMY=;
	b=fXTSy99pjUFRddkHkQ/LCjbVJXy4Fq/zc1gRjyKnbvJF3eDrilLr3hU0mYr69eRHEDqa
	 s1J5N7mOFqQtP8ncLtxorLNWKgncRTJGHF35M1KUzgf5esjVOVOwcSgXoZ/QY/eNeefMM
	 /48CP7kyG0h6rTeovC1QpCkqu45b3sBYkYuLZN28A1w3eVr9+iwL9S4LkhGvqJOazXuL2
	 5F3CCcfovQGQ4IkK2wi9x1q05yljmv1YNdytsjxs0IXOlyCiJP53MHxYKHP29NeNDJlmQ
	 W/6X4cRtASrOoYFyZ+8Voa0AxM+U+9SHIxfsVV/zwg8Q6wvl4UnBHtKvNS4E/+CC1+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4SZ+8SP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 511A7606A324;
	Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=W4SZ+8SP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 833071F000E8;
	Thu, 24 Dec 2026 20:28:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144133;
	bh=Z4NQDMdBZu/d+SnnxQTgP+hRn4fmOXk1C3hwrOwIrMY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=W4SZ+8SPw7de2rdob3SEKPs6rD5XQf/u59D7g92VkbrRz8Z/NyeCTr2z6t0yQXS1X
	 yFwBHctCkvOw4p1623rmODZ01P4rxV+PYG6lDDhAvxb5OpFA931Ki3a3qMhJRi/8pp
	 KgQnS8j+Y4lQw1Od2oP5C8dS3oxdarm8/rIe+HMSvbvNbwpZwpeT+y5WfkpW4D9Zug
	 Qm1rHgLgb66k8K0Wxe34B+TDED2/OLH3i7M/ZHE55HKwAw3lDNL5DbVz0HdUJtxwuv
	 912RzoAoSwF8Av4ofidljWygH3MS3kZPRcXkNsVRGWIKLqCjF3VfpPUcAVh29zwFuC
	 50TCyrWCvd1Yg==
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
Subject: [PATCH v1 6/7] x86/boot: validate kho bootmem before choosing a KASLR slot
Date: Thu, 24 Dec 2026 15:28:38 -0500
Message-ID: <20261224202839.438231-7-tatashin@kernel.org>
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

If a kho setup record is present but its bootmem length yields no
entries, process_kho_entries() treats the handover as absent. Physical
KASLR then falls back to the EFI or E820 memory map.

Neither map distinguishes kho-preserved pages from ordinary RAM. The
decompressor could therefore overwrite preserved pages with the kernel
image before the receiving kernel validates the handover.

This is defensive hardening against silent memory corruption. The
in-tree kho loader needs usable bootmem to load the kernel, so a
successful load should never produce an empty bootmem array.

The decompressor reads the array directly from SETUP_KEXEC_KHO,
before the kernel checks the kho FDT version. Check the setup record
size and the bootmem array address and length before reading any
entries. Keep the loaded address if either check fails.

Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 79294b375d75..32179980b308 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -780,7 +780,12 @@ static bool process_kho_entries(unsigned long minimum, unsigned long image_size)
 	ptr = (struct setup_data *)(unsigned long)boot_params_ptr->hdr.setup_data;
 	while (ptr) {
 		if (ptr->type == SETUP_KEXEC_KHO) {
+			if (ptr->len < sizeof(*kho))
+				return true;
 			kho = (struct kho_data *)(unsigned long)ptr->data;
+			/* Do not fall back to unrestricted placement on bad data. */
+			if (!kho_bootmem_valid(kho->bootmem_addr, kho->bootmem_size))
+				return true;
 			kho_bootmem = (void *)(unsigned long)kho->bootmem_addr;
 			nr_areas = kho->bootmem_size / sizeof(*kho_bootmem);
 			break;
