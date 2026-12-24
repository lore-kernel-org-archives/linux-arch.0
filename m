Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798144128;
	b=vMlrk3Hc/b5SYFGmhfYNAdzrycwFCUv+pVvq/HVXgAtgyeV3tmEpcW0QHQTD0ibboDFP
	 VRnQhl20ux7xao4fN9HqAvNNMPjlgzi2aXpJMNpHOxVTOgoVWXkCvT3X6RLbRRQ870dUX
	 TkhL+jUJBPuw9uXYjB5+yzBVLmw+ZiIe081YlIKnb9ALOTTfZ0tb6bin35OT7um3692+I
	 cCtbMhQ3ms+mKv/PsjgPj72ClwQ1afC6ELgJiHhuPuiRQW6EnxFh+kEd/NuQ2sFolR41O
	 RM5rWHvjrnaq3tQtMh57BTep0Z7S010p3t8JHlvOiaBPcEeiNV6l3Nmq/+o8YtgYzCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798144128;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=120bGFvqxuS8CZnAi7T9tO0Rkp32WTd7Ui/IyyQd1/E=;
	b=k/bmi4RIdPdGotyaEPlLTv9jXqO2pH0RHWFxur7NnH55upTQcxTe921RQ0AOh8tbT93J
	 rDLL7SyugAzbHjcqxm8d/zbjPkca0iPP9wdoqeCJ0zpj9IQ3nQrzKnfMYMABp9GzXVAIh
	 DifhMtakYuRyFJhjZ5v251xs1mpS3bL3Xns2fBMXlIEeio+s0ukpi3RGavnhFlvq99odj
	 PPFUHPGS2xUdG0lA1PVbRq8qn57iDcRWnKchbBBncHJyqh9PsjSSHuB0gsb73o55bocN+
	 sZcy2soGUviaCh4KE3+Ir3uiE3/gQNDBHKtFtEwDJ2uXXJavin245YkeMrq3itI1vTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZGwaBxG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 680C1606A699;
	Thu, 24 Dec 2026 20:28:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HZGwaBxG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9F9731F000D9;
	Thu, 24 Dec 2026 20:28:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798144128;
	bh=120bGFvqxuS8CZnAi7T9tO0Rkp32WTd7Ui/IyyQd1/E=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=HZGwaBxGjleCRWB3h9CT1o8duGMQVdeD1id1bplSdHhz7pMell2QkK1N9C2mGY94O
	 7Wvj0EX01pPCEv0b5Lt/NryenHfpFbxBrDwgY48yeOGxf7RIvURyZUoQgI4cmKFrAb
	 Japht5CdiQaLg0xOXo9XH6IveqcfZWuyVXzurrbNv0EQpXukhtiTcd0Jei+XaEQe+X
	 P8Mie8nr7n6pUzWwCicPstJv4UHzQq/OAopb/TW28o3KlD08GQQCF+RUpYLpZwqzEF
	 1hBaBRHDtdX5LYSRYgdtbfhcb/0JBxj3elCWd5gOla7B9f6nVuBTkIpQ4Uxb5GEDCW
	 O5JKepQwthpmg==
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
Subject: [PATCH v1 3/7] x86/boot: skip huge page arguments without a value
Date: Thu, 24 Dec 2026 15:28:35 -0500
Message-ID: <20261224202839.438231-4-tatashin@kernel.org>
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

A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.

Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
passes it to memparse() or boot_kstrtoul(). Since the decompressor can
identity-map address zero, the parser may read unrelated memory as the
option value instead of faulting.

Skip these options as the kernel does and continue scanning for memory
limits.

Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
---
 arch/x86/boot/compressed/kaslr.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/x86/boot/compressed/kaslr.c b/arch/x86/boot/compressed/kaslr.c
index 290153818d0f..79294b375d75 100644
--- a/arch/x86/boot/compressed/kaslr.c
+++ b/arch/x86/boot/compressed/kaslr.c
@@ -258,7 +258,7 @@ static void handle_mem_options(void)
 
 		if (!strcmp(param, "memmap")) {
 			mem_avoid_memmap(val);
-		} else if (IS_ENABLED(CONFIG_X86_64) && strstr(param, "hugepages")) {
+		} else if (IS_ENABLED(CONFIG_X86_64) && val && strstr(param, "hugepages")) {
 			parse_gb_huge_pages(param, val);
 		} else if (!strcmp(param, "mem")) {
 			char *p = val;
