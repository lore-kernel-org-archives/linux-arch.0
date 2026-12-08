Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764857;
	b=ToYohbVZRizCoZYpB6yA4+1uspWj9gQDAQWxJWfdNfonVKf/JI/a+TcdP6Zc0vNjvW6t
	 2pJyNZGh2mKoeGVMZMl1WWsm7IMYqWxmXqg5MyQQHzog/gu/7Jy/QF4pvos60y+12u0ln
	 cgtLAdfiHTEZwkTTDPkJZls4KJ4CsNkQfj+0f+PQ4LeEfcP+ymirjc4Gi8CylDhLuOXHg
	 pWdOBvZmbK5R8fqGl7m7743OT+GbT0vfSGEI9luSwl0AlUzDM0PP55KM4vGzSJgZKk58j
	 aEfLayZE461AjmYlk20sv1eD1AbJjIDnpVqiXTEpRcmggId9LdeolnAvRZvzFylrl9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764857;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=JJ1TqURA3v8RZh8dWEEHDE9IQYObaj8ZqLHX5xp3j1Y=;
	b=wqHxP/Mbvj8hdpd5p/cuCRBn4fpBYcmWkz/EFQhUEChck3GtF6JF17GpmTwov3EmAfKW
	 M2IZpjRLa6to4ZUJy+3rY9KnNoXFsN2g79YrGNHb45f3kfVN+9n1vPcELfg/q5qclU5R+
	 uwD0VYIBYX/Ki3Y/Y1UA5IxY8bgs+wwg5rAnZeNtv+H4bueni2N1FjLmqw1UuMKBlbzOk
	 ODTvgcUC5fLoC63SW2G6AjC+gw5ZAwC/9jKbja47ZNJa9aKqJL0KFD0lWGR0Vfo+/9j5O
	 pmeSUbsjteEj108v3l/NqcEt5EWaiLvVtJpXQTt2zgzR1+4yXcfVtGVM3AEAvGdD0DQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wiofz8yw;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E3EF9606A32D;
	Tue,  8 Dec 2026 21:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Wiofz8yw
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 663241F00A12;
	Tue,  8 Dec 2026 21:20:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764856;
	bh=JJ1TqURA3v8RZh8dWEEHDE9IQYObaj8ZqLHX5xp3j1Y=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Wiofz8ywtrO2D4piKEUCJ7c04u7muZP6vIvx2+6svUWFeabI7cS4CnhbfR2MjB6Wm
	 VkYUrBWw5nnqa9P0CD9jAnx2IIoPyZKmQKl40eWQ7pyFgnU+SfrUaCtn+URLD6097u
	 PD4/yPMy5qxmOG6dnlOfQm9Lda+wB61mS/ntA+W3mWPqohxJTKSUGynf/V0BzldLI3
	 Je43GFmzlvSzT2BVSuS+Cr0dLlJQipfqgfCUiSKgrjyj0qHtox1vBfV9v2xSWV1RbG
	 q+EKNJ46icy3PvX2xT7XHwNnLaWD8PBM/tHtWvwV/eLNQHWPcAi1qQ/dwWpJoIr5ZH
	 fE0tgrtoApkSQ==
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
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	bpf@vger.kernel.org,
	Thomas Gleixner <tglx@kernel.org>,
	Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	"H. Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org,
	Juergen Gross <jgross@suse.com>
Subject: [PATCH v4 03/31] bpf: Make bpf_spin_lock helpers __always_inline
Date: Tue,  8 Dec 2026 13:19:55 -0800
Message-ID: <20261208212023.2149318-4-song@kernel.org>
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

Commit 178c54666f9c ("bpf: Mark bpf_spin_{lock,unlock}() helpers with
notrace correctly") made bpf_spin_lock() and bpf_spin_unlock()
untraceable, so that an fentry program that also takes the lock cannot
deadlock. These helpers call the static inline functions
__bpf_spin_lock_irqsave(), __bpf_spin_unlock_irqrestore(),
__bpf_spin_lock() and __bpf_spin_unlock(). __bpf_spin_unlock() releases
the lock with queued_spin_unlock(), which is a plain inline function on
x86 with CONFIG_PARAVIRT_SPINLOCKS. The generic version is
__always_inline. __bpf_spin_unlock_irqrestore(), __bpf_spin_unlock()
and queued_spin_unlock() run with the lock held, so an fentry program
attached to an out-of-line copy of one of them can hit the same
deadlock. These copies are untraced today only because inline implies
notrace.

Make all of these helpers __always_inline, which implies notrace, so
that they stay untraced. Later patches in this series do the same for
the arm64, powerpc and loongarch atomic helpers that the lock uses.
This does not cover the out-of-line functions that the lock can call,
such as the queued spinlock slow path, which are traceable today. No
functional change.

Cc: Alexei Starovoitov <ast@kernel.org>
Cc: Daniel Borkmann <daniel@iogearbox.net>
Cc: Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org
Cc: Thomas Gleixner <tglx@kernel.org>
Cc: Ingo Molnar <mingo@redhat.com>
Cc: Borislav Petkov <bp@alien8.de>
Cc: Dave Hansen <dave.hansen@linux.intel.com>
Cc: "H. Peter Anvin" <hpa@zytor.com>
Cc: x86@kernel.org
Cc: Juergen Gross <jgross@suse.com>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/x86/include/asm/paravirt-spinlock.h |  2 +-
 kernel/bpf/helpers.c                     | 12 ++++++------
 2 files changed, 7 insertions(+), 7 deletions(-)

diff --git a/arch/x86/include/asm/paravirt-spinlock.h b/arch/x86/include/asm/paravirt-spinlock.h
index 302bc2ba3a75..334d7f727f56 100644
--- a/arch/x86/include/asm/paravirt-spinlock.h
+++ b/arch/x86/include/asm/paravirt-spinlock.h
@@ -71,7 +71,7 @@ static inline void queued_spin_lock_slowpath(struct qspinlock *lock, u32 val)
 	pv_queued_spin_lock_slowpath(lock, val);
 }
 
-static inline void queued_spin_unlock(struct qspinlock *lock)
+static __always_inline void queued_spin_unlock(struct qspinlock *lock)
 {
 	kcsan_release();
 	pv_queued_spin_unlock(lock);
diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index 0f4a70968240..f8dcc37938e0 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -284,7 +284,7 @@ const struct bpf_func_proto bpf_get_current_comm_proto = {
 
 #if defined(CONFIG_QUEUED_SPINLOCKS) || defined(CONFIG_BPF_ARCH_SPINLOCK)
 
-static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
 {
 	arch_spinlock_t *l = (void *)lock;
 	union {
@@ -299,7 +299,7 @@ static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
 	arch_spin_lock(l);
 }
 
-static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
 {
 	arch_spinlock_t *l = (void *)lock;
 
@@ -309,7 +309,7 @@ static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
 
 #else
 
-static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
 {
 	atomic_t *l = (void *)lock;
 
@@ -319,7 +319,7 @@ static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
 	} while (atomic_xchg(l, 1));
 }
 
-static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
 {
 	atomic_t *l = (void *)lock;
 
@@ -330,7 +330,7 @@ static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
 
 static DEFINE_PER_CPU(unsigned long, irqsave_flags);
 
-static inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock *lock)
 {
 	unsigned long flags;
 
@@ -353,7 +353,7 @@ const struct bpf_func_proto bpf_spin_lock_proto = {
 	.arg1_btf_id    = BPF_PTR_POISON,
 };
 
-static inline void __bpf_spin_unlock_irqrestore(struct bpf_spin_lock *lock)
+static __always_inline void __bpf_spin_unlock_irqrestore(struct bpf_spin_lock *lock)
 {
 	unsigned long flags;
 
-- 
2.53.1-Meta

