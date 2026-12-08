Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764874;
	b=MvUIaIWQiObKwMRqv8wMequypQWmAg5/RBGbpP+RbYDgjNQP9m8coGfn7aoaoFTHtNi9
	 atDgLHFNNYgbYCe8GJL6uX34o1WBvG08SHkd0dF0qATSfDK1CVm2iv5L/n66nijdlyJqU
	 DabsGgK8Job3cS37Ke/ixUbb0lsgf2dv3DVwSlKuTxfTGpAJUx3ibclPY6SpvicShPSMC
	 kPYRAJ158fMu2Gs17N+EYXfxB2VXGBI4JMcu1NWe9/ePOrJNB+R8KLxXtvDib/iHb7XZR
	 1HTZ8v2IEFis7grkV1uGEK5nxIrgzIXjb2vheeR6iwMNcUM67lT37D4ohhadfef/1/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764874;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=cYc26h7G3crQbya8QG0DWs+JSNpChP/0qe7Skj+9gFY=;
	b=5Lg2Gnnn9ermtUrN363JCnKG7tP5oXE6i221PEvM3op4ETwGnPElpARru/FQuoJJHsRL
	 H40mA/Vcy/jiFwXfaiOfZuVeYPxHWpaaTttInI5JuL17szI+P/sk3GiHNYOuujOoF6DTb
	 HIcEC7the1SMPFu91sMfDzYyblNa/awqJ79LYfb7XfzE5K5BJNlt4u1hDM/MN94ePCKlg
	 w35RoptQUx+pMcgt8jtcxZbFGEVz4o/HOhUvCGXJV5hMkHiCUCXk3jT5OMTqIT5627fxi
	 fK6/O33MiPC3iadxsh14mWHK+t3H0g+Vz/q+5mLnHBYCRMopf54jGjizj9dycvsesIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=law+I4an;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9ABE5606A334;
	Tue,  8 Dec 2026 21:21:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=law+I4an
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C09891F00936;
	Tue,  8 Dec 2026 21:21:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764874;
	bh=cYc26h7G3crQbya8QG0DWs+JSNpChP/0qe7Skj+9gFY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=law+I4anMOH8mHAG7TZkrXP/VJjxrFBHXGihLojsHtklu00k4p+xZokx9Ri03q/eD
	 /MrZrebkHLVxtEQnun/Hn6sAnjfXoUZhvtERrfVp7k4xIOOjXJWnqjsdcyinFSXcEh
	 7krZByppLxgRHIFOPUKEdCtSES/EUqNiT2zzHXPsz5H+bPnOOSzRnmh0LBqztGDBB6
	 esTx+kWV7BS9PY3YYiDzyCqcnogtUaO6z4KHSB51ZxQz12LQ4Q3qGy5fnzSAkHb3M1
	 QDKWaAQor/JNaM3e6NLjiDXkcG7o4ZpNtTd7aGMdzWNgnGdaNBCiITY82I3sqWYTS7
	 6vvwAt9uVpHVg==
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
	Ingo Molnar <mingo@redhat.com>,
	Will Deacon <will@kernel.org>,
	Boqun Feng <boqun@kernel.org>,
	bpf@vger.kernel.org
Subject: [PATCH v4 06/31] u64_stats: Make the update helpers used by BPF __always_inline
Date: Tue,  8 Dec 2026 13:19:58 -0800
Message-ID: <20261208212023.2149318-7-song@kernel.org>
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

bpf_prog_inc_misses_counter() is notrace because it runs when a BPF
program was not run due to recursion. If it could call traced code, an
fentry program attached to that code would recurse forever. It calls
u64_stats_update_begin_irqsave(), u64_stats_inc() and
u64_stats_update_end_irqrestore(). The BPF trampoline calls
u64_stats_add() and u64_stats_inc() from __update_prog_stats() in the
same way. These are plain inline helpers, so an out-of-line copy is
untraced only because inline implies notrace.

Make these helpers, and the __u64_stats_*() helpers they call,
__always_inline, which implies notrace. On 32-bit, the update helpers
take a seqcount, so do the same for the seqcount write helpers and the
seqcount_t property helpers they use. On 64-bit, they use local64_t;
the local_t helpers that this ends up in are handled in separate
patches. No functional change.

Cc: Ingo Molnar <mingo@redhat.com>
Cc: Will Deacon <will@kernel.org>
Cc: Boqun Feng <boqun@kernel.org>
Cc: bpf@vger.kernel.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/seqlock.h        | 16 ++++++++--------
 include/linux/u64_stats_sync.h | 30 +++++++++++++++---------------
 2 files changed, 23 insertions(+), 23 deletions(-)

diff --git a/include/linux/seqlock.h b/include/linux/seqlock.h
index f865491c4f2c..b220a3002ea6 100644
--- a/include/linux/seqlock.h
+++ b/include/linux/seqlock.h
@@ -197,7 +197,7 @@ __seqprop_##lockname##_assert(const seqcount_##lockname##_t *s)		\
  * __seqprop() for seqcount_t
  */
 
-static inline seqcount_t *__seqprop_ptr(seqcount_t *s)
+static __always_inline seqcount_t *__seqprop_ptr(seqcount_t *s)
 {
 	return s;
 }
@@ -212,12 +212,12 @@ static inline unsigned __seqprop_sequence(const seqcount_t *s)
 	return smp_load_acquire(&s->sequence);
 }
 
-static inline bool __seqprop_preemptible(const seqcount_t *s)
+static __always_inline bool __seqprop_preemptible(const seqcount_t *s)
 {
 	return false;
 }
 
-static inline void __seqprop_assert(const seqcount_t *s)
+static __always_inline void __seqprop_assert(const seqcount_t *s)
 {
 	lockdep_assert_preemption_disabled();
 }
@@ -426,7 +426,7 @@ do {									\
 	do_raw_write_seqcount_begin(seqprop_ptr(s));			\
 } while (0)
 
-static inline void do_raw_write_seqcount_begin(seqcount_t *s)
+static __always_inline void do_raw_write_seqcount_begin(seqcount_t *s)
 {
 	kcsan_nestable_atomic_begin();
 	s->sequence++;
@@ -447,7 +447,7 @@ do {									\
 		preempt_enable();					\
 } while (0)
 
-static inline void do_raw_write_seqcount_end(seqcount_t *s)
+static __always_inline void do_raw_write_seqcount_end(seqcount_t *s)
 {
 	smp_wmb();
 	s->sequence++;
@@ -473,7 +473,7 @@ do {									\
 	do_write_seqcount_begin_nested(seqprop_ptr(s), subclass);	\
 } while (0)
 
-static inline void do_write_seqcount_begin_nested(seqcount_t *s, int subclass)
+static __always_inline void do_write_seqcount_begin_nested(seqcount_t *s, int subclass)
 {
 	seqcount_acquire(&s->dep_map, subclass, 0, _RET_IP_);
 	do_raw_write_seqcount_begin(s);
@@ -499,7 +499,7 @@ do {									\
 	do_write_seqcount_begin(seqprop_ptr(s));			\
 } while (0)
 
-static inline void do_write_seqcount_begin(seqcount_t *s)
+static __always_inline void do_write_seqcount_begin(seqcount_t *s)
 {
 	do_write_seqcount_begin_nested(s, 0);
 }
@@ -519,7 +519,7 @@ do {									\
 		preempt_enable();					\
 } while (0)
 
-static inline void do_write_seqcount_end(seqcount_t *s)
+static __always_inline void do_write_seqcount_end(seqcount_t *s)
 {
 	seqcount_release(&s->dep_map, _RET_IP_);
 	do_raw_write_seqcount_end(s);
diff --git a/include/linux/u64_stats_sync.h b/include/linux/u64_stats_sync.h
index f47cf4d78ad7..61d39dc0efc0 100644
--- a/include/linux/u64_stats_sync.h
+++ b/include/linux/u64_stats_sync.h
@@ -92,7 +92,7 @@ static inline void u64_stats_set(u64_stats_t *p, u64 val)
 	local64_set(&p->v, val);
 }
 
-static inline void u64_stats_add(u64_stats_t *p, unsigned long val)
+static __always_inline void u64_stats_add(u64_stats_t *p, unsigned long val)
 {
 	local64_add(val, &p->v);
 }
@@ -102,16 +102,16 @@ static inline void u64_stats_sub(u64_stats_t *p, s64 val)
 	local64_sub(val, &p->v);
 }
 
-static inline void u64_stats_inc(u64_stats_t *p)
+static __always_inline void u64_stats_inc(u64_stats_t *p)
 {
 	local64_inc(&p->v);
 }
 
 static inline void u64_stats_init(struct u64_stats_sync *syncp) { }
-static inline void __u64_stats_update_begin(struct u64_stats_sync *syncp) { }
-static inline void __u64_stats_update_end(struct u64_stats_sync *syncp) { }
-static inline unsigned long __u64_stats_irqsave(void) { return 0; }
-static inline void __u64_stats_irqrestore(unsigned long flags) { }
+static __always_inline void __u64_stats_update_begin(struct u64_stats_sync *syncp) { }
+static __always_inline void __u64_stats_update_end(struct u64_stats_sync *syncp) { }
+static __always_inline unsigned long __u64_stats_irqsave(void) { return 0; }
+static __always_inline void __u64_stats_irqrestore(unsigned long flags) { }
 static inline unsigned int __u64_stats_fetch_begin(const struct u64_stats_sync *syncp)
 {
 	return 0;
@@ -145,7 +145,7 @@ static inline void u64_stats_set(u64_stats_t *p, u64 val)
 	p->v = val;
 }
 
-static inline void u64_stats_add(u64_stats_t *p, unsigned long val)
+static __always_inline void u64_stats_add(u64_stats_t *p, unsigned long val)
 {
 	p->v += val;
 }
@@ -155,7 +155,7 @@ static inline void u64_stats_sub(u64_stats_t *p, s64 val)
 	p->v -= val;
 }
 
-static inline void u64_stats_inc(u64_stats_t *p)
+static __always_inline void u64_stats_inc(u64_stats_t *p)
 {
 	p->v++;
 }
@@ -166,19 +166,19 @@ static inline void u64_stats_inc(u64_stats_t *p)
 		seqcount_init(&__s->seq);		\
 	} while (0)
 
-static inline void __u64_stats_update_begin(struct u64_stats_sync *syncp)
+static __always_inline void __u64_stats_update_begin(struct u64_stats_sync *syncp)
 {
 	preempt_disable_nested();
 	write_seqcount_begin(&syncp->seq);
 }
 
-static inline void __u64_stats_update_end(struct u64_stats_sync *syncp)
+static __always_inline void __u64_stats_update_end(struct u64_stats_sync *syncp)
 {
 	write_seqcount_end(&syncp->seq);
 	preempt_enable_nested();
 }
 
-static inline unsigned long __u64_stats_irqsave(void)
+static __always_inline unsigned long __u64_stats_irqsave(void)
 {
 	unsigned long flags;
 
@@ -186,7 +186,7 @@ static inline unsigned long __u64_stats_irqsave(void)
 	return flags;
 }
 
-static inline void __u64_stats_irqrestore(unsigned long flags)
+static __always_inline void __u64_stats_irqrestore(unsigned long flags)
 {
 	local_irq_restore(flags);
 }
@@ -213,7 +213,7 @@ static inline void u64_stats_update_end(struct u64_stats_sync *syncp)
 	__u64_stats_update_end(syncp);
 }
 
-static inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync *syncp)
+static __always_inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync *syncp)
 {
 	unsigned long flags = __u64_stats_irqsave();
 
@@ -221,8 +221,8 @@ static inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync
 	return flags;
 }
 
-static inline void u64_stats_update_end_irqrestore(struct u64_stats_sync *syncp,
-						   unsigned long flags)
+static __always_inline void u64_stats_update_end_irqrestore(struct u64_stats_sync *syncp,
+							    unsigned long flags)
 {
 	__u64_stats_update_end(syncp);
 	__u64_stats_irqrestore(flags);
-- 
2.53.1-Meta

