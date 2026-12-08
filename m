Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764977;
	b=Xr/AcI6DpGqaMO5KiCYHrb+YJd9/IALjZCV0VzUZieoXcb4JbQx/dhmWk6OlB6Vh1Mdp
	 ze/pROhVVQouGCIq8itUWiehCFFtAuCGHFAKldnbHm3UZM8ecaVaLgsT+dUYPuqI5b2Tp
	 7dspV13QiUv/143A9yM3xoIO0gRz0KKXFyzg+Tu2Azky9afwTLV+Sb9Kkh4HQR6Qm22/E
	 P7ZOhPP84WQ9sV8ueycZDR/fekTBW44k3f045/rogEX5EStvSCIUd1YmrKHDph3jY7zhn
	 rDSs1aCpcgNGhdGVXKpdkUjBwJv160wtPFxXPeGYXkVtBXunak9Dsdxzypsz166ioHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764977;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=0WF7k54spdlan8GUYxfSoBAsJXtOTFoSFFAMB2Yza00=;
	b=2WIdHLCVg3sLp2C7oGr+slWP2SCfjwu8zUkQnFWFGGCJfSbpHTirHW30Fq08sWl4BsCx
	 6/FlsAmRdmKjxkytnAeUMAoWvoofU0irW0FpjjdUbULFlPOuAox65KO42HzPuavfZ6DaW
	 z3SVTuVB/SUSfaID68B0wbJtzrtVqFOHN0E2wubAp7a6diNzoeIDxW4SNfVaMzvMiCibK
	 NJCZ2wSNGhsARedb0luF2isLVcj422z67vcADE25fOC1LSohCVDumm7tn5ipSno9avx0f
	 /r4NXr0WcFRwTTvafYbiyNlmxdLfjlJfwkxCtb/tMOWeVE9NX9x3T05YPVtJUUu/r7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ts3YDySg;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 36FCA606A338;
	Tue,  8 Dec 2026 21:22:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ts3YDySg
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B51BF1F00936;
	Tue,  8 Dec 2026 21:22:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764977;
	bh=0WF7k54spdlan8GUYxfSoBAsJXtOTFoSFFAMB2Yza00=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ts3YDySg+uVBDmQKYDt9gNHqneF4O/DmeTvL+Wf0hEFMMkKxYzHppeD/A03XcUEx6
	 OatGkjeUWYTXPkqJXA+4pbEbiL4Hr/RFhTTh3HiSYf7KdbILt9FOdtw7Hn9Nu192MY
	 Bo+amlQhvk2j1vA16jJI1W9U9VhZvc9gb9WuC2mPViN6i1TAMpuO3r+0nJYkBRiO/W
	 REUplo7qelQvUiP7i4g7m4NxNZk+R8fsGFxvjtpyZ7KuxJgB0oXO4m8IhvaxJY5HgZ
	 LXJHDeFuJW/bExSv7rSkK2w4VSA/g1w52RAdXJZyGjtffcefjNYLy5C/pOwwqC4wH1
	 fczZndILTP1wQ==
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
	Frederic Weisbecker <frederic@kernel.org>,
	"Paul E. McKenney" <paulmck@kernel.org>
Subject: [PATCH v4 25/31] context_tracking: Make exception_enter() and exception_exit() __always_inline
Date: Tue,  8 Dec 2026 13:20:17 -0800
Message-ID: <20261208212023.2149318-26-song@kernel.org>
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

The tracing code uses preempt_enable_notrace(), which calls
preempt_schedule_notrace(). Tracing can happen before the kernel has
left user context, so preempt_schedule_notrace() calls exception_enter()
to leave it before calling the scheduler. exception_enter() therefore
runs while RCU may not be watching. exception_enter() and
exception_exit() are plain inline functions, so an out-of-line copy is
untraced only because inline implies notrace. With clang, a powerpc
ppc64le_defconfig build has such a copy of exception_enter(), called
from preempt_schedule_notrace().

Make them, and their !CONFIG_CONTEXT_TRACKING_USER stubs,
__always_inline, which implies notrace. No functional change.

Cc: Frederic Weisbecker <frederic@kernel.org>
Cc: "Paul E. McKenney" <paulmck@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/context_tracking.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/context_tracking.h b/include/linux/context_tracking.h
index af9fe87a0922..c700f723b754 100644
--- a/include/linux/context_tracking.h
+++ b/include/linux/context_tracking.h
@@ -48,7 +48,7 @@ static __always_inline void user_exit_irqoff(void)
 		__ct_user_exit(CT_STATE_USER);
 }
 
-static inline enum ctx_state exception_enter(void)
+static __always_inline enum ctx_state exception_enter(void)
 {
 	enum ctx_state prev_ctx;
 
@@ -63,7 +63,7 @@ static inline enum ctx_state exception_enter(void)
 	return prev_ctx;
 }
 
-static inline void exception_exit(enum ctx_state prev_ctx)
+static __always_inline void exception_exit(enum ctx_state prev_ctx)
 {
 	if (!IS_ENABLED(CONFIG_HAVE_CONTEXT_TRACKING_USER_OFFSTACK) &&
 	    context_tracking_enabled()) {
@@ -95,8 +95,8 @@ static inline void user_enter(void) { }
 static inline void user_exit(void) { }
 static inline void user_enter_irqoff(void) { }
 static inline void user_exit_irqoff(void) { }
-static inline int exception_enter(void) { return 0; }
-static inline void exception_exit(enum ctx_state prev_ctx) { }
+static __always_inline int exception_enter(void) { return 0; }
+static __always_inline void exception_exit(enum ctx_state prev_ctx) { }
 static inline int ct_state(void) { return -1; }
 static inline int __ct_state(void) { return -1; }
 static __always_inline bool context_tracking_guest_enter(void) { return false; }
-- 
2.53.1-Meta

