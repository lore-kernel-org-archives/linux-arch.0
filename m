Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652284;
	b=g/gTazwztreIUXLwasFg5AKkvkU74pf+2ubvv/oku4gNLf72rObZ4gy+8rKAEsqr94We
	 6e4PEj+DNLCIpuuAsE17UKfZoDN9lFPr+dTTTCE/04Hr4hO9V9+9n/7H1K4CUhkdvZ4uu
	 D3ta7WpEKUMThtEb+SbcViWR0HQWIhrGAvBNM35S/sVUP+G7cAgcyuOWNI4QdW4F12CDF
	 Z8baYArGOEj8Uq0iHLYxAsGnq5vpO8T2X3nZMznuvsjm+sM24kEYdTEMSGzu4b1/alPtM
	 oFEk4mnD+9073lF3zGeKxwOiXAmLprd+5A03/ilX2l7ZyfLQ1z4acx+54/t5Xr6TGsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652284;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=AQh8p/ZWPekuXEJOdE4z/icCCL63xAiNUPBfNDIM0Bo=;
	b=s3TnqZam+Y//34kfXusofT4d5wZLqaR4fizdSHWt3XHKgS8s5LKxboutxkFUynYIpviI
	 uocZf7aBygYx25s2pNc9ImY1To0URu/OgC87uKxCLajuFyYpQ9ua+oq1H8qLEuEWXZR1N
	 UrnEPtYxk5uy02kxeWMnaHRtY4y2Z/ASjno99QQ6sNpYdJIknm/bAp39nqUHUkNNAs7ne
	 34sCGOIl1CNC6l77guxOzO/seO/xttCF1/DV6Fe+KMPGCR1AwcpJl+DuVCVm9qIi5jg86
	 lZfv8t0eQC4oMjJ51peU/GtYECriTix2Jk/dO6X3UkrYwPFmw614bU9SDOuUjOWY79A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQfRfqkB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 605B7606A6A9;
	Wed, 30 Dec 2026 17:38:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VQfRfqkB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E4E0F1F00A0A;
	Wed, 30 Dec 2026 17:38:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652284;
	bh=AQh8p/ZWPekuXEJOdE4z/icCCL63xAiNUPBfNDIM0Bo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VQfRfqkBsEo8NbjaTCBVcFr+3Uqn6Xmkg7lvvdVYYkfQsYotRQMs/BCQIK127JEeE
	 lFuEmZXA1k7WfzDSwnpIn2I20AngspRM9rE9QnewrR4FTgaak7f9RveXHCl4L3AYR8
	 0mie6ipY+P6A27qQ6zwfWOp/zT6RrXg0ddZtF9S+WuXPZ/zm375Tp7kvubgj8pBeaD
	 +6Sqq5Kr7X8YGENrWIX/GHbnzLQYRrmEAYAl3HtNtQDfevzPjH7p7IU5Lu0WOYrTPz
	 w2DtiXPQxWvuTYn4q9jeSZE9c80FiYdy4oQltZZgmk8ZPX3qCYEKVoWDLPYAd6NR3D
	 OfuCln7X3Le5A==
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
Subject: [PATCH v2 4/4] x86/boot: validate kho bootmem before choosing a KASLR slot
Date: Wed, 30 Dec 2026 12:37:56 -0500
Message-ID: <20261230173756.3150552-5-tatashin@kernel.org>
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
Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>
---
 arch/x86/boot/compressed/kaslr.c | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..780693f592fd 100644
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
