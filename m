Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764982;
	b=3Gl410UsxJZsD0u0b4+9q0oUpq3U6cI4eaxSD5ebtBDi2OLfJvEtqs8TajXUi1m9TcjU
	 eHmDPhBCJ6RpSUDiD5adN1dKrgTfdWQjs85xmxbn0lRY3DhZdEc0OPUEWEpUWKgkGUtDv
	 8mOsjfkV73rV9uRITVaHQ0zMEXYMv+Ep/uRri+AHwpC37iV3/L4BaoPVPqPcu0vDjjXQ4
	 AXqsZK80HbJN11tXQA9A4jYrB29JhHxnj/wkkdhx7FqKRXsi0iXLTNiwdDZXlpRXGDoVo
	 pK9DpQp7hEz/+c/UeTlhu38JNNf7ICel4HVIaHh/ntyPUbMTQEhh6Xo/2jV9A4F8nDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764982;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rojtqyI5dsvcxG7wyWnm6h8qb01wiRgvnJwvPp4C1YY=;
	b=hXyrP85r/+98mOs0XQ5LyXKshVQqn7P5uyPaaP/o50ZCANFAxBf8nwNPAIoVMXVCtRNO
	 JOLBspERgyxXI7U8bb1UcUF8QWe9htR9+8Z7GR9UkzjKxNouuCUn9W/G+e/3bECDZxZz6
	 oAnN99pKMSgq5KECSdH2YsTCG6w7AMtir3dP/qyaXzVwECyNPY0KucfTDjllHKXV6Dp5V
	 xRw3krrLNsA/RAFBFTW5fhaPlnB6a3by6aTsc+baNou6/laLZ43rAtUJW+Tg6eUELDaDU
	 nx8dIWdGVD267eZUBqEpKnRw92XQUYjBFtGLkb6VtEuVUrLsyOD9nq+6kQlNHAj7Wtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0ublwvP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7448F606A336;
	Tue,  8 Dec 2026 21:23:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=h0ublwvP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E960C1F00A04;
	Tue,  8 Dec 2026 21:23:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764982;
	bh=rojtqyI5dsvcxG7wyWnm6h8qb01wiRgvnJwvPp4C1YY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=h0ublwvPNc9wIHfeJqa1Eq/O+iSR0QuAtfEE9sNb6gUunf3RPCBHon+8i4VZGSW7b
	 YaXoZFj34XbQQOL3fdT3fxcrjKiPh62loe4c3AMWfl151umu1zyb06WnjeAYmOW8UH
	 Xq7Ti7TTcdH6CvWxok05tXwQrN0Cgbbf4M8uZ8m273VsKTjBldPM3/r9DNcP/pog3k
	 pGbUMKQW2lbegQShiu6Yrr5zM8KaFb6VgYOcQnpjxCr30oc4CnzjUXe8hHMTs5VvlQ
	 qonGAOSFX9FL5Kgr+avU7LfXfnO6TeikHpb5XAZmMItDCPU6AhcPPGHFKnEvPwfGHN
	 kW6kz9N9lbszQ==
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
	Song Liu <song@kernel.org>
Subject: [PATCH v4 26/31] thread_info: Make the thread flag helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:18 -0800
Message-ID: <20261208212023.2149318-27-song@kernel.org>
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

set_ti_thread_flag(), clear_ti_thread_flag() and the other thread flag
helpers are plain inline functions. Some idle code uses them while RCU
is not watching: snooze_loop() on pseries is a cpuidle state without
CPUIDLE_FLAG_RCU_IDLE, so it runs after cpuidle_enter_state() has called
ct_cpuidle_enter(), and it sets and clears TIF_POLLING_NRFLAG. With
clang, a powerpc ppc64le_defconfig build has out-of-line copies of
set_ti_thread_flag() and clear_ti_thread_flag(), called from
snooze_loop(). The copies are untraced only because inline implies
notrace.

Make the thread flag helpers __always_inline, which implies notrace.
No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/thread_info.h | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/include/linux/thread_info.h b/include/linux/thread_info.h
index 307b8390fc67..76a56b7a0f56 100644
--- a/include/linux/thread_info.h
+++ b/include/linux/thread_info.h
@@ -99,18 +99,18 @@ static inline long set_restart_fn(struct restart_block *restart,
  * - pass TIF_xxxx constants to these functions
  */
 
-static inline void set_ti_thread_flag(struct thread_info *ti, int flag)
+static __always_inline void set_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	set_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline void clear_ti_thread_flag(struct thread_info *ti, int flag)
+static __always_inline void clear_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	clear_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline void update_ti_thread_flag(struct thread_info *ti, int flag,
-					 bool value)
+static __always_inline void update_ti_thread_flag(struct thread_info *ti, int flag,
+						  bool value)
 {
 	if (value)
 		set_ti_thread_flag(ti, flag);
@@ -118,17 +118,17 @@ static inline void update_ti_thread_flag(struct thread_info *ti, int flag,
 		clear_ti_thread_flag(ti, flag);
 }
 
-static inline int test_and_set_ti_thread_flag(struct thread_info *ti, int flag)
+static __always_inline int test_and_set_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_and_set_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline int test_and_clear_ti_thread_flag(struct thread_info *ti, int flag)
+static __always_inline int test_and_clear_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_and_clear_bit(flag, (unsigned long *)&ti->flags);
 }
 
-static inline int test_ti_thread_flag(struct thread_info *ti, int flag)
+static __always_inline int test_ti_thread_flag(struct thread_info *ti, int flag)
 {
 	return test_bit(flag, (unsigned long *)&ti->flags);
 }
-- 
2.53.1-Meta

