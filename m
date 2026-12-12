Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797082461;
	b=K45igsVEEn1H2hPstu/s0xVYZ1lk2QwZ4F5A40nMmy6fiXaOt7kM7yl1+W+6712vlvpB
	 9VCmbMncGBDKnhPYjvjqB1WntalRvzXGx+zaI7/pX9+hWiU1piDAtZaaxZ7XYgZf6JiuX
	 4gFKk0wBYGL2UyLYig/J56BmhWiOvADRmh2MFKq/AjRwJkcF6Og9xD0rTCBzCp+fW/4RZ
	 IaLd8lSuHQIoe/3TUlGlrc7bTSMbx3s33vtgjB8Ck7xoc3qfEt9liMTPYbSFAEctyIWFh
	 //v2wW9vp2r1cYmhjzIHYexOFXNhbifJNUVr6cvsQ/2qg8i/01vr7dRm85ppFET8uIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797082461;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=iRpCOrb9BLp+kt1F1Whp0pUmloDq5RV79FbyMSVH+hI=;
	b=oyr1Che0Fj96TJrNkm5Yo4xb0nWklQu6fc6RMsKpBQFwHG69d51AMBAes8AVGYwV5kc7
	 D9R1DVaNsWL7Z7kmzyXyvtoOXyF9r8dqbRNe4zN7JTYcIAY0xD3hR/gGa2Gd80wWpHftd
	 i/yxk8d5mZVLYZSaZLevU3GqT9VsiOxvq4cRyQtccFZvxNUnuN0DmN7DxRUgDOyBEu+gq
	 NNXC0LSHcscaS3oTVUZMWJkdfClMC3Ywnwsq1CSg+FQViQYOoGwhuqKimtAsVikKv1iid
	 36/YDN06deCWJorF6fzNbaB8eV0cDlZQpFUjt0vPb0r4JMhM6t0lOQ6p8ZnrpHW9J9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOn+4Yl0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DCC7606A31A;
	Sat, 12 Dec 2026 13:34:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KOn+4Yl0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8FD751F01562;
	Sat, 12 Dec 2026 13:34:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797082460;
	bh=iRpCOrb9BLp+kt1F1Whp0pUmloDq5RV79FbyMSVH+hI=;
	h=From:To:Cc:Subject:Date;
	b=KOn+4Yl06Al43/FNSlBysgDk3iqAccym8w7k9JNQvsYNQxna8h11yzoupfKgFVBWC
	 Mvrpk9FSRJDSZdBTu1nvqAItuP6zv0XzqXwTxotf4Q64E7niRsv+5rmbRTcAjSZeOG
	 69oWgG8rSmHdvL2aW4FanRks2HgcJwo8HIFxdYs5kx2iqGcvALCPO+E708aN6NpJbl
	 NP+WZpSIAtMixE6GvfOzNB1Ou+sqi+0OCSnmii47kna/ACGzXiFVxBnpOijKbAwDZe
	 M6tgBGymqa8s+xs9964ABDV/KExnWqeHyRl73eipCmfT+BrSg67ZaIw4GWpPyE0r/t
	 nbqBSM7wd/UdA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v6 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 22:34:18 +0900
Message-ID: <20261212110432.59937-1-mhiramat@kernel.org>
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
 https://lore.kernel.org/all/20261211154039.55657-1-mhiramat@kernel.org/

Changes in v6:
 - Patch 1/5: update Fixes tag to a30b85df7d59.
 - Patch 3/5: use synchronize_rcu() in disarm_all_kprobes() instead of
   holding kprobe_mutex across synchronize_rcu_tasks(), wait in
   wait_for_kprobe_optimizer_locked() in enable_kprobe() and
   __register_kprobe() when kprobes_all_disarmed is set, and serialize
   arm_all_kprobes()/disarm_all_kprobes() with kprobes_enabled_mutex.
 - Patch 4/5: reset op->queue_state to OPTPROBE_QUEUE_NONE before
   arch_optimize_kprobes() in optprobe_finalize_generation().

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
 kernel/kprobes.c                   | 309 +++++++++++++++++++++++++++----------
 16 files changed, 259 insertions(+), 122 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

