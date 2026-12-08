Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764891;
	b=OwHWXorzyBJeQqnF5YDaoH2xXjtTj27Q/EJvWnGQZPY6XhCZ1FNxEcqhyTz8ebHQxt9j
	 LN6wWNTuyV7lSV45mq0Xp5npmEnkpHBLXeRybIgPAO2IwuADSO9hPkmfD+QdVASNJNkP/
	 f49SCdmpfmLjnDhClTK7BLpc0Bs3PLfcLzEXEcbqjVErqZ6xTw7pDn+7Y2TCN+Y31FQyN
	 R1LfXrqFFSVhmvIrxJyX2yK/WkC2rFLxOq5Zd82m4/oU7a1ss+URlxstlv10/ykuaVtw3
	 4Gw/R/fXc4Fs389TFBuTEIJfAsqcJntfa4ROCw84C6QgF4wcWZoChlR0HPyMK3oZOuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764891;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=Bl521zDN8+V1/+X1By3MWSTFa2SK+aZPmLXeyzps9Dg=;
	b=iwkqnnGnwPfPsKzoHkItBfXzd+DL9WBvpYazbLKb39TVVx65e4WybfawKA1cXqImZt/1
	 4IdF+AG7o1yin1sGa/wZhnHNpJdZT8lFETNqsahL2b09PDd1GN4tHQGU2cE2LP54gdDU8
	 sJZ1+QEiDAHXCI/CQQF7628Fino8/r/B3E13xF/I22jfSV1ZMRvu/m9htWWZTYp8pjPIo
	 WdquZ4vXHl/HN5Drhfk30nqishZOsQts5BDiyThUSj4KKSEAIO7x/TyJ0KN0ZTw/gy26H
	 g1JdkaoU1yNkRe8K6kMI824E4xjsGMxW2rnr6awQyb4PltiegHC6ZD/TMcYobGW7FzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkML8omG;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5B23606A31D;
	Tue,  8 Dec 2026 21:21:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nkML8omG
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF7321F00A06;
	Tue,  8 Dec 2026 21:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764890;
	bh=Bl521zDN8+V1/+X1By3MWSTFa2SK+aZPmLXeyzps9Dg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nkML8omGSUlzx+msOgd6kURkq/W8jVs2dDFbMjpA8MP7D/KFc3NfTUFZDb/UEo3i2
	 faMkiMWq+HxhtOLQ23UGblvf+GtUwE6uY9+Iqw6UCH2qdkV2w466Jev91RifAZ/VPr
	 YtCKa9SEvevZqnzP7W0U385iAk9yYEOGTlKnHVDkGUb2t7r7tUlyc9NsSKBgt9VJB9
	 UHDIJ3xI/Vqgogt0QJz0Fq6Yi5yLDGgWqkRZb1E+I001WKghvOnIGjw7fpvFOvt9rC
	 5GmzzLCi7Sq/RD79IZnVZGKFbWjJDxUETt4x+CjJfMf0Iffzyrt/iqDJhOHKhnUOOT
	 oLa8Kzcc9gnRw==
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
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	loongarch@lists.linux.dev,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>
Subject: [PATCH v4 09/31] loongarch: Make the atomic and local_t helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:01 -0800
Message-ID: <20261208212023.2149318-10-song@kernel.org>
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

The atomic helpers in <asm/atomic.h>, <asm/atomic-amo.h> and
<asm/atomic-llsc.h>, and the local_t helpers in <asm/local.h>, are
plain inline functions. Code that must not be traced uses them:

 - u64_stats_inc() and u64_stats_add(), called from
   bpf_prog_inc_misses_counter() and from __update_prog_stats() in the
   BPF trampoline, use local64_inc() and local64_add(). On loongarch,
   local_inc() and local_add() are atomic_long_inc() and
   atomic_long_add();

 - __bpf_tramp_enter() and __bpf_tramp_exit() call percpu_ref_get()
   and percpu_ref_put(), which use atomic_long_add() and
   atomic_long_sub_and_test() in atomic mode;

 - unit_alloc() and unit_free() in bpf_mem_alloc, which BPF programs
   must not be able to attach to, use local_inc_return() and
   local_dec(), which are local_add_return() and atomic_long_dec().

An out-of-line copy of any of these helpers is untraced only because
inline implies notrace. Make them __always_inline, which implies
notrace, as the atomic helpers already are on x86, arm64, riscv and
s390. No functional change.

Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: loongarch@lists.linux.dev
Cc: Will Deacon <will@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/loongarch/include/asm/atomic-amo.h  | 16 ++++++++++------
 arch/loongarch/include/asm/atomic-llsc.h |  8 +++++---
 arch/loongarch/include/asm/atomic.h      |  8 ++++----
 arch/loongarch/include/asm/local.h       | 14 +++++++-------
 4 files changed, 26 insertions(+), 20 deletions(-)

diff --git a/arch/loongarch/include/asm/atomic-amo.h b/arch/loongarch/include/asm/atomic-amo.h
index d5efa5252d56..c3c179ec8a4a 100644
--- a/arch/loongarch/include/asm/atomic-amo.h
+++ b/arch/loongarch/include/asm/atomic-amo.h
@@ -13,7 +13,7 @@
 #include <asm/cmpxchg.h>
 
 #define ATOMIC_OP(op, I, asm_op)					\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	__asm__ __volatile__(						\
 	"am"#asm_op".w" " $zero, %1, %0	\n"				\
@@ -23,7 +23,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }
 
 #define ATOMIC_OP_RETURN(op, I, asm_op, c_op, mb, suffix)		\
-static inline int arch_atomic_##op##_return##suffix(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_##op##_return##suffix(int i, atomic_t *v)			\
 {									\
 	int result;							\
 									\
@@ -37,7 +38,8 @@ static inline int arch_atomic_##op##_return##suffix(int i, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP(op, I, asm_op, mb, suffix)			\
-static inline int arch_atomic_fetch_##op##suffix(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_fetch_##op##suffix(int i, atomic_t *v)			\
 {									\
 	int result;							\
 									\
@@ -109,7 +111,7 @@ ATOMIC_OPS(xor, i, xor)
 #ifdef CONFIG_64BIT
 
 #define ATOMIC64_OP(op, I, asm_op)					\
-static inline void arch_atomic64_##op(long i, atomic64_t *v)		\
+static __always_inline void arch_atomic64_##op(long i, atomic64_t *v)	\
 {									\
 	__asm__ __volatile__(						\
 	"am"#asm_op".d " " $zero, %1, %0	\n"			\
@@ -119,7 +121,8 @@ static inline void arch_atomic64_##op(long i, atomic64_t *v)		\
 }
 
 #define ATOMIC64_OP_RETURN(op, I, asm_op, c_op, mb, suffix)			\
-static inline long arch_atomic64_##op##_return##suffix(long i, atomic64_t *v)	\
+static __always_inline long							\
+arch_atomic64_##op##_return##suffix(long i, atomic64_t *v)			\
 {										\
 	long result;								\
 	__asm__ __volatile__(							\
@@ -132,7 +135,8 @@ static inline long arch_atomic64_##op##_return##suffix(long i, atomic64_t *v)	\
 }
 
 #define ATOMIC64_FETCH_OP(op, I, asm_op, mb, suffix)				\
-static inline long arch_atomic64_fetch_##op##suffix(long i, atomic64_t *v)	\
+static __always_inline long							\
+arch_atomic64_fetch_##op##suffix(long i, atomic64_t *v)				\
 {										\
 	long result;								\
 										\
diff --git a/arch/loongarch/include/asm/atomic-llsc.h b/arch/loongarch/include/asm/atomic-llsc.h
index 3ce500c88272..e10ef9328a56 100644
--- a/arch/loongarch/include/asm/atomic-llsc.h
+++ b/arch/loongarch/include/asm/atomic-llsc.h
@@ -13,7 +13,7 @@
 #include <asm/cmpxchg.h>
 
 #define ATOMIC_OP(op, I, asm_op)					\
-static inline void arch_atomic_##op(int i, atomic_t *v)			\
+static __always_inline void arch_atomic_##op(int i, atomic_t *v)	\
 {									\
 	int temp;							\
 									\
@@ -28,7 +28,8 @@ static inline void arch_atomic_##op(int i, atomic_t *v)			\
 }
 
 #define ATOMIC_OP_RETURN(op, I, asm_op)					\
-static inline int arch_atomic_##op##_return_relaxed(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_##op##_return_relaxed(int i, atomic_t *v)			\
 {									\
 	int result, temp;						\
 									\
@@ -45,7 +46,8 @@ static inline int arch_atomic_##op##_return_relaxed(int i, atomic_t *v)	\
 }
 
 #define ATOMIC_FETCH_OP(op, I, asm_op)					\
-static inline int arch_atomic_fetch_##op##_relaxed(int i, atomic_t *v)	\
+static __always_inline int						\
+arch_atomic_fetch_##op##_relaxed(int i, atomic_t *v)			\
 {									\
 	int result, temp;						\
 									\
diff --git a/arch/loongarch/include/asm/atomic.h b/arch/loongarch/include/asm/atomic.h
index 444b9ddcd004..4f5666cab9fb 100644
--- a/arch/loongarch/include/asm/atomic.h
+++ b/arch/loongarch/include/asm/atomic.h
@@ -44,7 +44,7 @@
 #define arch_atomic_read(v)	READ_ONCE((v)->counter)
 #define arch_atomic_set(v, i)	WRITE_ONCE((v)->counter, (i))
 
-static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
+static __always_inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 {
        int prev, rc;
 
@@ -67,7 +67,7 @@ static inline int arch_atomic_fetch_add_unless(atomic_t *v, int a, int u)
 }
 #define arch_atomic_fetch_add_unless arch_atomic_fetch_add_unless
 
-static inline int arch_atomic_sub_if_positive(int i, atomic_t *v)
+static __always_inline int arch_atomic_sub_if_positive(int i, atomic_t *v)
 {
 	int result;
 	int temp;
@@ -110,7 +110,7 @@ static inline int arch_atomic_sub_if_positive(int i, atomic_t *v)
 #define arch_atomic64_read(v)	READ_ONCE((v)->counter)
 #define arch_atomic64_set(v, i)	WRITE_ONCE((v)->counter, (i))
 
-static inline long arch_atomic64_fetch_add_unless(atomic64_t *v, long a, long u)
+static __always_inline long arch_atomic64_fetch_add_unless(atomic64_t *v, long a, long u)
 {
        long prev, rc;
 
@@ -133,7 +133,7 @@ static inline long arch_atomic64_fetch_add_unless(atomic64_t *v, long a, long u)
 }
 #define arch_atomic64_fetch_add_unless arch_atomic64_fetch_add_unless
 
-static inline long arch_atomic64_sub_if_positive(long i, atomic64_t *v)
+static __always_inline long arch_atomic64_sub_if_positive(long i, atomic64_t *v)
 {
 	long result;
 	long temp;
diff --git a/arch/loongarch/include/asm/local.h b/arch/loongarch/include/asm/local.h
index 2d118b1a060e..164501d931a2 100644
--- a/arch/loongarch/include/asm/local.h
+++ b/arch/loongarch/include/asm/local.h
@@ -29,7 +29,7 @@ typedef struct {
  * Same as above, but return the result value
  */
 #ifdef CONFIG_CPU_HAS_AMO
-static inline long local_add_return(long i, local_t *l)
+static __always_inline long local_add_return(long i, local_t *l)
 {
 	unsigned long result;
 
@@ -43,7 +43,7 @@ static inline long local_add_return(long i, local_t *l)
 	return result;
 }
 
-static inline long local_sub_return(long i, local_t *l)
+static __always_inline long local_sub_return(long i, local_t *l)
 {
 	unsigned long result;
 
@@ -58,7 +58,7 @@ static inline long local_sub_return(long i, local_t *l)
 	return result;
 }
 #else
-static inline long local_add_return(long i, local_t *l)
+static __always_inline long local_add_return(long i, local_t *l)
 {
         unsigned long result, temp;
 
@@ -75,7 +75,7 @@ static inline long local_add_return(long i, local_t *l)
         return result;
 }
 
-static inline long local_sub_return(long i, local_t *l)
+static __always_inline long local_sub_return(long i, local_t *l)
 {
         unsigned long result, temp;
 
@@ -93,12 +93,12 @@ static inline long local_sub_return(long i, local_t *l)
 }
 #endif
 
-static inline long local_cmpxchg(local_t *l, long old, long new)
+static __always_inline long local_cmpxchg(local_t *l, long old, long new)
 {
 	return cmpxchg_local(&l->a.counter, old, new);
 }
 
-static inline bool local_try_cmpxchg(local_t *l, long *old, long new)
+static __always_inline bool local_try_cmpxchg(local_t *l, long *old, long new)
 {
 	return try_cmpxchg_local(&l->a.counter,
 				 (typeof(l->a.counter) *) old, new);
@@ -115,7 +115,7 @@ static inline bool local_try_cmpxchg(local_t *l, long *old, long new)
  * Atomically adds @a to @l, if @v was not already @u.
  * Returns true if the addition was done.
  */
-static inline bool
+static __always_inline bool
 local_add_unless(local_t *l, long a, long u)
 {
 	long c = local_read(l);
-- 
2.53.1-Meta

