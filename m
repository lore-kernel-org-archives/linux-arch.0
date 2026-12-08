Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764918;
	b=E3Dwv1jc/JNsT8aYefk7S9hp/ZETTIJyb3O2+sKnjuo2UbI+FLYI4jwDVE0Z22HyVchj
	 WXtV7MqdYRoBV65qIE1B7H0NuUQQixo1sYF2oTO6BteBPiGt9057lLV+7XT5OKvLxuvPg
	 ZAouhUUlB3nFPvMD3vMcyV+j/Y/Vpv9t8hMfD0lLPCGhwoTmkzb2mju8laPILJnBRPW3G
	 CsS4WZertS9j56vwYZFjW+JT9EIXxzSiMsf+7+MX7LcYm74Gw3+SjxVSet/XCNnPR5MxK
	 RWXQQttYU4ZPizfa6Fghogq3PUVJkNLjIO3zP3FP4eKY9+chmscc1WosEkLFV0NQGNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764918;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=YLhIkSG/e+2IMMjLWzPmg0arWcfS9RClxVZ5HTifhd4=;
	b=2JznGS4jRtryz/UXaqKhbWuz+vcW3HaUnKrMI2eSuGdAa3es5pT3IztttD7hUl980V2+
	 3os7EZDVf3Xi9UZYGMSL+YSc6i7XrYiA//bLaC9cXp252Sp9j8HbPmBznF25wjEsPFx+m
	 HUL9jj7EuS1xTc/t08jT1qVI4sLVyD7hRGzz5P5X3yYKn5VzFiPn1GKgU49uTIMXTX6It
	 DZBg+dLbcbpChw6p4pD7+MSyJ2NSednF90hdAHQ+RdkcONraX6qon3MVLZHv+ha13JLk2
	 wm5xXKyyR3ZfVrJxpqbybzz7TphBdslMMRKBBZu/pvRkhXx8SLhfNNjuncFC3FjXPWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFdElwZ8;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 517DE606A339;
	Tue,  8 Dec 2026 21:21:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TFdElwZ8
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C29731F0092B;
	Tue,  8 Dec 2026 21:21:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764918;
	bh=YLhIkSG/e+2IMMjLWzPmg0arWcfS9RClxVZ5HTifhd4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=TFdElwZ8vgJ0kbHrECcdrQZ+WBt40JxA1R49+LNi4sCiq0U1bHlrEWi1D3fsgbRaP
	 KuQouPOH9tQVJN0EuB9GUe8ChF9uO7ysLKSaaPfiJr2M6vfcwHBO4CBBBtmK/IU6B2
	 3/RMIJSDy52P6u4BgWElxfoEcMiLal2NLMFlicTJVi0Fdf9QPCF/6mjwkN/lhKoWJv
	 EfWrq5ZQLp5Rv5i22/gQVDlrW15bh1CUxVjgBDvP4Dw8GoRaFWREm9XFMrU4qsjVo/
	 muJp409vrbp3hSGacgI+JofdUjPNCE+H0KTgxyszhJnkftciRLrFbEsArcdN8R4EPy
	 IJPEb1kVxht0w==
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
	linuxppc-dev@lists.ozlabs.org,
	Guo Ren <guoren@kernel.org>,
	linux-csky@vger.kernel.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	linux-sh@vger.kernel.org
Subject: [PATCH v4 14/31] powerpc, csky, mips, sh: Make the current accessors __always_inline
Date: Tue,  8 Dec 2026 13:20:06 -0800
Message-ID: <20261208212023.2149318-15-song@kernel.org>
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

ftrace_test_recursion_trylock() reads current->trace_recursion before
it knows whether it is safe to trace, so reading current must never be
a traced call. On powerpc, get_current() is a plain inline function. On
csky, mips and sh, current comes from the generic get_current(), which
calls current_thread_info(), and current_thread_info() is a plain inline
function. An out-of-line copy of any of these is untraced only because
inline implies notrace.

Make them __always_inline, which implies notrace. On the other
architectures that support the function tracer, current is a register
variable or get_current() is already __always_inline. No functional
change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Guo Ren <guoren@kernel.org>
Cc: linux-csky@vger.kernel.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>
Cc: Rich Felker <dalias@libc.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: linux-sh@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/csky/include/asm/thread_info.h | 2 +-
 arch/mips/include/asm/thread_info.h | 2 +-
 arch/powerpc/include/asm/current.h  | 2 +-
 arch/sh/include/asm/thread_info.h   | 2 +-
 4 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/arch/csky/include/asm/thread_info.h b/arch/csky/include/asm/thread_info.h
index fdd4f8ad45ac..a253a1e7d14d 100644
--- a/arch/csky/include/asm/thread_info.h
+++ b/arch/csky/include/asm/thread_info.h
@@ -42,7 +42,7 @@ struct thread_info {
 #define thread_saved_lr(tsk) \
 	((unsigned long)(((struct switch_stack *)(tsk->thread.sp))->r15))
 
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	unsigned long sp;
 
diff --git a/arch/mips/include/asm/thread_info.h b/arch/mips/include/asm/thread_info.h
index 2707dad260dd..9c7ad32177f6 100644
--- a/arch/mips/include/asm/thread_info.h
+++ b/arch/mips/include/asm/thread_info.h
@@ -64,7 +64,7 @@ extern struct thread_info *__current_thread_info;
 register struct thread_info *__current_thread_info __asm__("$28");
 #endif
 
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	return __current_thread_info;
 }
diff --git a/arch/powerpc/include/asm/current.h b/arch/powerpc/include/asm/current.h
index bbfb94800415..035cb715b75a 100644
--- a/arch/powerpc/include/asm/current.h
+++ b/arch/powerpc/include/asm/current.h
@@ -12,7 +12,7 @@ struct task_struct;
 #include <linux/stddef.h>
 #include <asm/paca.h>
 
-static inline struct task_struct *get_current(void)
+static __always_inline struct task_struct *get_current(void)
 {
 	struct task_struct *task;
 
diff --git a/arch/sh/include/asm/thread_info.h b/arch/sh/include/asm/thread_info.h
index 471db5173036..55b2b12c321e 100644
--- a/arch/sh/include/asm/thread_info.h
+++ b/arch/sh/include/asm/thread_info.h
@@ -63,7 +63,7 @@ struct thread_info {
 register unsigned long current_stack_pointer asm("r15") __used;
 
 /* how to get the thread information struct from C */
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	struct thread_info *ti;
 #if defined(CONFIG_CPU_HAS_SR_RB)
-- 
2.53.1-Meta

