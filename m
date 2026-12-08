Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764912;
	b=jyqI0z58YzkISmE0EfU0CWPj5vmotkzDTqfLbZBDsAsh7FPmgp+JnseTbr/+dzXTBb6B
	 Bdzrc8SJOD3nn8kFnk5s9sDupXPGm3584BomDsaJeL1G7DwabGsah12d7xSrWCT/yIJhI
	 GmRNtiltsCwBf9zVbCJT3UBLvEanDpGxBHdS69GIQv59NeczcXUQozNqUbG7hg/a5EqnI
	 ls9RvinuumMzcQhpEMRu26ffh2Zoaq9cvvvl0STwSymkl6oqzoI45vabBXS8XAWR+/4Ef
	 mNSMi8DMBR+iEXAK9HiKRIwIaX08XzFoRwb/3wvf4N/H52xLy606c+4bQBuxeWzlhsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764912;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=WyEx+1WCJo8mZc4osHKbWUdnPQhbqyxNZWiAmh6klqA=;
	b=OXBIl37rDWS8pJBWQ1Fgsasj/pmiBBwi+JkU9G+GRAMlyWnfQm2CRKzysLdTeALGcQeT
	 mkVq0tgopsMHMIXtUiKZNWov743QoIjPBza7DJ/aoXycGS01RbQApUrx3MPu8bYaTS0ks
	 m2fC16E9JVXBSVpQxaCiKqBq2jsbC/JvUBuecN7+FWUD4FquDyuRmOV/vd4RwS9mEDWdv
	 Y3t3F67I/ReitajlrkJqHZ7/I3RrDbHheDcZHafTXjriP9t55C6bA+Nzb2MlWCtJnAgMd
	 JP1Wn6WYRs2EkO00PhheXLlqVvUzRvqLhjyXMio88P6mdO3hce6Mbrbihe64+16UcrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWK71eY6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66ABB606A32D;
	Tue,  8 Dec 2026 21:21:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GWK71eY6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8BAA21F0092B;
	Tue,  8 Dec 2026 21:21:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764911;
	bh=WyEx+1WCJo8mZc4osHKbWUdnPQhbqyxNZWiAmh6klqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=GWK71eY68U6tTRNEfloK1zbGBXsjZRbU/XDbeVvw/XBNmZHGVm1iGF0w3K4RVGloD
	 ko+J5wU1Nu/FP1ps80+eUYmbCMt2n/xmoyk3zJW+4KgQzSVsF0pTO8HAsIOExjz4ik
	 aMfbiD7d6inOImVsg16HbSJeAtVKl0eXqKdw423SBBL5oxh00MAUiHE9LOkZCzEJkI
	 zv0Bqg8nN+tGO/mB8aXHPAthEOrcilGokowIxNLr1ftcq9FvQRMHWmj7TxWfiW/352
	 svVVVFn9BXUvIcL5TJxvX4w56MkNfMw6IbK9zvp4LOgMsgRdHc/D7CR0tMFxyuPppw
	 YeS0+qz6ZF95A==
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
Subject: [PATCH v4 13/31] arm64: Make the preempt count helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:05 -0800
Message-ID: <20261208212023.2149318-14-song@kernel.org>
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

ftrace_test_recursion_trylock() reads preempt_count() to find the
current context, and preempt_disable_notrace() and
preempt_enable_notrace() use __preempt_count_add(),
__preempt_count_sub(), __preempt_count_dec_and_test() and
should_resched(). On arm64 these are plain inline functions. If the
compiler emits one of them out of line, that copy is untraced only
because inline implies notrace, and tracing it would recurse before the
recursion check takes effect.

Make them, and preempt_count_set(), __always_inline, which implies
notrace, as the x86 and generic versions already are. No functional
change.

Cc: Catalin Marinas <catalin.marinas@arm.com>
Cc: Will Deacon <will@kernel.org>
Cc: linux-arm-kernel@lists.infradead.org
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/arm64/include/asm/preempt.h | 12 ++++++------
 1 file changed, 6 insertions(+), 6 deletions(-)

diff --git a/arch/arm64/include/asm/preempt.h b/arch/arm64/include/asm/preempt.h
index 75a592b7f47f..9c521131ab99 100644
--- a/arch/arm64/include/asm/preempt.h
+++ b/arch/arm64/include/asm/preempt.h
@@ -7,12 +7,12 @@
 #define PREEMPT_NEED_RESCHED	BIT(32)
 #define PREEMPT_ENABLED	(PREEMPT_NEED_RESCHED)
 
-static inline int preempt_count(void)
+static __always_inline int preempt_count(void)
 {
 	return READ_ONCE(current_thread_info()->preempt.count);
 }
 
-static inline void preempt_count_set(u64 pc)
+static __always_inline void preempt_count_set(u64 pc)
 {
 	/* Preserve existing value of PREEMPT_NEED_RESCHED */
 	WRITE_ONCE(current_thread_info()->preempt.count, pc);
@@ -41,14 +41,14 @@ static inline bool test_preempt_need_resched(void)
 	return !current_thread_info()->preempt.need_resched;
 }
 
-static inline void __preempt_count_add(int val)
+static __always_inline void __preempt_count_add(int val)
 {
 	u32 pc = READ_ONCE(current_thread_info()->preempt.count);
 	pc += val;
 	WRITE_ONCE(current_thread_info()->preempt.count, pc);
 }
 
-static inline void __preempt_count_sub(int val)
+static __always_inline void __preempt_count_sub(int val)
 {
 	u32 pc = READ_ONCE(current_thread_info()->preempt.count);
 	pc -= val;
@@ -75,13 +75,13 @@ static inline int __preempt_count_sub_return(int val)
 	return pc;
 }
 
-static inline bool should_resched(int preempt_offset)
+static __always_inline bool should_resched(int preempt_offset)
 {
 	u64 pc = READ_ONCE(current_thread_info()->preempt_count);
 	return unlikely(pc == preempt_offset);
 }
 
-static inline bool __preempt_count_dec_and_test(void)
+static __always_inline bool __preempt_count_dec_and_test(void)
 {
 	/*
 	 * We must load the combined 'preempt_count' after decrementing
-- 
2.53.1-Meta

