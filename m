Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796765004;
	b=mVgw1TI6hn7UELB5zpY6wkqXYafutmWaLMxnwRQXTayAzPm6qfcaZkMacDWbm8jI2z9c
	 /tfaHsvNsqpRFRt09dIF4xzTY2YgUcS898Gxgkzun8KUcFdtqBkrua1TQMvqIHqMyRday
	 37wpwQlzkmYE+YC058hF2NVHH3r2TaXuXeBJ7LEjD/k1CTqiKxmIFu1lrjoh+4527iYCx
	 9XFVGO8Iz7UDv8f4bKcU6SkEL3BXozSL7ir9KrDvcUMR5NfQbus4U12YDYmMCp6qCyTeJ
	 kh6Lm8RtlAguJ+IBdeH7KTkIIiwL18sJYSS4rXk0oKf0UwpH8yeGIjjJZFrqtMpBhEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796765004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GK5Bv/gjWRQB3anaywiu2tcSsRZ287S09EOMI8Eb1x4=;
	b=TfdUyxNbRkVwEO7RNTjIsvzK+keTw6XSL855jz04pCrMYz50K2T7rLyNft4nawniOr1N
	 prBDLOVwZao6FHu64JjGW9mCGzWjIzhJcHltcFoEGIVcezXaKis6QhuSUnfNeKuII5zX0
	 BO02ZpwD5ja0h1m0spIeuN/tjt0/YK2u8zEK0W2M4DTRbWiupn/9PHeuGLyW4m9IV2+XY
	 ZA0UI5/gYg8rUyVxVEIUgYDguuoe9ki1g1ZMIwITUPM+ZHIxRP9rJTOoLMYNEzAVnhLqB
	 DV1loDifEszXM64e0lDCxhXde95K9+5SXjCs5p8H6m1sGbuISBuVBqX85NDdCv/cueg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfKaHITD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3017F606A32F;
	Tue,  8 Dec 2026 21:23:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YfKaHITD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 006C21F00A1B;
	Tue,  8 Dec 2026 21:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796765003;
	bh=GK5Bv/gjWRQB3anaywiu2tcSsRZ287S09EOMI8Eb1x4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=YfKaHITDehE0VMRTeKQkZIWWkCEmOO7JgP8oFDhiTORRGyyzbtAZuSLo+PpfBvc+F
	 zrK1+iDg7T1CWRp4OrLKY6SkBpxjqgGYogJLgoe/yZogJZ+KSmugCTAHrqq4bwwxnv
	 pSf3OLKnoFr86Fz9b/CT1TiVtCrXqBgXAd2NW9O4FDr0OTPbxngw9xEhFdclhZgqS7
	 m08TSJcbyFBh1rRfGFe2cT9CUI2AePc+ou5alQ0ryK0l81eB+FyMEO10ttEisUnIxe
	 C6w88wL1ei8NyFgwEw5SLxgZ48331Xv9CnlZ5ezmsCOpxXOHt1FhSoxjrxTfeZyHbm
	 5BTooZk8zA5rA==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Paul Walmsley <pjw@kernel.org>,
	Palmer Dabbelt <palmer@dabbelt.com>,
	Albert Ou <aou@eecs.berkeley.edu>,
	Alexandre Ghiti <alex@ghiti.fr>,
	linux-riscv@lists.infradead.org,
	Anup Patel <anup@brainfault.org>,
	linux-pm@vger.kernel.org
Subject: [PATCH v4 30/31] riscv: Make helpers called from noinstr code __always_inline
Date: Tue,  8 Dec 2026 13:20:22 -0800
Message-ID: <20261208212023.2149318-31-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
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

Some noinstr code calls plain inline riscv helpers at points where
tracing is not safe:

 - cpu_idle_poll() calls cpu_relax() between ct_cpuidle_enter() and
   ct_cpuidle_exit(), while RCU is not watching.

 - arch_cpu_idle() calls cpu_do_idle() while RCU is not watching.

 - __sbi_enter_domain_idle_state() calls
   sbi_is_domain_state_available() and sbi_get_domain_state() between
   ct_cpuidle_enter() and ct_cpuidle_exit().

 - do_trap_ecall_u() calls riscv_v_vstate_discard() before
   syscall_enter_from_user_mode_randomize_stack(), while RCU is not
   watching.

With clang, a riscv defconfig build has out-of-line copies of
cpu_do_idle() and riscv_v_vstate_discard(), called from these
functions. The copies are untraced only because inline implies notrace.

Make these helpers __always_inline, which implies notrace, together
with wait_for_interrupt(), which cpu_do_idle() calls, and the helpers
that riscv_v_vstate_discard() calls. The riscv irqflags helpers, which
ct_idle_exit() and cpu_idle_poll() also use while RCU is not watching,
are made __always_inline by an earlier patch in this series. No
functional change.

Cc: Paul Walmsley <pjw@kernel.org>
Cc: Palmer Dabbelt <palmer@dabbelt.com>
Cc: Albert Ou <aou@eecs.berkeley.edu>
Cc: Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-riscv@lists.infradead.org
Cc: Anup Patel <anup@brainfault.org>
Cc: linux-pm@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/riscv/include/asm/cpuidle.h        | 2 +-
 arch/riscv/include/asm/processor.h      | 2 +-
 arch/riscv/include/asm/vdso/processor.h | 2 +-
 arch/riscv/include/asm/vector.h         | 8 ++++----
 drivers/cpuidle/cpuidle-riscv-sbi.c     | 4 ++--
 5 files changed, 9 insertions(+), 9 deletions(-)

diff --git a/arch/riscv/include/asm/cpuidle.h b/arch/riscv/include/asm/cpuidle.h
index 71fdc607d4bc..edb064a8d2e5 100644
--- a/arch/riscv/include/asm/cpuidle.h
+++ b/arch/riscv/include/asm/cpuidle.h
@@ -10,7 +10,7 @@
 #include <asm/barrier.h>
 #include <asm/processor.h>
 
-static inline void cpu_do_idle(void)
+static __always_inline void cpu_do_idle(void)
 {
 	/*
 	 * Add mb() here to ensure that all
diff --git a/arch/riscv/include/asm/processor.h b/arch/riscv/include/asm/processor.h
index e9d339bcb7e9..a921c6f2675a 100644
--- a/arch/riscv/include/asm/processor.h
+++ b/arch/riscv/include/asm/processor.h
@@ -186,7 +186,7 @@ extern void start_thread(struct pt_regs *regs,
 extern unsigned long __get_wchan(struct task_struct *p);
 
 
-static inline void wait_for_interrupt(void)
+static __always_inline void wait_for_interrupt(void)
 {
 	ALT_RISCV_WFI();
 }
diff --git a/arch/riscv/include/asm/vdso/processor.h b/arch/riscv/include/asm/vdso/processor.h
index c42f95dc8811..1752eccc8dd5 100644
--- a/arch/riscv/include/asm/vdso/processor.h
+++ b/arch/riscv/include/asm/vdso/processor.h
@@ -8,7 +8,7 @@
 #include <asm/errata_list.h>
 #include <asm/insn-def.h>
 
-static inline void cpu_relax(void)
+static __always_inline void cpu_relax(void)
 {
 #ifdef __riscv_muldiv
 	int dummy;
diff --git a/arch/riscv/include/asm/vector.h b/arch/riscv/include/asm/vector.h
index 3381a535abb4..4132deed8954 100644
--- a/arch/riscv/include/asm/vector.h
+++ b/arch/riscv/include/asm/vector.h
@@ -90,7 +90,7 @@ static inline void __riscv_v_vstate_clean(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, CLEAN);
 }
 
-static inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
+static __always_inline void __riscv_v_vstate_dirty(struct pt_regs *regs)
 {
 	regs->status = __riscv_v_vstate_or(regs->status, DIRTY);
 }
@@ -105,7 +105,7 @@ static inline void riscv_v_vstate_on(struct pt_regs *regs)
 	regs->status = __riscv_v_vstate_or(regs->status, INITIAL);
 }
 
-static inline bool riscv_v_vstate_query(struct pt_regs *regs)
+static __always_inline bool riscv_v_vstate_query(struct pt_regs *regs)
 {
 	return !__riscv_v_vstate_check(regs->status, OFF);
 }
@@ -272,7 +272,7 @@ static inline void __riscv_v_vstate_restore(struct __riscv_v_ext_state *restore_
 	riscv_v_disable();
 }
 
-static inline void __riscv_v_vstate_discard(void)
+static __always_inline void __riscv_v_vstate_discard(void)
 {
 	unsigned long vl, vtype_inval = 1UL << (BITS_PER_LONG - 1);
 
@@ -300,7 +300,7 @@ static inline void __riscv_v_vstate_discard(void)
 	riscv_v_disable();
 }
 
-static inline void riscv_v_vstate_discard(struct pt_regs *regs)
+static __always_inline void riscv_v_vstate_discard(struct pt_regs *regs)
 {
 	if (riscv_v_vstate_query(regs)) {
 		__riscv_v_vstate_discard();
diff --git a/drivers/cpuidle/cpuidle-riscv-sbi.c b/drivers/cpuidle/cpuidle-riscv-sbi.c
index eacffd4c02fe..36f088556a3d 100644
--- a/drivers/cpuidle/cpuidle-riscv-sbi.c
+++ b/drivers/cpuidle/cpuidle-riscv-sbi.c
@@ -54,7 +54,7 @@ static inline void sbi_set_domain_state(u32 state)
 	data->state = state;
 }
 
-static inline u32 sbi_get_domain_state(void)
+static __always_inline u32 sbi_get_domain_state(void)
 {
 	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);
 
@@ -68,7 +68,7 @@ static inline void sbi_clear_domain_state(void)
 	data->available = false;
 }
 
-static inline bool sbi_is_domain_state_available(void)
+static __always_inline bool sbi_is_domain_state_available(void)
 {
 	struct sbi_domain_state *data = this_cpu_ptr(&domain_state);
 
-- 
2.53.1-Meta

