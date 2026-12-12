Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797045372;
	b=BahbI5rFQ5lXKSUeC/PPxdptbh4vUtIrlL+oXkUYaHteRTH7DRWyHLKMY/S9ds4fWFRs
	 i9yw98mq9GIdJ3Oo/r6Z+5j/G5twtNXeg1TeWwXO/HV87i7urK56d49ui6M5xlxUnCgar
	 whAM4WbmGJpOAYdqozvzNLpyMxECrBjg4Mix9kabl5bATOcC0PY/tlS5xceooL1H7A/lE
	 uEjmyxYgI4SJkdHDUJ647UlCszL6DE8+P8OxMoa43e8tsYeFwCJ/iUxpeQNyIjePWrXI1
	 EYZ14uOntphZSo9LDPC2OChDbWQlqpFRvDAeXD4mt0J1KAs7NVPWoqzoXjGmIVuOsUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797045372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=vBAVLP6s/a6mpmWtKUfnBCIXgoo2fZ5BcD2dJ8lcGjY=;
	b=cqMFhI0uFDpYwZRwmJgoV/hNI3iYqD5IR/+F6A6ix9fXvWbfsBG0FUUQvf66aKRnVUDP
	 YU41kGUkmxf0gmqE0pq5DBz+ybx3TwBUtDsmRN4sVaHBNyXAQeZM0xiABFAiiBK0sqGmJ
	 r7yGJH3oUX1PhZn5Ybd4baDa4KsWIQy1P9sXB/q1UcuauDUR/LEdPod4tL7csLG5jJMGO
	 cDi1pfovlPXGQ3bFIGE7+SUg/RTlzsHB70EEw3jntyPhL/RC5Jz+mVCOXuf2FaQqlSNpW
	 Wu9Qu5hEIiNrjVKb6JTepJO2zFzwUmAV2CktpQMVn7pn5CO6p7IUibcUZmR8xMw2q+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Uwh8s9vd;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 951ED606A31A;
	Sat, 12 Dec 2026 03:16:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 951ED606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=Uwh8s9vd
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 0ED1D1476;
	Fri, 11 Dec 2026 19:16:08 -0800 (PST)
Received: from a079125.blr.arm.com (a079125.arm.com [10.164.21.43])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPA id DCDB13F7B4;
	Fri, 11 Dec 2026 19:16:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797045370; bh=Rwc8fGcLosl5dmbknbm2hV67U8xrqc/P9FuiI2yJc6o=;
	h=From:To:Cc:Subject:Date:From;
	b=Uwh8s9vdV1g7fXC1gqwKD+8ecc1cFcnKJYDuQ4VwcJGPiVYUtAApS3YLBa76vMX3t
	 iBIjJCajTLynYd++aM6cgBRtocaZ3F0jlbWJlXxT7pMqP70K0kHX7IkXl2cZxd3qow
	 vM/DErSkplGIBJV0NfXUFPJDJKZIxuStZ2lz/9ak=
From: Linu Cherian <linu.cherian@arm.com>
To: Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Ryan Roberts <ryan.roberts@arm.com>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Linu Cherian <linu.cherian@arm.com>
Subject: [PATCH 0/2] arm64: mm: Batch TLB invalidations for PTE fixmap mappings 
Date: Sat, 12 Dec 2026 08:45:49 +0530
Message-ID: <20261212031551.3120295-1-linu.cherian@arm.com>
X-Mailer: git-send-email 2.43.0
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

This series revisits the early-PTE fixmap batching proposed by Ryan
Roberts [1], which was dropped from v3 of his linear-map creation
optimizations while simplifying the implementation [2].

The implementation here keeps batching within the existing
pte_set_fixmap() and pte_clear_fixmap() helpers, avoiding the earlier
pgtable_ops abstraction. Successive mappings use different fixmap slots.
Each slot's PTE is cleared after use, while TLB invalidation is deferred
until the slots must be reused. Any pending invalidations are also
flushed at the end of the mapping operation.

The first patch allows __set_fixmap_offset() to accept dynamic indices.
The second uses this support to batch TLB invalidations for PTE-table
fixmap mappings on arm64.

The series was tested on an arm64 host using a Firecracker-based VM
lifecycle benchmark. Each worker repeatedly boots a fresh VM with a
minimal initramfs, verifies a console response, requests poweroff, and
waits for the VMM to exit.

Both guest kernels(baseline and patched) used identical configurations
with rodata=on, exercising PTE-mapped linear-map creation.
Mean completed VM lifecycles per second improved by 19.22% at the
highest tested concurrency. Gains varied with concurrency and were
small at low concurrency.

[1] https://lore.kernel.org/all/20240404143308.2224141-5-ryan.roberts@arm.com/
[2] https://lore.kernel.org/all/20240412131908.433043-1-ryan.roberts@arm.com/

Linu Cherian (2):
  mm: Allow __set_fixmap_offset to take dynamic indices
  arm64: mm: Batch TLB invalidations for PTE fixmap mappings

 arch/arm64/include/asm/fixmap.h  |  6 +++++-
 arch/arm64/include/asm/pgtable.h |  3 ---
 arch/arm64/mm/fixmap.c           | 11 ++++++++++
 arch/arm64/mm/mmu.c              | 37 ++++++++++++++++++++++++++++++--
 include/asm-generic/fixmap.h     |  4 +++-
 5 files changed, 54 insertions(+), 7 deletions(-)

-- 
2.43.0

