Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797003987;
	b=21k/oa0QZQToBtuT7IMIPLHFOVzQ49cLOzQZI/FphP/3MPB+t9XoiD5dqB6UEQh6vBqO
	 o1putDIv1DOB3bh92r0lzfz31uAh3QHYtb14ASek2pPugy83IGJlWQn+CsuyvrTz81wpX
	 ZT0xdklcDS2V3m88xQT+7bHy4wxvZZ52hH0KjqHLBbY5RkL9Vbbk+6a8x+dJ5gpc5VLav
	 CkYJeK2jxp4hVCN0TCxNgOn2x6gF6786FHuDYQh3mYEsMHsS4JDUxatdgN6IUvdku7uAT
	 Nj60wItMYfbgrMQzIzSvLbMv4Fwcoy6rCvfRR4adZVrQk8Cobda6RhioFSZMfRshFow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797003987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=re2zDmahqskgdfBKIzWfILP8giAupDxNTW1heGGgKDs=;
	b=hVk5ya2rybeU2TQMQ1zAx6KhwLf8ujqIDYWuqnjRyYcCm22caUYhtiuSK5BdP5mdmTYB
	 XrMYRXTL/w8BEaoKpF63X1ELoVDuBBkWt5nBB+8u8i0k97xQbLb8pfNMasxxcljWsNT3M
	 AuDCPsEwIvCNiPu4JHTSwbsSuL+wbZj8v5UEh/UgMBrgb+IaH3vxYpRhJm+BDnRde7plH
	 cDSthRVpNiupAM9HZqnDdQN9MJ2hD5H41PhdS3JXjlaBFiPJCBK9fFWqlVTjJV6ACfd0W
	 TeS18hWvdff7UrOCZB7EWyDZYj9QNQFQpjENy1mIHXK8GhltGPDSn7tduNYahN9px3w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPeR+1E9;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB630606A6BD;
	Fri, 11 Dec 2026 15:46:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kPeR+1E9
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C9A6F1F01568;
	Fri, 11 Dec 2026 15:46:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797003987;
	bh=re2zDmahqskgdfBKIzWfILP8giAupDxNTW1heGGgKDs=;
	h=From:To:Cc:Subject:Date;
	b=kPeR+1E9huZHFDz1/X+vmvAB1+sGN7XgAZ7/GEmDiXtYQoGGABIc7WQJL50cChkvF
	 7+YLVSvTHIeOHo5XD9R2GLzTSC+i1AKW9ZnZj32g+meYP7sfMQ03Gydnuz0oF5cl8R
	 EHIzoxLGMMlxw1PubnmhRrGhedZ/+Hlb5k4yuFLia1Z8o3PrmjrTK2bzvawc23/2XO
	 89l6a1J7TV+zXr96q2gQ8bqiXrgOPU5GakmyIWj0rfK6VfdOVjE5VbB/+RIq1G/bFE
	 rC21DKtSHLSARulHqkfBqfickNUR/4k/sWPHrlbEKSEKpno25zSRBlBbx6PbKy0NIv
	 kQ0t3KVS5gpbA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v5 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 00:46:24 +0900
Message-ID: <20261211154039.55657-1-mhiramat@kernel.org>
X-Mailer: UndineD 0.1
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Hi,

This series fixes three corner-case state-transition bugs in kprobes and
optprobe (kernel/kprobes.c), followed by O(1) optprobe queue-state
tracking and inlining of dummy arch_trampoline_kprobe() definitions.
These issues were found while formally modeling and verifying the
kprobes/optprobe state machine in Lean 4.

Here is the previous version:
 https://lore.kernel.org/all/20261210225710.74479-1-mhiramat@kernel.org/

Changes in v5:
 - Patch 3/5: call synchronize_rcu_tasks() in disarm_all_kprobes() right
   after flush_unoptimizing_kprobes() while kprobe_mutex is held.
 - Tighten commit descriptions across all patches.

Patches 1-3 are bugfixes (tagged for stable), and patches 4-5 are
follow-up cleanups/optimizations.

Thank you,

Masami Hiramatsu (Google) (5):
      kprobes: Cool optprobe when dequeuing from optimizing_list
      kprobes: Fix reuse_unused_kprobe() and unoptimization when disarmed
      kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
      kprobes: Track optprobe queue state in struct optimized_kprobe
      kprobes: Inline dummy arch_trampoline_kprobe() implementations


 arch/Kconfig                       |   6 +
 arch/arc/Kconfig                   |   1 +
 arch/arm/probes/kprobes/core.c     |   5 -
 arch/arm64/kernel/probes/kprobes.c |   5 -
 arch/csky/kernel/probes/kprobes.c  |   5 -
 arch/loongarch/kernel/kprobes.c    |   6 -
 arch/mips/Kconfig                  |   1 +
 arch/parisc/Kconfig                |   1 +
 arch/powerpc/Kconfig               |   1 +
 arch/riscv/kernel/probes/kprobes.c |   5 -
 arch/s390/kernel/kprobes.c         |   6 -
 arch/sh/Kconfig                    |   1 +
 arch/sparc/Kconfig                 |   1 +
 arch/x86/kernel/kprobes/core.c     |   5 -
 include/linux/kprobes.h            |  23 ++-
 kernel/kprobes.c                   | 287 +++++++++++++++++++++++++++----------
 16 files changed, 238 insertions(+), 121 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

