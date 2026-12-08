Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764923;
	b=nB6eDnRVeb6aQ9i2DTD/KUyxtIMk7Nt8KlwEBUO4J2fHSAzH35zyNpdwDXskNtuivEEh
	 U8aKKJe/SW7QyN/+Cn4lh8BrA3vD5vKmCM4ziySDVY3WX++jvtAeBAi3etF+3KZEGoUSk
	 hyd1BReZDo5RxnMx6O83PQwCf1iB36P2zv3WQzDSUQLBJRp/WAtJD0lt77K2Mys512r8h
	 eaxCRQ64CBrysiYRw8+F7J3Twu6NXNzhD7OUQkZicKVLkbrUfei3JIHK+zXXnelQj764k
	 LP78WAMWOko0m0lsSPcWZBb/x8TWYRkMGnvfozOsBmFiBr8oNtWb/ra0EvUbbh1MGCQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764923;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=IvHyV59C0ZjC17X+OOf5YkI4NVsx1B+kzxxLlTj+718=;
	b=bbASPG7AGsPYAZbHvNCV1s8LFo60lcHx+1As3NFJ70/sOvQl+5UzJVjc6Ob9iA+7QGoC
	 30nYLBT4inI9azETsM6yQEV+FJrjWxwRx88GfKtajKYO3OARYK2lkpdFMa53YbSCepjCi
	 JPlg3agbFtAGRoc3pgzgLoEBVCIBd3Jhva+Cwtd2AMHk9uffvsx2t+RbC38BCJoElxvR5
	 Z1FfI8q2/9EfdxpTuZCw8mf607rsHkMQ3QLftB3u4S8SN0gdW0OpebJ7FfyMnKS7GyGjK
	 TTOYZDXI/oFa+PDBfaRKKMWqdfRcdNumGQvNW2XoaG3GZasFk8IQjrcpip3Q3mgTimw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuJMNwdW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47A11606A31D;
	Tue,  8 Dec 2026 21:22:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RuJMNwdW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E45C21F0092B;
	Tue,  8 Dec 2026 21:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764923;
	bh=IvHyV59C0ZjC17X+OOf5YkI4NVsx1B+kzxxLlTj+718=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=RuJMNwdWKyqzsFoAF4MdHff87Cp/bd9gQ5eKwcmmwt4bGFq7HevGkhYQrwLJj+5tE
	 5u+LAgxuTN1YzbmZUEjQn0zLqeutx06LMClUsW9beIBpMHnPWIPtIAwH6AX8JUNPf1
	 GXpMpG1uRcvD2ka2VZP+k5DLmpPIQqfNvnUrIXwrdaYA0m2+yyCnxLTgDApYYqxhwe
	 r4dnSjsOVp/wqoaKcUIAvgQui/zIYR74+makP8HNXl+vOraEJ3kwc996EYKoVyeC5d
	 +4lj3++T+M1EI/hPlajtq6C/7abbvso3eFLF5ns9+b5qK0q+vVvQARw7DnXwwQgeFQ
	 Z8YKOKyXHP1sA==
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
	Michal Simek <monstr@monstr.eu>
Subject: [PATCH v4 15/31] microblaze: Make current_thread_info() __always_inline
Date: Tue,  8 Dec 2026 13:20:07 -0800
Message-ID: <20261208212023.2149318-16-song@kernel.org>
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

ftrace_test_recursion_trylock() calls trace_test_and_set_recursion(),
which reads preempt_count() through trace_get_context_bit() and
interrupt_context_level() before it sets the recursion bit. Microblaze
uses the generic <asm-generic/preempt.h>, where preempt_count() reads
current_thread_info()->preempt_count, and current_thread_info() is a
plain inline function. An out-of-line copy of it is untraced only
because inline implies notrace. If it were traced, the function tracer
would recurse without bound.

Make it __always_inline, which implies notrace. The microblaze irqflags
helpers are already notrace. No functional change.

Cc: Michal Simek <monstr@monstr.eu>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/microblaze/include/asm/thread_info.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/arch/microblaze/include/asm/thread_info.h b/arch/microblaze/include/asm/thread_info.h
index 0153f7c2717c..6bd8f48a56ff 100644
--- a/arch/microblaze/include/asm/thread_info.h
+++ b/arch/microblaze/include/asm/thread_info.h
@@ -78,7 +78,7 @@ struct thread_info {
 }
 
 /* how to get the thread information struct from C */
-static inline struct thread_info *current_thread_info(void)
+static __always_inline struct thread_info *current_thread_info(void)
 {
 	register unsigned long sp asm("r1");
 
-- 
2.53.1-Meta

