Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798652279;
	b=fze5RxjV3HBpOkggLxrIEk8Nime8YpI/vuAz77whOqj3bYDDNChLDye3NQlQoBT3c4AB
	 2W522WE1Ahh/flPGZf2K7kY36sUGshY3LoWigED2AdRPRQHS8sG/lYJGXHYrUhXKA7XmV
	 P8aQKZC0X5KS3TH3ZZ4lWMlO1YqTucbfIrqfOAvjCLb4vZLxGFOxQB5obJ+Af7DZknWib
	 CSBzKBbocsnMu0T13QMHxjzMZUh0upH1BlGVaorv7U9tG24ab6iSMcH5qNXQ05og/IkNG
	 j2bHPcf4mcx+POGDjdTRiCmV793/JsasEsUC/G+8EfTERwuyIgJgQeWMCc2osA8L+oA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798652279;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=8aCLESdIpo6Tk/B1awaSpf7bcHaATDh9xv7FQZTUePs=;
	b=3eJYekeBDW9CdTQ5Dxz1YLmln9vCT4FRAc917FV6j+p4NfQIUlSph7fGhJRVvRFH9ld1
	 YJ7rmMrDfMvVqIPoRMdiRCcMErArOgvVHhDXTs1p4z/GNFa2CloiNJn7tDNSps1D/kiBV
	 A7zZmgjzrDOuUYg6LBTDggwJq+uL0YE487gN0ywdo4Y5nnowLqVbFTmBcfI6niuRVrb8h
	 f2K6/+U48NbOTB7pB5pUhBB8JIGdszEcxgqho/b2SQfyAvmZrsu3gSHX0xlzjgiRIhdW2
	 0siloP2/z9Lpj6voe1nmx4Uy8iydQeklZRewWHNCr8/LKbq6fCVnwQAAReUigJAumMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtM41RFR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F22AB606A31F;
	Wed, 30 Dec 2026 17:37:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=JtM41RFR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE1BD1F000C2;
	Wed, 30 Dec 2026 17:37:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798652278;
	bh=8aCLESdIpo6Tk/B1awaSpf7bcHaATDh9xv7FQZTUePs=;
	h=From:To:Cc:Subject:Date;
	b=JtM41RFRsDas1sygxgvYVx33wssJKDyFLofKi5g2ywp9rwXdvc17Y8Lubr1RQCTYg
	 FxldLKCYML4ZYAI5QSUJMeV7eRlsn2G7546ucdacWDhBdHBJIb25or9MJKY89xnjSh
	 tdJs/Gs4NQow2OfmHM1Io45oGvgCkRySklqA5mAiHmonOOdKzVoOCKOmnbhzx4LP5A
	 sxFHCx4ZHkKVaO1QWWSTsZ0TZdzv7aUEATBpAZ64M+8MJj1rWE8D51elA1j3MjXgPE
	 UpkF7egjnuz/RMn+bDrP7y/Wj5t5fYNjt8h/pgmQY3+iTqwJxjEKOwv6EiWpVNCdo7
	 7KHTybLzpk2SA==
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
Subject: [PATCH v2 0/4] kho: fix vmalloc restore and harden early boot
Date: Wed, 30 Dec 2026 12:37:52 -0500
Message-ID: <20261230173756.3150552-1-tatashin@kernel.org>
X-Mailer: git-send-email 2.98.0.rc2.307.g244b56dba8-goog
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

While I was working on the kho-ro series, my AI agents found several
latent issues.

This series addresses the kho-specific issues independently of kho-ro.
Only the second patch carries a Fixes: tag. The first patch fixes a
leak only on restore failure under memory pressure, and the last two
harden early boot against malformed bootmem handover records.

The two vmalloc fixes come first because both problems can occur with
valid handover data. The last patch needs the helper in the third. The
series is based on liveupdate/next.

Changes in v2:
- Split the generic x86/boot patches out for the tip tree and the
  mm/early_ioremap patch out for the mm tree (Mike Rapoport).
- Patch 1: drop the Fixes: tag and metadata-validity phrasing, and
  reword "Restoring a run" to reference kho_restore_pages() (Mike
  Rapoport).
- Patch 2: charge NR_VMALLOC once per contig_pages chunk instead of per
  page, and drop cond_resched() and the sched.h include (Mike Rapoport).
- Collect Chris Down's Reviewed-by and Tested-by tags on patches 1, 3,
  and 4 (omitted on patch 2 due to the code change).

v1: https://lore.kernel.org/all/20261224202839.438231-1-tatashin@kernel.org

Pasha Tatashin (4):
  kho: free restored vmalloc pages on failure
  kho: account restored vmalloc pages in NR_VMALLOC
  kho: validate the bootmem array address and length
  x86/boot: validate kho bootmem before choosing a KASLR slot

 arch/x86/boot/compressed/kaslr.c     |  5 +++++
 include/asm-generic/kexec_handover.h | 14 ++++++++++++++
 kernel/liveupdate/kho_core.c         | 19 ++++++++++++++++++-
 3 files changed, 37 insertions(+), 1 deletion(-)


base-commit: 507b1167dcd868ab7ad0fdb92051a723aa4bb44d
