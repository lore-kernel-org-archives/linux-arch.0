Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764951;
	b=4rcTeC5WDp5pEr4t8u+7PhatPLX4GmbypqgsehK2MWeRmXlKYsFzPtq4Zntm7j4mI2Et
	 sY5Tnvh8UHKa9XiKlNdCIRtseP7P+tOMHs8Dn4BWcR1iexiOCLUqo/F8ZqyBAUQBDmx3b
	 cHxzaU3uiIX2baEAIIDueFeAxxpA0ZhpHpWrpwGSYSTYABr6ptk6BVN1ktvefk9bQ2ZM/
	 6VKSxA7+HguVeiAZhsIzyeRNRX5RDuYt8Euc67dGSOBdRNy+UzuFO+e1W4fNW5Yf5alru
	 AZB/OPb82/QswksebwPZs3lTYz0Mlu2nv9cQ6DW9UDoaFI3qWV6UddJTLZYY+Vrulgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764951;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YPxkVz6acjgqKtCT0ZnPhSwGMVhQHS3MUelgJIY3Yvw=;
	b=x2U5h1WeCVeEUkn9F8Y32he1AoPqrZwK1nc3RE79cLNgu0r0B1lLUhQQDO+7u6/mqNEf
	 AacwVuB65WCySeMixzzT42l/FwhScvEaSB9tEdh5uVw1BmvByezJERXzr2VLZirB25f8K
	 3XpBBFU9LaSaPE5G39I7MZhaJUhHA1pM9pnTt+qXs6U9mjRJHiu3e8IpBjascIoY0KXsb
	 SvYaLOfdOJ+SMNA2FQYXhGLwVN2bvnYK9gs9JP9J5Er1BrBNEvAi2vdsAH0gbb0Z7X4ja
	 ZxG0Ms86hZPRnzj79YEEKY4jMlc/O/AVw21yMLqWkPWPAXNFBvKuVAQoqAbZ6HNn7EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8J03KZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20331606A32F;
	Tue,  8 Dec 2026 21:22:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Eg8J03KZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 641CD1F00A06;
	Tue,  8 Dec 2026 21:22:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764951;
	bh=YPxkVz6acjgqKtCT0ZnPhSwGMVhQHS3MUelgJIY3Yvw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Eg8J03KZ8Iax4r2eWCx1G+MRSu/gL1myL2+5UmBRzOVosswZ3qB74sjgrpzYs9qn1
	 8Oxz+BZq3oIT9V0LB7gylwhv5k0S1vhBg7FkYFoQn+FLOHXIlpyHCTNxnzhVWJ0yMI
	 rAEd3Cs4oyF8ruzqwOuoXMti5SwjQVbfNylWdoL3RO/FG8ScF0nc/8Ec50Ln9ORorp
	 w/J8IVrC2gBR6vaaHKWjCs8l/8yhFx0e2EGTNIbBGVOxUDqpo2xOLmhYqxH2ckgPy/
	 +Wk/k4O6td3U09Qq6goyG6r0GxR3RB1xBAz6wIuj4RCNYgv3Pb1wgIg6bH074eJ9bH
	 K8mFo0vs9m0JQ==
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
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org
Subject: [PATCH v4 20/31] powerpc: Make the NMI ftrace state helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:12 -0800
Message-ID: <20261208212023.2149318-21-song@kernel.org>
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

The powerpc NMI handlers are notrace. They turn off ftrace for the CPU
in arch_interrupt_nmi_enter_prepare(), which may run in real mode.
Before that, it calls is_implicit_soft_masked(), __hard_RI_enable(),
nmi_disables_ftrace() and this_cpu_get_ftrace_enabled(), and then
this_cpu_set_ftrace_enabled(). On the way out, before ftrace is turned
back on, arch_interrupt_nmi_exit_prepare() calls regs_irqs_disabled()
and nmi_disables_ftrace(). These are plain inline functions, so an
out-of-line copy of any of them is untraced only because inline implies
notrace.

Make them __always_inline, which implies notrace, together with
this_cpu_disable_ftrace() and this_cpu_enable_ftrace(), which also
switch ftrace for the CPU.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/powerpc/include/asm/entry-common.h | 14 +++++++-------
 arch/powerpc/include/asm/ftrace.h       |  8 ++++----
 arch/powerpc/include/asm/hw_irq.h       |  6 +++---
 3 files changed, 14 insertions(+), 14 deletions(-)

diff --git a/arch/powerpc/include/asm/entry-common.h b/arch/powerpc/include/asm/entry-common.h
index 8e91489fdf2b..037a9b86eb1a 100644
--- a/arch/powerpc/include/asm/entry-common.h
+++ b/arch/powerpc/include/asm/entry-common.h
@@ -31,7 +31,7 @@ unsigned long search_kernel_restart_table(unsigned long addr);
 
 DECLARE_STATIC_KEY_FALSE(interrupt_exit_not_reentrant);
 
-static inline bool is_implicit_soft_masked(struct pt_regs *regs)
+static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 {
 	if (user_mode(regs))
 		return false;
@@ -53,7 +53,7 @@ static inline unsigned long search_kernel_restart_table(unsigned long addr)
 	return 0;
 }
 
-static inline bool is_implicit_soft_masked(struct pt_regs *regs)
+static __always_inline bool is_implicit_soft_masked(struct pt_regs *regs)
 {
 	return false;
 }
@@ -303,7 +303,7 @@ struct interrupt_nmi_state {
 #endif
 };
 
-static inline bool nmi_disables_ftrace(struct pt_regs *regs)
+static __always_inline bool nmi_disables_ftrace(struct pt_regs *regs)
 {
 	/* Allow DEC and PMI to be traced when they are soft-NMI */
 	if (IS_ENABLED(CONFIG_PPC_BOOK3S_64)) {
@@ -320,8 +320,8 @@ static inline bool nmi_disables_ftrace(struct pt_regs *regs)
 	return true;
 }
 
-static inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
-						    struct interrupt_nmi_state *state)
+static __always_inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
+							     struct interrupt_nmi_state *state)
 {
 #ifdef CONFIG_PPC64
 	state->irq_soft_mask = local_paca->irq_soft_mask;
@@ -358,8 +358,8 @@ static inline void arch_interrupt_nmi_enter_prepare(struct pt_regs *regs,
 #endif
 }
 
-static inline void arch_interrupt_nmi_exit_prepare(struct pt_regs *regs,
-						   struct interrupt_nmi_state *state)
+static __always_inline void arch_interrupt_nmi_exit_prepare(struct pt_regs *regs,
+							    struct interrupt_nmi_state *state)
 {
 	/*
 	 * nmi does not call nap_adjust_return because nmi should not create
diff --git a/arch/powerpc/include/asm/ftrace.h b/arch/powerpc/include/asm/ftrace.h
index 5984eaa75ce8..2aeeb9b027ef 100644
--- a/arch/powerpc/include/asm/ftrace.h
+++ b/arch/powerpc/include/asm/ftrace.h
@@ -112,23 +112,23 @@ static inline bool arch_syscall_match_sym_name(const char *sym, const char *name
 #if defined(CONFIG_PPC64) && defined(CONFIG_FUNCTION_TRACER)
 #include <asm/paca.h>
 
-static inline void this_cpu_disable_ftrace(void)
+static __always_inline void this_cpu_disable_ftrace(void)
 {
 	get_paca()->ftrace_enabled = 0;
 }
 
-static inline void this_cpu_enable_ftrace(void)
+static __always_inline void this_cpu_enable_ftrace(void)
 {
 	get_paca()->ftrace_enabled = 1;
 }
 
 /* Disable ftrace on this CPU if possible (may not be implemented) */
-static inline void this_cpu_set_ftrace_enabled(u8 ftrace_enabled)
+static __always_inline void this_cpu_set_ftrace_enabled(u8 ftrace_enabled)
 {
 	get_paca()->ftrace_enabled = ftrace_enabled;
 }
 
-static inline u8 this_cpu_get_ftrace_enabled(void)
+static __always_inline u8 this_cpu_get_ftrace_enabled(void)
 {
 	return get_paca()->ftrace_enabled;
 }
diff --git a/arch/powerpc/include/asm/hw_irq.h b/arch/powerpc/include/asm/hw_irq.h
index f5ae8cab7630..6a03abfff756 100644
--- a/arch/powerpc/include/asm/hw_irq.h
+++ b/arch/powerpc/include/asm/hw_irq.h
@@ -97,7 +97,7 @@ static inline void __hard_EE_RI_disable(void)
 		mtmsr(mfmsr() & ~(MSR_EE | MSR_RI));
 }
 
-static inline void __hard_RI_enable(void)
+static __always_inline void __hard_RI_enable(void)
 {
 	if (IS_ENABLED(CONFIG_BOOKE))
 		return;
@@ -393,7 +393,7 @@ static inline void do_hard_irq_enable(void)
 	__hard_irq_enable();
 }
 
-static inline bool regs_irqs_disabled(struct pt_regs *regs)
+static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
 {
 	return (regs->softe & IRQS_DISABLED);
 }
@@ -466,7 +466,7 @@ static __always_inline bool arch_irqs_disabled(void)
 
 #define hard_irq_disable()		local_irq_disable()
 
-static inline bool regs_irqs_disabled(struct pt_regs *regs)
+static __always_inline bool regs_irqs_disabled(struct pt_regs *regs)
 {
 	return !(regs->msr & MSR_EE);
 }
-- 
2.53.1-Meta

