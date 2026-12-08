Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764993;
	b=akORGXs5vRk4MVaEDGA+Uxk2TIfszbCDrfUiXtrFamcRSITZ0VXnzRczkQEVIkm8cqPN
	 FbEfuPmbV2XDIGSlMdDnxYBTyGPfrVdOSmaLLv8p5D3M4s8xIAwu8ZWuty33Dlyc7frsS
	 sG0KE20DavLvLSdvPpM13fOoY8KiUW1jv6Je58FN9WdEh0raEqCF793WS4GyTsh4u91RP
	 bQMuGppGZT8j66CyWzVxki3zFqephIJfP8Sy/RP8Uo6bdPKVc/EUL7LQGRtMv2Foyv4Gp
	 xYpUVsQJHlh/vvmq8NriSChW7AcDfkOzwEfr7pOik/n9N5UOj9Flps1tJyzQzoJeOog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764993;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=QQ4mmJPkvwGwNEXnb1tmkv1ueSMw8Aj3pdVHPTaVx8w=;
	b=DPUlHmUudDfsS3nIGOcCUsaDf4JJ72RVhf0xdF9Yy4mfh9Wry6LwMkgdmOgGqgiMSD1U
	 +D2lFR79QX6af6l0UPwvICeg/7J+jIzaiZ+muWyndVg/ZVpmS1uQYuPoeep34h3ZOKdKJ
	 Nz3kr1bFbgFSj20RWRLfvwZBqm8bXLnnGWH2jMImk8Wp9BNn7IQd9oxNmffh+5E8yCYmg
	 afQ+MvH/6C5rJ5fZ2ypDaRdh4HOUURwxB+IpFhXP90oET45ss7DvgHHObY9oHTK4E2GDE
	 qHSo7am6Wdt8+VI0zEVFZOVegGCmlIrb5CT+JpboAwCYvV/pKQUtNColwoQG0M2AN+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9cMtXV2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 013C2606A32D;
	Tue,  8 Dec 2026 21:23:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=E9cMtXV2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3A1DD1F0092B;
	Tue,  8 Dec 2026 21:23:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764992;
	bh=QQ4mmJPkvwGwNEXnb1tmkv1ueSMw8Aj3pdVHPTaVx8w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=E9cMtXV2NecygcYlozSmBTIRFJLVt7D0A5/E1lIv0KQnntcRZRzOrqloqLU1SL4tx
	 UG4fYwLOK0RtF/hUBRIBdX/3W9DI6Py1aRyCDNEAc82Ic0EBCrZJ40DmCflfQlXR6y
	 7nHBjhIkE/crgJ/zBPNpiZkBfHTMm9G24SalZ0OUq7bsKmrrf1QFm4z03hlv1Rv7Cy
	 1ibD1U5ZuS8XKTYTYaJEfvf4LBJPsj2TS6zLNXW2ca8XKjsw3gol/hYKyh2i4e4Hk7
	 GbIr68Cm9M1u+h8KsrSJbNnPlLFqim2LgNJWTMgsu/r7AF2NkXHswZc2CVQqIHydj3
	 99zYonYNzYajQ==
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
	linux-arm-kernel@lists.infradead.org
Subject: [PATCH v4 28/31] arm64: Make the stack unwinder helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:20 -0800
Message-ID: <20261208212023.2149318-29-song@kernel.org>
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

Commit 0fbcd8abf337 ("arm64: Prohibit instrumentation on
arch_stack_walk()") made arch_stack_walk() noinstr, and made the inline
functions it calls __always_inline, so that it cannot be instrumented:
lockdep calls it through return_address(), and a kprobe on it crashed
the kernel. The helpers in <asm/stacktrace.h> and
<asm/stacktrace/common.h>, such as stackinfo_get_irq(), on_task_stack()
and unwind_consume_stack(), are still plain inline functions. With
clang, an arm64 defconfig build has out-of-line copies of several of
them, called from arch_stack_walk(), arch_stack_walk_reliable() and
arch_bpf_stack_walk(). The copies are untraced only because inline
implies notrace.

Make these helpers __always_inline, which implies notrace, as the
helpers in stacktrace.c already are. Do the same for
unwind_find_stack(), a plain static function in the same header: if
the compiler emits it out of line, it is traceable even today.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/stacktrace.h        | 18 ++++++++--------
 arch/arm64/include/asm/stacktrace/common.h | 24 +++++++++++-----------
 2 files changed, 21 insertions(+), 21 deletions(-)

diff --git a/arch/arm64/include/asm/stacktrace.h b/arch/arm64/include/asm/stacktrace.h
index 6d3280932bf5..571192b02b38 100644
--- a/arch/arm64/include/asm/stacktrace.h
+++ b/arch/arm64/include/asm/stacktrace.h
@@ -22,7 +22,7 @@ extern void dump_backtrace(struct pt_regs *regs, struct task_struct *tsk,
 
 DECLARE_PER_CPU(unsigned long *, irq_stack_ptr);
 
-static inline struct stack_info stackinfo_get_irq(void)
+static __always_inline struct stack_info stackinfo_get_irq(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(irq_stack_ptr);
 	unsigned long high = low + IRQ_STACK_SIZE;
@@ -33,13 +33,13 @@ static inline struct stack_info stackinfo_get_irq(void)
 	};
 }
 
-static inline bool on_irq_stack(unsigned long sp, unsigned long size)
+static __always_inline bool on_irq_stack(unsigned long sp, unsigned long size)
 {
 	struct stack_info info = stackinfo_get_irq();
 	return stackinfo_on_stack(&info, sp, size);
 }
 
-static inline struct stack_info stackinfo_get_task(const struct task_struct *tsk)
+static __always_inline struct stack_info stackinfo_get_task(const struct task_struct *tsk)
 {
 	unsigned long low = (unsigned long)task_stack_page(tsk);
 	unsigned long high = low + THREAD_SIZE;
@@ -50,8 +50,8 @@ static inline struct stack_info stackinfo_get_task(const struct task_struct *tsk
 	};
 }
 
-static inline bool on_task_stack(const struct task_struct *tsk,
-				 unsigned long sp, unsigned long size)
+static __always_inline bool on_task_stack(const struct task_struct *tsk,
+					  unsigned long sp, unsigned long size)
 {
 	struct stack_info info = stackinfo_get_task(tsk);
 	return stackinfo_on_stack(&info, sp, size);
@@ -61,7 +61,7 @@ static inline bool on_task_stack(const struct task_struct *tsk,
 
 DECLARE_PER_CPU(unsigned long [OVERFLOW_STACK_SIZE/sizeof(long)], overflow_stack);
 
-static inline struct stack_info stackinfo_get_overflow(void)
+static __always_inline struct stack_info stackinfo_get_overflow(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_ptr(overflow_stack);
 	unsigned long high = low + OVERFLOW_STACK_SIZE;
@@ -76,7 +76,7 @@ static inline struct stack_info stackinfo_get_overflow(void)
 DECLARE_PER_CPU(unsigned long *, sdei_stack_normal_ptr);
 DECLARE_PER_CPU(unsigned long *, sdei_stack_critical_ptr);
 
-static inline struct stack_info stackinfo_get_sdei_normal(void)
+static __always_inline struct stack_info stackinfo_get_sdei_normal(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(sdei_stack_normal_ptr);
 	unsigned long high = low + SDEI_STACK_SIZE;
@@ -87,7 +87,7 @@ static inline struct stack_info stackinfo_get_sdei_normal(void)
 	};
 }
 
-static inline struct stack_info stackinfo_get_sdei_critical(void)
+static __always_inline struct stack_info stackinfo_get_sdei_critical(void)
 {
 	unsigned long low = (unsigned long)raw_cpu_read(sdei_stack_critical_ptr);
 	unsigned long high = low + SDEI_STACK_SIZE;
@@ -105,7 +105,7 @@ static inline struct stack_info stackinfo_get_sdei_critical(void)
 #ifdef CONFIG_EFI
 extern u64 *efi_rt_stack_top;
 
-static inline struct stack_info stackinfo_get_efi(void)
+static __always_inline struct stack_info stackinfo_get_efi(void)
 {
 	unsigned long high = (u64)efi_rt_stack_top;
 	unsigned long low = high - THREAD_SIZE;
diff --git a/arch/arm64/include/asm/stacktrace/common.h b/arch/arm64/include/asm/stacktrace/common.h
index 821a8fdd31af..80a614db9263 100644
--- a/arch/arm64/include/asm/stacktrace/common.h
+++ b/arch/arm64/include/asm/stacktrace/common.h
@@ -35,7 +35,7 @@ struct unwind_state {
 	int nr_stacks;
 };
 
-static inline struct stack_info stackinfo_get_unknown(void)
+static __always_inline struct stack_info stackinfo_get_unknown(void)
 {
 	return (struct stack_info) {
 		.low = 0,
@@ -43,8 +43,8 @@ static inline struct stack_info stackinfo_get_unknown(void)
 	};
 }
 
-static inline bool stackinfo_on_stack(const struct stack_info *info,
-				      unsigned long sp, unsigned long size)
+static __always_inline bool stackinfo_on_stack(const struct stack_info *info,
+					       unsigned long sp, unsigned long size)
 {
 	if (!info->low)
 		return false;
@@ -55,7 +55,7 @@ static inline bool stackinfo_on_stack(const struct stack_info *info,
 	return true;
 }
 
-static inline void unwind_init_common(struct unwind_state *state)
+static __always_inline void unwind_init_common(struct unwind_state *state)
 {
 	state->stack = stackinfo_get_unknown();
 }
@@ -70,9 +70,9 @@ static inline void unwind_init_common(struct unwind_state *state)
  *
  * Return: a pointer to the relevant stack_info if found; NULL otherwise.
  */
-static struct stack_info *unwind_find_stack(struct unwind_state *state,
-					    unsigned long sp,
-					    unsigned long size)
+static __always_inline struct stack_info *unwind_find_stack(struct unwind_state *state,
+							    unsigned long sp,
+							    unsigned long size)
 {
 	struct stack_info *info = &state->stack;
 
@@ -99,10 +99,10 @@ static struct stack_info *unwind_find_stack(struct unwind_state *state,
  *
  * Return: 0 upon success, an error code otherwise.
  */
-static inline void unwind_consume_stack(struct unwind_state *state,
-					struct stack_info *info,
-					unsigned long sp,
-					unsigned long size)
+static __always_inline void unwind_consume_stack(struct unwind_state *state,
+						 struct stack_info *info,
+						 unsigned long sp,
+						 unsigned long size)
 {
 	struct stack_info tmp;
 
@@ -142,7 +142,7 @@ static inline void unwind_consume_stack(struct unwind_state *state,
  *
  * Return: 0 upon success, an error code otherwise.
  */
-static inline int
+static __always_inline int
 unwind_next_frame_record(struct unwind_state *state)
 {
 	struct stack_info *info;
-- 
2.53.1-Meta

