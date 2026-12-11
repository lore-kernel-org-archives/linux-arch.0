Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796978052;
	b=qV34siOD+6G04wBrVIhBiJMseuDd0bGk35+/o9Q9XIC3S604qFwP9SK5bZEgFnJ+8+Lf
	 99xU4mB4nLIIICl0SEI3Wxi4G/4UNvo3eEhh7rmq6wnEHhGuAJQGO2Vb+84ziDTFHG+oD
	 q0lRgXl+EoGYD+BV6qDzWLg0yRocs4YKJuwJ54kp8p/ajdrbxEX0BKI2xeBZr57wYFIGp
	 eXqteCYgd77B6wEDHEaWbuigCQGzyevca9jl9nJEFZN5H9QRYtuybQvLl6nimRMAr8jxC
	 kz+CqNQ/lOOKVd8bTjKjidGIvyHWpVrRkF7pbkI9vuVw1ozL/jQ0tnzQqi+qgB6Up7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796978052;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=dnspEFAKeAY2Cjls9chL0k1OPbqlNEZDvtdbMMzf1Vk=;
	b=bFYfzlxxKG9Fylv8ve52Pmip7hUsZI9nReUbJVhhQsL3BDir7TxGNuMrk7hWLkcehBiN
	 fvJvlhROTGp+oI9Thdw6aprZK9D6lUfGNpb4oCiq9w6AfeTuJ8D7gcRpNNxBM1iBAwXk4
	 Wgv9oWqRtM2SvHyuFdKJmWtrqaIYGOnHmukkFp2RFCFpmPpJp7bbqItCtmwDS8Hd8nKw+
	 iHfR/P4OOjPPFSvqcIJPhXkBdPqZHOgrs51qGjde/QlfEx+CxAHgPaTCCkr1Njy3fqVcw
	 inDrUwMa2H8hYgefcN/2l+AVa8E7lQsliZGwad7+UNDwf5bF8z7g+kxhmeu44Y+H4nA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elNd849b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6CCB60A2610;
	Fri, 11 Dec 2026 08:34:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=elNd849b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BF6F21F00A07;
	Fri, 11 Dec 2026 08:34:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796978052;
	bh=dnspEFAKeAY2Cjls9chL0k1OPbqlNEZDvtdbMMzf1Vk=;
	h=From:To:Cc:Subject:Date;
	b=elNd849bWOGyD6oYcNOej9xIx3HJubYQYZL09ORr2IbgjnqV7oIxikEbxONi/Mx+G
	 E8vrMEJ/z6x1MY1+cnxSVv5ypBytDQOmduTSp8ty0CGtapEIrn0KBy5D5jAWehgvBi
	 fl3+K47GsOEwC1sBGrRl4RHlOJIxrTAwUr/IualGFQld25s8vusK4fFxDQZPXyMcpV
	 VQAw6l/c2CcexuSA7PuFA6lRmrEfDA5jDgv1qwmq6SGkwE6nvxzAL8UEZVgWpTPA8r
	 dL5p13G9XrjB4AQjQ5i2JiTrlbUJ8JEVSCY6XI7Pt3nTrcm9z7Yummh/kYgTUez4Xb
	 gxf43xP55apzg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Naveen N Rao <naveen@kernel.org>, "David S. Miller" <davem@davemloft.net>, linux-trace-kernel@vger.kernel.org
Cc: linux-kernel@vger.kernel.org, x86@kernel.org, "Steven Rostedt" <rostedt@goodmis.org>, linux-arch@vger.kernel.org, linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v4 0/5] kprobes: Fix optprobe cooling, reuse, and enable_kprobe() when disarmed
Date: Fri, 11 Dec 2026 17:34:08 +0900
Message-ID: <20261210225710.74479-1-mhiramat@kernel.org>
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
 https://lore.kernel.org/all/20261210152924.65352-1-mhiramat@kernel.org/

Changes in v4:
 - Patch 3/5: flush cur->unoptimizing_list synchronously in
   disarm_all_kprobes() via flush_unoptimizing_kprobes() before
   releasing kprobe_mutex in wait_for_kprobe_optimizer_locked(),
   closing both the enable_kprobe() and register_aggr_kprobe() races
   without modifying opt_pre_handler() or arch/x86/kernel/kprobes/core.c.
 - Patch 5/5: update commit message to drop the reference to
   opt_pre_handler().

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
   `enable_kprobe()` even when `kprobes_all_disarmed` is true, and
   synchronously flush `cur->unoptimizing_list` in `disarm_all_kprobes()`
   before releasing `kprobe_mutex` in `wait_for_kprobe_optimizer_locked()`.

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
 kernel/kprobes.c                   | 284 +++++++++++++++++++++--------
 16 files changed, 235 insertions(+), 121 deletions(-)


base-commit: be4c8222d931dc63b69d242b843b44b46fa0b193
-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

