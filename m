Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144135;
	b=RMvVlmZkz9rM3Hk6QKZkWpZP4ilmGBXVG09N0eT90T5ERURtO6iUL2zhioMCYo+RxpQ8
	 rPNIE7Ka7co8pE+qd+JY41A1Bd+Zdj5T9WEc5bU0/rIxPnHek5D2PaCSxsbYbNJksHP9h
	 8eIZhtTte3fqVz/mf4xz/5YwmjjpTpQol9Jblx9MuPE0tU/EaTcgIr/Y+gT9vM/1i8Foa
	 k0WTubSzknGIuF5S5JqgPIk/usY6Rm+PpzRmjOCGJOBh/fPnEdhzZHzlxrCr8AuIbMhWj
	 hGwst0RIMiy9zAsZQViQGGyRQjgwaJhE4cMM2NIYcQH0bA+6iiHTMSxFS+UGHjFi+5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144135;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=z8OLTVwpHweLMcjS7RaqRh9GehCG790EDpbMRAxFa88=;
	b=tc+B6Yi6jTwk2eUKG7t1d/q3cqnmJzTwtUm+Kue1nQhwBxOUze/Cdm2SAGmXZRHluTtl
	 wK1I2eKT/rKfQjc8GXT7gZe3DI+0tZKhbnrNr3UVT2u6C+s2xC76pxCsSW5WKTPCrEtyl
	 XP69NNrTEFDrP7G6wAHsDL51TlXLtOlp6hveWfmEwSY62JGmxCD3BXVjcvJqDuWkcCr11
	 22lHembWn8+Dzg/0l1rVoO0RFlBNIMjt3Cs4VEfRt7sz4c139TRJRx6TN3aRyb+s1+QuG
	 xswMFiWoGx4TklK/peeSPtTYS84cRyFnTkcYHV5rlxNdXXeMwJmaUuFmEFkjN1zdR9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzdEojwS;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF0FD606A68F;
	Thu, 24 Dec 2026 20:28:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VzdEojwS
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 282C51F000D9;
	Thu, 24 Dec 2026 20:28:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144134;
	bh=z8OLTVwpHweLMcjS7RaqRh9GehCG790EDpbMRAxFa88=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=VzdEojwSWzuHfAwT1VZNuzolu+kUSx8TE1jAXnm+JfxlLf74BXzNNIU9DVQTJDWha
	 j9nfxTZXgMS9nyqydkqWqk+lgvnvIojBpUlXLI/CmERyF0PkWebG0PfQB2FxJP35Tn
	 3huzIB9ThLBwI6MZVhR6TwL5ALJ7gQldCRah5aQzK4xzk8O8uK1Ugd1NsN57itH6+B
	 fzwvUbPR7t0X6FOgqFso2bEtVadFDB3hpeJp8+4K43zEaCrNr7lwQfxmqddZdG2zuf
	 X/Dh9V3IgAHI/XQOeUCtDwuyMa0Rk0bsfZKXjk1/0t/YaJO8uMVhS9z+w5jJpAf+KO
	 dMU/c6HQyj1TQ==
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
Subject: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions before KASLR alignment
Date: Thu, 24 Dec 2026 15:28:39 -0500
Message-ID: <20261224202839.438231-8-tatashin@kernel.org>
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

The x86 decompressor clips the end of each memory region to mem_limit
but aligns the start before checking whether the region is empty. If
the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
KASLR can then select a slot outside the supplied region and overwrite
memory that was never available for kernel placement.

Reject an empty range before rounding up the start. Check on every
iteration because skipping an overlap can also advance the start past
the clipped end. Keep the check after alignment as rounding up can
still move an otherwise valid start past the end.

Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 32179980b308..75c1145fcb55 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -564,6 +564,10 @@ static void __process_mem_region(struct mem_vector *entry,
 
 	/* Give up if slot area array is full. */
 	while (slot_area_index < MAX_SLOT_AREA) {
+		/* ALIGN() can wrap an out-of-range start to zero. */
+		if (region.start >= region_end)
+			return;
+
 		/* Potentially raise address to meet alignment needs. */
 		region.start = ALIGN(region.start, CONFIG_PHYSICAL_ALIGN);
 
