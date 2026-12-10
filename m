Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916831;
	b=zYmxEhFLy/UafEJ0GoxFB3HE9MpIjpo970mbhaF9sCExsT8GWzoQFFDyXOkaiKY68p/b
	 DWXarOXFQVEsWvfSsQB05YgIgKDCCrWtl+KkBZ/LigrYz+vk/RkfWRMzZhdCNYoJcre+h
	 Mdz9E/J/G94JOa/Rnhu3Z7U6N3muCQZRyAPaBiAJMvQVYdLiUpHnPYC9Oo2Cw1qRUUk0j
	 Q24Kh+uxrHYG2A7bh5JTPgXzYdd8kRMtUaaPP2U640bZJSlfhjWw3+GMhZxGoym9rRKiq
	 HUkZR0Q6ig1VSYmuKnMdj2TRDJLxP+06ak3XEdjoRh4sv2u4d79UzJp5eGUCLy13LZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916831;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=QUv+JjoRqzagJK/9p4Oa7ldpYcebqwDligZMPE7krzU=;
	b=a0FYrOvkQTByQVu/DEp3dn5MeqysGgbxhAG76LNovQ558oRmv8O0H8ZoI6eMwvdNNEJG
	 ayDlfPXlJWrI2zJ+cL8EuKyU9Vs7Yjb+Db5wupSncAGfQzNmE11jh92KEpJbVzoRY/ibT
	 EA60RdJzN9QoZhCJij8lJYX86zWj5BKRa//vN4vtYQOerihBlDVYt/+iMHFWIRAhiuCGd
	 J6E1t/m2aUT5un+SxeLqXHb/uqjkTHc5xxkzDB9b+rArN3y2lsFXjyDYWOJb3Q0+ofbgP
	 4FtTiXCaCFwdT946/KNK17fLS3qUKmTgAIjENc1hDJyp5Z+RCWnXY4EUtGtem4OLqBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXvywMw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76D02606A31A;
	Thu, 10 Dec 2026 15:33:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PSXvywMw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C51531F00A12;
	Thu, 10 Dec 2026 15:33:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916831;
	bh=QUv+JjoRqzagJK/9p4Oa7ldpYcebqwDligZMPE7krzU=;
	h=From:To:Cc:Subject:Date;
	b=PSXvywMwhHEQoYpnel6c2pX4rSzeWHxCGZHTojHcOPQtfBjYanf5Lnspvcx9bbUA0
	 0UsI2hqc3A/FxPHQI142Ktp8JOpkGF8o6mYkzcBonu/BfK947TDLz7v4GKQK+sCKZZ
	 NsENNWAdseKnWSADm6rpd5pv95ohGyAyUrDAzg8O8REp4VGZVSvellD8Xl1Ba8D6rc
	 ORnpdChjWSI/I1Qv3L2eMiTt9z4F6X4vg+Zb5tfXZyoH+aO22DiE5wgvvXOkRpj4pE
	 4lZJeWuxh579r1Z6PUWwXPdJCb9pP5jnhTRrE8KeAmGSIbDlqxpzczOCWfyu90VevA
	 7OzJcFq7mYjvA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v3 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 00:33:48 +0900
Message-ID: <20261210152924.65352-1-mhiramat@kernel.org>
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
optprobe (`kernel/kprobes.c`), followed by O(1) optprobe queue-state
tracking and inlining of dummy `arch_trampoline_kprobe()` definitions.
These issues were found while formally modeling and verifying the
kprobes/optprobe state machine in Lean 4.

Here is the previous version:
 https://lore.kernel.org/all/20261209133028.65491-1-mhiramat@kernel.org/

Changes in v3:
 - Patch 2/5: guard kprobes_all_disarmed with !arch_trampoline_kprobe()
   in do_unoptimize_kprobes() and unoptimize_kprobe(); also force
   unoptimize/disarm in reuse_unused_kprobe() when kprobe_disabled(p)
   && p->post_handler is set.
 - Patch 3/5: check !kprobe_disabled(kp) before smp_rmb() and
   READ_ONCE(kprobes_all_disarmed) && !arch_trampoline_kprobe(p) in
   opt_pre_handler(); add NOKPROBE_SYMBOL(arch_trampoline_kprobe) on
   x86.
 - Add patch 5/5 to introduce CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE and
   inline dummy arch_trampoline_kprobe() implementations.

Summary of changes:

1. Cool optprobes when dequeuing from `optimizing_list` in
   `unoptimize_kprobe()`, and promote already-unused `cooling_list`
   entries to `freeing_list` on dispatch for single-grace-period
   reclamation.

2. Fix `reuse_unused_kprobe()`, `do_unoptimize_kprobes()`, and
   `unoptimize_kprobe()` when kprobes are globally disarmed or when the
   reused probe cannot stay optimized, preserving PowerPC's trampoline
   kprobe and disabled-first perf/tracefs reuse without calling
   `arch_disarm_kprobe()` twice.

3. Clear `KPROBE_FLAG_DISABLED` on the target probe (or aggregator) in
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, and guard
   `opt_pre_handler()` with `smp_rmb()`, `READ_ONCE(kprobes_all_disarmed)`,
   and `!arch_trampoline_kprobe(p)`.

4. Track optprobe queue membership in `struct optimized_kprobe` so
   `optprobe_queued_*()` checks are O(1) instead of scanning all
   generation lists.

5. Introduce `CONFIG_HAVE_ARCH_TRAMPOLINE_KPROBE` so architectures
   without a kprobe-based trampoline inline `arch_trampoline_kprobe()`
   as `return 0`.

The patch 1-3 are actual bugfixes, and patch 4 and 5 are follow-up
patches for performance. So the last 2 will not go to fixes branch.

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
 kernel/kprobes.c                   | 269 ++++++++++++++++++++---------
 16 files changed, 216 insertions(+), 125 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

