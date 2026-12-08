Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764897;
	b=NL7x7MrpAZsJQy8jqjsyFTvnVVcc2V+EwcSycGNf2d5YmVy17ebrm708iA/5yyDnV6BQ
	 E/VudKNt3sbVa3C5Yxqs7l6dgNOVdxwHxT9DaMrVN5vWE6HZyyI+NO9pH9t/NBAjYF0fw
	 qsNuYw5XgkcduAojjcWlC3gJh6OGahO6X7e4fAmq+vvbVkIGVGMcymY9Bxl+0pS1DFIrr
	 0H3RnfwCbk3xL3dXtLoIrj6EZm7BfjY5S8IGjX7GDB5IiJyIR1AQ5WNPuNl87idDBTkSj
	 sQQxyeAKt/SIeiNK2NXwgm+PZxO+l4D6/QUedDVTOFuS55BngJYuAo7FifGhBU8gtgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764897;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cT+WYq7y8Ao9EocqVjYCYqjqyezE2IxUdJp0YLYg7qQ=;
	b=w/Q2/ZBMO9fE5pGcNHfwxtKjTai9NOrt2zxhIgXj9rVKyJ3yViGotO2Kk1EV4aEG3kXq
	 a0P5iTYrlXmBqqyssFdTmQh1deEQvhGyYDTEJlOG/SlFM0Fajnkc5gtjbSKuTv2Tiyygm
	 DZngNMaxG37X9kPauVWUwR22p0O1v1xDFp2ydrnnKMi+oHaGU9tKemPkdEwwHQJLVXdc2
	 jrdvEwd1PDraB1X0g8Z+Pr9+M7HCySXH6zkuR6Vq4vMgCcOP9Fb7Qt3KeYUFjjaTngKr0
	 KiV4EGTTaJcYQg+hq2FBt+tlDY2j/RP8ODlpcBVRU8QCKEZBs1ri7KxTPldPNk51wng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rqu+xd99;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07D48606A32F;
	Tue,  8 Dec 2026 21:21:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Rqu+xd99
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 69F0C1F00A15;
	Tue,  8 Dec 2026 21:21:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764896;
	bh=cT+WYq7y8Ao9EocqVjYCYqjqyezE2IxUdJp0YLYg7qQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Rqu+xd99ijmL67/TKHwSWqce5F2Fc//YxtrWG6loObaxjKx8biJR3DKyIcnDo/xa1
	 Pcfx2j/PCmDwfOZRUf19bVi8O5kMmLo0JMF2dKqi+xl91D32/LfSrYDUiNLiOmjtGo
	 F8UJR4UI3P4YWz2vkV5JG4NU4o//CiQiBZKtS86KBV0YXqEtiUw2uV0VWt9oFY/nlS
	 yo1VJvvU5KRf5Fq+CWpcbQLmiA3mNWl27sfbKgEx7tDXVQT1Iv2lvYi9cz73fk3V2/
	 pTknH1xk4hXn4ECBYYZIZ9g5ah27MJdNMlRK1wOxRKg3KC02ax/B39BBa64WJgiNoY
	 mjEUgdLOEtCDg==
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
	Russell King <linux@armlinux.org.uk>,
	linux-arm-kernel@lists.infradead.org,
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>,
	linux-mips@vger.kernel.org,
	Yoshinori Sato <ysato@users.sourceforge.jp>,
	Rich Felker <dalias@libc.org>,
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
	linux-sh@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Subject: [PATCH v4 10/31] arm, mips, sh: Make the atomic helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:02 -0800
Message-ID: <20261208212023.2149318-11-song@kernel.org>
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

With CONFIG_NEED_SRCU_NMI_SAFE, which is set on architectures that
select HAVE_NMI but not ARCH_HAS_NMI_SAFE_THIS_CPU_OPS, the Tree SRCU
__srcu_read_lock_fast() and __srcu_read_unlock_fast() count readers
with atomic_long_inc(). They are notrace because tracepoints use them
through srcu_read_lock_fast_notrace(). On arm, mips and sh, the atomic
helpers they end up in are plain inline functions, as are prefetchw(),
which the ARMv7 SMP atomics call, and raw_smp_processor_id() on mips,
which raw_cpu_ptr() uses there. sh with CONFIG_CPU_J2 uses the
generic_atomic_*() helpers from <asm-generic/atomic.h>, which call the
sh __cmpxchg() and the J2 __cmpxchg_u32(). An out-of-line copy of any
of them is untraced only because inline implies notrace.

Make them __always_inline, which implies notrace, as the atomic helpers
already are on x86, arm64, riscv and s390, and as the powerpc and
loongarch ones are made by the previous patches. No functional change.

Cc: Russell King <linux@armlinux.org.uk>
Cc: linux-arm-kernel@lists.infradead.org
Cc: Thomas Bogendoerfer <tsbogend@alpha.franken.de>
Cc: linux-mips@vger.kernel.org
Cc: Yoshinori Sato <ysato@users.sourceforge.jp>
Cc: Rich Felker <dalias@libc.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>
Cc: linux-sh@vger.kernel.org
Cc: Arnd Bergmann <arnd@arndb.de>
Cc: Will Deacon <will@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm/include/asm/atomic.h     | 43 +++++++++++++++++--------------
 arch/arm/include/asm/processor.h  |  2 +-
 arch/mips/include/asm/atomic.h    |  8 +++---
 arch/mips/include/asm/smp.h       |  2 +-
 arch/sh/include/asm/atomic-grb.h  |  7 ++---
 arch/sh/include/asm/atomic-irq.h  |  7 ++---
 arch/sh/include/asm/atomic-llsc.h |  7 ++---
 arch/sh/include/asm/cmpxchg-cas.h |  2 +-
 arch/sh/include/asm/cmpxchg.h     |  2 +-
 include/asm-generic/atomic.h      | 16 +++++++-----
 10 files changed, 53 insertions(+), 43 deletions(-)

diff --git a/arch/arm/include/asm/atomic.h b/arch/arm/include/asm/atomic.h
index f0e3b01afa74..3ddcd0cd0d0b 100644
--- a/arch/arm/include/asm/atomic.h
+++ b/arch/arm/include/asm/atomic.h
@@ -34,7 +34,7 @@
  */
 
 #define ATOMIC_OP(op, c_op, asm_op)					\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long tmp;						\
 	int result;							\
@@ -52,7 +52,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }									\
 
 #define ATOMIC_OP_RETURN(op, c_op, asm_op)				\
-static inline int arch_atomic_##op##_return_relaxed(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_##op##_return_relaxed(int i, atomic_t *v)			\
 {									\
 	unsigned long tmp;						\
 	int result;							\
@@ -73,7 +74,8 @@ static inline int arch_atomic_##op##_return_relaxed(int i, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP(op, c_op, asm_op)				\
-static inline int arch_atomic_fetch_##op##_relaxed(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_fetch_##op##_relaxed(int i, atomic_t *v)			\
 {									\
 	unsigned long tmp;						\
 	int result, val;						\
@@ -103,7 +105,7 @@ static inline int arch_atomic_fetch_##op##_relaxed(int i, atomic_t *v)	\
 #define arch_atomic_fetch_or_relaxed		arch_atomic_fetch_or_relaxed
 #define arch_atomic_fetch_xor_relaxed		arch_atomic_fetch_xor_relaxed
 
-static inline int arch_atomic_cmpxchg_relaxed(atomic_t *ptr, int old, int new)
+static __always_inline int arch_atomic_cmpxchg_relaxed(atomic_t *ptr, int old, int new)
 {
 	int oldval;
 	unsigned long res;
@@ -125,7 +127,7 @@ static inline int arch_atomic_cmpxchg_relaxed(atomic_t *ptr, int old, int new)
 }
 #define arch_atomic_cmpxchg_relaxed		arch_atomic_cmpxchg_relaxed
 
-static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
+static __always_inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 {
 	int oldval, newval;
 	unsigned long tmp;
@@ -160,7 +162,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 #endif
 
 #define ATOMIC_OP(op, c_op, asm_op)					\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long flags;						\
 									\
@@ -170,7 +172,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }									\
 
 #define ATOMIC_OP_RETURN(op, c_op, asm_op)				\
-static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
+static __always_inline int						\
+arch_atomic_##op##_return(int i, atomic_t *v)				\
 {									\
 	unsigned long flags;						\
 	int val;							\
@@ -184,7 +187,7 @@ static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_FETCH_OP(op, c_op, asm_op)				\
-static inline int arch_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int arch_atomic_fetch_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long flags;						\
 	int val;							\
@@ -207,7 +210,7 @@ static inline int arch_atomic_fetch_##op(int i, atomic_t *v)		\
 #define arch_atomic_fetch_or			arch_atomic_fetch_or
 #define arch_atomic_fetch_xor			arch_atomic_fetch_xor
 
-static inline int arch_atomic_cmpxchg(atomic_t *v, int old, int new)
+static __always_inline int arch_atomic_cmpxchg(atomic_t *v, int old, int new)
 {
 	int ret;
 	unsigned long flags;
@@ -257,7 +260,7 @@ typedef struct {
 #define ATOMIC64_INIT(i) { (i) }
 
 #ifdef CONFIG_ARM_LPAE
-static inline s64 arch_atomic64_read(const atomic64_t *v)
+static __always_inline s64 arch_atomic64_read(const atomic64_t *v)
 {
 	s64 result;
 
@@ -270,7 +273,7 @@ static inline s64 arch_atomic64_read(const atomic64_t *v)
 	return result;
 }
 
-static inline void arch_atomic64_set(atomic64_t *v, s64 i)
+static __always_inline void arch_atomic64_set(atomic64_t *v, s64 i)
 {
 	__asm__ __volatile__("@ atomic64_set\n"
 "	strd	%2, %H2, [%1]"
@@ -279,7 +282,7 @@ static inline void arch_atomic64_set(atomic64_t *v, s64 i)
 	);
 }
 #else
-static inline s64 arch_atomic64_read(const atomic64_t *v)
+static __always_inline s64 arch_atomic64_read(const atomic64_t *v)
 {
 	s64 result;
 
@@ -292,7 +295,7 @@ static inline s64 arch_atomic64_read(const atomic64_t *v)
 	return result;
 }
 
-static inline void arch_atomic64_set(atomic64_t *v, s64 i)
+static __always_inline void arch_atomic64_set(atomic64_t *v, s64 i)
 {
 	s64 tmp;
 
@@ -309,7 +312,7 @@ static inline void arch_atomic64_set(atomic64_t *v, s64 i)
 #endif
 
 #define ATOMIC64_OP(op, op1, op2)					\
-static inline void arch_atomic64_##op(s64 i, atomic64_t *v)		\
+static __always_inline void arch_atomic64_##op(s64 i, atomic64_t *v)	\
 {									\
 	s64 result;							\
 	unsigned long tmp;						\
@@ -328,7 +331,7 @@ static inline void arch_atomic64_##op(s64 i, atomic64_t *v)		\
 }									\
 
 #define ATOMIC64_OP_RETURN(op, op1, op2)				\
-static inline s64							\
+static __always_inline s64						\
 arch_atomic64_##op##_return_relaxed(s64 i, atomic64_t *v)		\
 {									\
 	s64 result;							\
@@ -351,7 +354,7 @@ arch_atomic64_##op##_return_relaxed(s64 i, atomic64_t *v)		\
 }
 
 #define ATOMIC64_FETCH_OP(op, op1, op2)					\
-static inline s64							\
+static __always_inline s64						\
 arch_atomic64_fetch_##op##_relaxed(s64 i, atomic64_t *v)		\
 {									\
 	s64 result, val;						\
@@ -408,7 +411,7 @@ ATOMIC64_OPS(xor, eor, eor)
 #undef ATOMIC64_OP_RETURN
 #undef ATOMIC64_OP
 
-static inline s64 arch_atomic64_cmpxchg_relaxed(atomic64_t *ptr, s64 old, s64 new)
+static __always_inline s64 arch_atomic64_cmpxchg_relaxed(atomic64_t *ptr, s64 old, s64 new)
 {
 	s64 oldval;
 	unsigned long res;
@@ -431,7 +434,7 @@ static inline s64 arch_atomic64_cmpxchg_relaxed(atomic64_t *ptr, s64 old, s64 ne
 }
 #define arch_atomic64_cmpxchg_relaxed	arch_atomic64_cmpxchg_relaxed
 
-static inline s64 arch_atomic64_xchg_relaxed(atomic64_t *ptr, s64 new)
+static __always_inline s64 arch_atomic64_xchg_relaxed(atomic64_t *ptr, s64 new)
 {
 	s64 result;
 	unsigned long tmp;
@@ -451,7 +454,7 @@ static inline s64 arch_atomic64_xchg_relaxed(atomic64_t *ptr, s64 new)
 }
 #define arch_atomic64_xchg_relaxed		arch_atomic64_xchg_relaxed
 
-static inline s64 arch_atomic64_dec_if_positive(atomic64_t *v)
+static __always_inline s64 arch_atomic64_dec_if_positive(atomic64_t *v)
 {
 	s64 result;
 	unsigned long tmp;
@@ -479,7 +482,7 @@ static inline s64 arch_atomic64_dec_if_positive(atomic64_t *v)
 }
 #define arch_atomic64_dec_if_positive arch_atomic64_dec_if_positive
 
-static inline s64 arch_atomic64_fetch_add_unless(atomic64_t *v, s64 a, s64 u)
+static __always_inline s64 arch_atomic64_fetch_add_unless(atomic64_t *v, s64 a, s64 u)
 {
 	s64 oldval, newval;
 	unsigned long tmp;
diff --git a/arch/arm/include/asm/processor.h b/arch/arm/include/asm/processor.h
index bba83228bc22..5d48beea36b4 100644
--- a/arch/arm/include/asm/processor.h
+++ b/arch/arm/include/asm/processor.h
@@ -117,7 +117,7 @@ static inline void prefetch(const void *ptr)
 
 #if __LINUX_ARM_ARCH__ >= 7 && defined(CONFIG_SMP)
 #define ARCH_HAS_PREFETCHW
-static inline void prefetchw(const void *ptr)
+static __always_inline void prefetchw(const void *ptr)
 {
 	__asm__ __volatile__(
 		".arch_extension	mp\n"
diff --git a/arch/mips/include/asm/atomic.h b/arch/mips/include/asm/atomic.h
index ba188e77768b..0db22aac1d72 100644
--- a/arch/mips/include/asm/atomic.h
+++ b/arch/mips/include/asm/atomic.h
@@ -42,7 +42,7 @@ ATOMIC_OPS(atomic64, s64)
 #endif
 
 #define ATOMIC_OP(pfx, op, type, c_op, asm_op, ll, sc)			\
-static __inline__ void arch_##pfx##_##op(type i, pfx##_t * v)		\
+static __always_inline void arch_##pfx##_##op(type i, pfx##_t * v)	\
 {									\
 	type temp;							\
 									\
@@ -69,7 +69,7 @@ static __inline__ void arch_##pfx##_##op(type i, pfx##_t * v)		\
 }
 
 #define ATOMIC_OP_RETURN(pfx, op, type, c_op, asm_op, ll, sc)		\
-static __inline__ type							\
+static __always_inline type						\
 arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 {									\
 	type temp, result;						\
@@ -103,7 +103,7 @@ arch_##pfx##_##op##_return_relaxed(type i, pfx##_t * v)			\
 }
 
 #define ATOMIC_FETCH_OP(pfx, op, type, c_op, asm_op, ll, sc)		\
-static __inline__ type							\
+static __always_inline type						\
 arch_##pfx##_fetch_##op##_relaxed(type i, pfx##_t * v)			\
 {									\
 	int temp, result;						\
@@ -194,7 +194,7 @@ ATOMIC_OPS(atomic64, xor, s64, ^=, xor, lld, scd)
  * The function returns the old value of @v minus @i.
  */
 #define ATOMIC_SIP_OP(pfx, type, op, ll, sc)				\
-static __inline__ type arch_##pfx##_sub_if_positive(type i, pfx##_t * v)	\
+static __always_inline type arch_##pfx##_sub_if_positive(type i, pfx##_t * v)	\
 {									\
 	type temp, result;						\
 									\
diff --git a/arch/mips/include/asm/smp.h b/arch/mips/include/asm/smp.h
index a545568f1cac..79359f63c004 100644
--- a/arch/mips/include/asm/smp.h
+++ b/arch/mips/include/asm/smp.h
@@ -23,7 +23,7 @@ extern cpumask_t cpu_sibling_map[];
 extern cpumask_t cpu_core_map[];
 extern cpumask_t cpu_foreign_map[];
 
-static inline int raw_smp_processor_id(void)
+static __always_inline int raw_smp_processor_id(void)
 {
 #if defined(__VDSO__)
 	extern int vdso_smp_processor_id(void)
diff --git a/arch/sh/include/asm/atomic-grb.h b/arch/sh/include/asm/atomic-grb.h
index cf1c10f15528..f4225605d87a 100644
--- a/arch/sh/include/asm/atomic-grb.h
+++ b/arch/sh/include/asm/atomic-grb.h
@@ -3,7 +3,7 @@
 #define __ASM_SH_ATOMIC_GRB_H
 
 #define ATOMIC_OP(op)							\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	int tmp;							\
 									\
@@ -23,7 +23,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }									\
 
 #define ATOMIC_OP_RETURN(op)						\
-static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
+static __always_inline int						\
+arch_atomic_##op##_return(int i, atomic_t *v)				\
 {									\
 	int tmp;							\
 									\
@@ -45,7 +46,7 @@ static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_FETCH_OP(op)						\
-static inline int arch_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int arch_atomic_fetch_##op(int i, atomic_t *v)	\
 {									\
 	int res, tmp;							\
 									\
diff --git a/arch/sh/include/asm/atomic-irq.h b/arch/sh/include/asm/atomic-irq.h
index b4090cc35493..72eeb37f50e5 100644
--- a/arch/sh/include/asm/atomic-irq.h
+++ b/arch/sh/include/asm/atomic-irq.h
@@ -11,7 +11,7 @@
  */
 
 #define ATOMIC_OP(op, c_op)						\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long flags;						\
 									\
@@ -21,7 +21,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }
 
 #define ATOMIC_OP_RETURN(op, c_op)					\
-static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
+static __always_inline int						\
+arch_atomic_##op##_return(int i, atomic_t *v)				\
 {									\
 	unsigned long temp, flags;					\
 									\
@@ -35,7 +36,7 @@ static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_FETCH_OP(op, c_op)					\
-static inline int arch_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int arch_atomic_fetch_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long temp, flags;					\
 									\
diff --git a/arch/sh/include/asm/atomic-llsc.h b/arch/sh/include/asm/atomic-llsc.h
index 9ef1fb1dd12e..0c0dbbcb5e2b 100644
--- a/arch/sh/include/asm/atomic-llsc.h
+++ b/arch/sh/include/asm/atomic-llsc.h
@@ -17,7 +17,7 @@
  */
 
 #define ATOMIC_OP(op)							\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long tmp;						\
 									\
@@ -32,7 +32,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }
 
 #define ATOMIC_OP_RETURN(op)						\
-static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
+static __always_inline int						\
+arch_atomic_##op##_return(int i, atomic_t *v)				\
 {									\
 	unsigned long temp;						\
 									\
@@ -50,7 +51,7 @@ static inline int arch_atomic_##op##_return(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_FETCH_OP(op)						\
-static inline int arch_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int arch_atomic_fetch_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long res, temp;					\
 									\
diff --git a/arch/sh/include/asm/cmpxchg-cas.h b/arch/sh/include/asm/cmpxchg-cas.h
index f508db6eaf31..87f888348879 100644
--- a/arch/sh/include/asm/cmpxchg-cas.h
+++ b/arch/sh/include/asm/cmpxchg-cas.h
@@ -2,7 +2,7 @@
 #ifndef __ASM_SH_CMPXCHG_CAS_H
 #define __ASM_SH_CMPXCHG_CAS_H
 
-static inline unsigned long
+static __always_inline unsigned long
 __cmpxchg_u32(volatile u32 *m, unsigned long old, unsigned long new)
 {
 	__asm__ __volatile__("cas.l %1,%0,@r0"
diff --git a/arch/sh/include/asm/cmpxchg.h b/arch/sh/include/asm/cmpxchg.h
index 477d3025a441..4df2fcef07de 100644
--- a/arch/sh/include/asm/cmpxchg.h
+++ b/arch/sh/include/asm/cmpxchg.h
@@ -53,7 +53,7 @@ extern void __xchg_called_with_bad_pointer(void);
  * if something tries to do an invalid cmpxchg(). */
 extern void __cmpxchg_called_with_bad_pointer(void);
 
-static inline unsigned long __cmpxchg(volatile void * ptr, unsigned long old,
+static __always_inline unsigned long __cmpxchg(volatile void *ptr, unsigned long old,
 		unsigned long new, int size)
 {
 	switch (size) {
diff --git a/include/asm-generic/atomic.h b/include/asm-generic/atomic.h
index 22142c71d35a..388c80a67eb8 100644
--- a/include/asm-generic/atomic.h
+++ b/include/asm-generic/atomic.h
@@ -17,7 +17,7 @@
 /* we can build all atomic primitives from cmpxchg */
 
 #define ATOMIC_OP(op, c_op)						\
-static inline void generic_atomic_##op(int i, atomic_t *v)		\
+static __always_inline void generic_atomic_##op(int i, atomic_t *v)	\
 {									\
 	int c, old;							\
 									\
@@ -27,7 +27,8 @@ static inline void generic_atomic_##op(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_OP_RETURN(op, c_op)					\
-static inline int generic_atomic_##op##_return(int i, atomic_t *v)	\
+static __always_inline int						\
+generic_atomic_##op##_return(int i, atomic_t *v)			\
 {									\
 	int c, old;							\
 									\
@@ -39,7 +40,8 @@ static inline int generic_atomic_##op##_return(int i, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP(op, c_op)					\
-static inline int generic_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int						\
+generic_atomic_fetch_##op(int i, atomic_t *v)				\
 {									\
 	int c, old;							\
 									\
@@ -55,7 +57,7 @@ static inline int generic_atomic_fetch_##op(int i, atomic_t *v)		\
 #include <linux/irqflags.h>
 
 #define ATOMIC_OP(op, c_op)						\
-static inline void generic_atomic_##op(int i, atomic_t *v)		\
+static __always_inline void generic_atomic_##op(int i, atomic_t *v)	\
 {									\
 	unsigned long flags;						\
 									\
@@ -65,7 +67,8 @@ static inline void generic_atomic_##op(int i, atomic_t *v)		\
 }
 
 #define ATOMIC_OP_RETURN(op, c_op)					\
-static inline int generic_atomic_##op##_return(int i, atomic_t *v)	\
+static __always_inline int						\
+generic_atomic_##op##_return(int i, atomic_t *v)			\
 {									\
 	unsigned long flags;						\
 	int ret;							\
@@ -78,7 +81,8 @@ static inline int generic_atomic_##op##_return(int i, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP(op, c_op)					\
-static inline int generic_atomic_fetch_##op(int i, atomic_t *v)		\
+static __always_inline int						\
+generic_atomic_fetch_##op(int i, atomic_t *v)				\
 {									\
 	unsigned long flags;						\
 	int ret;							\
-- 
2.53.1-Meta

