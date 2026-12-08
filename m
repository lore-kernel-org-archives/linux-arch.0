Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764987;
	b=BN2aH8He3Dv2hRIHkPzIlo2W/uZ9OMWO2d3Yg9EJ4PSdrOxxlOrE3U1YlS9rKURM65HT
	 b74uHvnqKQpbIuk6KeYcWp8QBepjg80E46pU1CfBji/VrLm6iMA3olW+v93cGxOkAWSe7
	 ibNGPp2zHrsxRchrLgKsudaJqbxErA1Zy10vcCphRcEhA8qiwG7e1FxZIa2ygMwCtUeU8
	 6ChWMimQePKTiE6itXPRGyN8BeMIRVzdGDr8a7G21Vm2zY5TSVxH8ecj0Xwaq+NNuDzXQ
	 XDpVIy/ESU6oIpzLm4JqmwIxmaOx8Ckx1/HDtYySXtLVCGqr2VG3IxvYO+UHDd/mpIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764987;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=A/rtSsYysUJ3+4gIFGmBvAiPnThOCQKWoZiCBaMqZL0=;
	b=eGdLLfbHCHk9X5advVx3B/Gtcuh57jeEf9sj6gQwh6KobGWFt01IXSBkqNP8fvtY6SBU
	 vJKAKAd6aOCh1BDajyKdc81Nsy1WCrkfES2rvaKthHYNmOUOPvM4jZpQX8EYZ/4hjr3ls
	 G7lmiOCkw/dNxsVgPdL3IcM6QN73VUYwqa2X05ZjZAVHdWsPhOIHuanqCo7MpAVLlRpcB
	 GHSpMhNcnVuCZldUOTyPBIS11RdYanPUsBhZkNBu9+2iZqD8+rXDGDnDJ8rs1Bgz+rnrI
	 0eSqzvNMbt5Dowl43cCVvNn9FBb6T5IhC5UWZl+Lzrk4fwN3NkYHTZHPpBu8EM/UEIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW2p8VYe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85217606A32D;
	Tue,  8 Dec 2026 21:23:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cW2p8VYe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E22561F00A11;
	Tue,  8 Dec 2026 21:23:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764987;
	bh=A/rtSsYysUJ3+4gIFGmBvAiPnThOCQKWoZiCBaMqZL0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cW2p8VYej5CIYeuAS7RBoIBiOJvpNd3YqCL9rQSAwFpRdY5Vz/bmeHsT1siP+DqKe
	 mVE6CLhHpDCdqA/S/Qg445KAvWaWonsvSRw0ZjEgSYs0Hgs8iulTzVCFWLXumdMuLQ
	 NY+ElZaTV8oGYLtQ/B46BbzH0tAqRjrVRZwH8y8lnyyhCXZReSOrD8l3CP8+g8U1W8
	 7x1UJgLb4UtxA5f/V+9gABVbI4qPX4kU0b7L6XRGjQJ7cSrsZwGHtwvG4gEEsK3L9z
	 ulyV6VejkiYAzb/w4ALMyIcd9JRkFQPiUD3qweuDePJJDFJwR/pNznMR/bB36F+DYR
	 8hNBwJROkMDWw==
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
	Catalin Marinas <catalin.marinas@arm.com>,
	Will Deacon <will@kernel.org>,
	linux-arm-kernel@lists.infradead.org,
	Marc Zyngier <maz@kernel.org>
Subject: [PATCH v4 27/31] arm64: Make helpers called from noinstr code __always_inline
Date: Tue,  8 Dec 2026 13:20:19 -0800
Message-ID: <20261208212023.2149318-28-song@kernel.org>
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

Some arm64 noinstr code calls plain inline helpers at points where
tracing is not safe:

 - el0_ia(), el0_pc(), el0_breakpt() and el0_softstp() call
   is_ttbr0_addr(), which reads TCR_EL1 with read_tcr() to compute
   TASK_SIZE, and arm64_apply_bp_hardening(), which reads the per-CPU
   offset with __kern_my_cpu_offset(). el0_pc() also calls
   instruction_pointer(). This runs before arm64_enter_from_user_mode(),
   while RCU is not watching.

 - __sdei_handler() calls system_uses_hw_pan(), cpu_has_pan(),
   arm64_kernel_unmapped_at_el0() and __kern_my_cpu_offset() before
   irqentry_nmi_enter(). el1h_64_error_handler() calls
   local_daif_restore() before irqentry_nmi_enter(), and with
   CONFIG_ARM64_DEBUG_PRIORITY_MASKING, local_daif_restore() calls
   system_has_prio_mask_debugging().

 - The context tracking code, irqentry_nmi_enter() and
   irqentry_nmi_exit() use __kern_my_cpu_offset() for per-CPU accesses
   while RCU is not watching, and the noinstr sched_clock() read
   functions raw_counter_get_cntpct_stable() and
   raw_counter_get_cntvct_stable() use it too.

 - The alternative callback kvm_patch_ich_vtr_el2() calls
   is_hyp_mode_available(), which calls is_pkvm_initialized().

 - With CONFIG_ARM64_PSEUDO_NMI, cpu_do_idle() saves the priority mask
   with gic_read_pmr() while RCU is not watching.

 - cpu_idle_poll() calls cpu_relax() between ct_cpuidle_enter() and
   ct_cpuidle_exit(), while RCU is not watching. The other function it
   calls there, tick_check_broadcast_expired(), is noinstr.

With clang, an arm64 defconfig build has out-of-line copies of these
helpers, called from the functions above, because clang does not inline
a plain inline function without __no_profile into a noinstr or
__cpuidle caller. The copies are untraced only because inline implies
notrace.

Make them __always_inline, which implies notrace. This also keeps their
code in the noinstr and __cpuidle callers, outside the reach of kprobes
and of the sanitizers, as on x86. __kern_my_cpu_offset() is already
__always_inline after an earlier patch in this series. No functional
change.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Cc: Marc Zyngier <maz@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/arch_gicv3.h     | 2 +-
 arch/arm64/include/asm/cpufeature.h     | 6 +++---
 arch/arm64/include/asm/memory.h         | 2 +-
 arch/arm64/include/asm/mmu.h            | 2 +-
 arch/arm64/include/asm/ptrace.h         | 2 +-
 arch/arm64/include/asm/vdso/processor.h | 2 +-
 arch/arm64/include/asm/virt.h           | 4 ++--
 7 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/arm64/include/asm/arch_gicv3.h b/arch/arm64/include/asm/arch_gicv3.h
index 3dcb7b8309d9..adeb32c1510a 100644
--- a/arch/arm64/include/asm/arch_gicv3.h
+++ b/arch/arm64/include/asm/arch_gicv3.h
@@ -125,7 +125,7 @@ static inline void gic_write_bpr1(u32 val)
 	write_sysreg_s(val, SYS_ICC_BPR1_EL1);
 }
 
-static inline u32 gic_read_pmr(void)
+static __always_inline u32 gic_read_pmr(void)
 {
 	return read_sysreg_s(SYS_ICC_PMR_EL1);
 }
diff --git a/arch/arm64/include/asm/cpufeature.h b/arch/arm64/include/asm/cpufeature.h
index 7d7b8eb7f72f..20c240fa0970 100644
--- a/arch/arm64/include/asm/cpufeature.h
+++ b/arch/arm64/include/asm/cpufeature.h
@@ -774,7 +774,7 @@ static __always_inline bool system_supports_fpsimd(void)
 	return alternative_has_cap_likely(ARM64_HAS_FPSIMD);
 }
 
-static inline bool system_uses_hw_pan(void)
+static __always_inline bool system_uses_hw_pan(void)
 {
 	return alternative_has_cap_unlikely(ARM64_HAS_PAN);
 }
@@ -845,7 +845,7 @@ static inline bool system_supports_mte(void)
 	return alternative_has_cap_unlikely(ARM64_MTE);
 }
 
-static inline bool system_has_prio_mask_debugging(void)
+static __always_inline bool system_has_prio_mask_debugging(void)
 {
 	return IS_ENABLED(CONFIG_ARM64_DEBUG_PRIORITY_MASKING) &&
 	       system_uses_irq_prio_masking();
@@ -955,7 +955,7 @@ static inline bool cpu_has_hw_af(void)
 						ID_AA64MMFR1_EL1_HAFDBS_SHIFT);
 }
 
-static inline bool cpu_has_pan(void)
+static __always_inline bool cpu_has_pan(void)
 {
 	u64 mmfr1 = read_cpuid(ID_AA64MMFR1_EL1);
 	return cpuid_feature_extract_unsigned_field(mmfr1,
diff --git a/arch/arm64/include/asm/memory.h b/arch/arm64/include/asm/memory.h
index a2b7a33966ff..dfed753bb195 100644
--- a/arch/arm64/include/asm/memory.h
+++ b/arch/arm64/include/asm/memory.h
@@ -223,7 +223,7 @@
 #include <asm/sections.h>
 #include <asm/sysreg.h>
 
-static inline u64 __pure read_tcr(void)
+static __always_inline u64 __pure read_tcr(void)
 {
 	u64  tcr;
 
diff --git a/arch/arm64/include/asm/mmu.h b/arch/arm64/include/asm/mmu.h
index 5e1211c540ab..406e4faaf370 100644
--- a/arch/arm64/include/asm/mmu.h
+++ b/arch/arm64/include/asm/mmu.h
@@ -55,7 +55,7 @@ typedef struct {
  */
 #define ASID(mm)	(atomic64_read(&(mm)->context.id) & 0xffff)
 
-static inline bool arm64_kernel_unmapped_at_el0(void)
+static __always_inline bool arm64_kernel_unmapped_at_el0(void)
 {
 	return alternative_has_cap_unlikely(ARM64_UNMAP_KERNEL_AT_EL0);
 }
diff --git a/arch/arm64/include/asm/ptrace.h b/arch/arm64/include/asm/ptrace.h
index ad0ad30b36cd..7e054b410824 100644
--- a/arch/arm64/include/asm/ptrace.h
+++ b/arch/arm64/include/asm/ptrace.h
@@ -360,7 +360,7 @@ static inline unsigned long regs_get_kernel_argument(struct pt_regs *regs,
 struct task_struct;
 int valid_user_regs(struct user_pt_regs *regs, struct task_struct *task);
 
-static inline unsigned long instruction_pointer(struct pt_regs *regs)
+static __always_inline unsigned long instruction_pointer(struct pt_regs *regs)
 {
 	return regs->pc;
 }
diff --git a/arch/arm64/include/asm/vdso/processor.h b/arch/arm64/include/asm/vdso/processor.h
index 7abb0cc81cd6..2bda37668570 100644
--- a/arch/arm64/include/asm/vdso/processor.h
+++ b/arch/arm64/include/asm/vdso/processor.h
@@ -7,7 +7,7 @@
 
 #ifndef __ASSEMBLER__
 
-static inline void cpu_relax(void)
+static __always_inline void cpu_relax(void)
 {
 	asm volatile("yield" ::: "memory");
 }
diff --git a/arch/arm64/include/asm/virt.h b/arch/arm64/include/asm/virt.h
index a5bde8cc5df5..65b3d63f5fd6 100644
--- a/arch/arm64/include/asm/virt.h
+++ b/arch/arm64/include/asm/virt.h
@@ -88,7 +88,7 @@ bool is_kvm_arm_initialised(void);
 
 DECLARE_STATIC_KEY_FALSE(kvm_protected_mode_initialized);
 
-static inline bool is_pkvm_initialized(void)
+static __always_inline bool is_pkvm_initialized(void)
 {
 	return IS_ENABLED(CONFIG_KVM) &&
 	       static_branch_likely(&kvm_protected_mode_initialized);
@@ -104,7 +104,7 @@ static inline bool pkvm_force_reclaim_guest_page(phys_addr_t phys)
 #endif
 
 /* Reports the availability of HYP mode */
-static inline bool is_hyp_mode_available(void)
+static __always_inline bool is_hyp_mode_available(void)
 {
 	/*
 	 * If KVM protected mode is initialized, all CPUs must have been booted
-- 
2.53.1-Meta

