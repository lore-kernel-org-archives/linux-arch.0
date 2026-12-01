Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099063;
	b=DFrB6riJ9g0j0CG8L9McD2ozsCe7tXWX2/hs9qTLAXOdUXacj0x+k4gqTNxy1NNnpm2l
	 GIOcqrJfklcknmhgqLoJFfvuIEBtsbdvP6vO7rfiKen0mGicxEO6Dd1Z+WZCq1hb9F1UT
	 cRLYy3IthCLOMknfFRBXkAsO4BWtay5V1NrwuEbJ6I0NtPnCpGdkCfvEZU3RgboCsGQas
	 f5QOO6UZ5+DAL2gMUnjPDl3uLyVBqZ/jJamAw+YKS3TtTf8kC4iqG8tU8xXK8RMWlzK2Y
	 fxe8e2mYpPrl2ppNzqEAdTqMzROexFlhk9anDw19MKojB4qxSOz+CnCk85e4eKEbr8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099063;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=;
	b=WSjxucLMORvwTlyKEY3hESkez67ErgQ7uV7FUfSO8YM0dWoSRt8PLnYAvur1VfYQ5mLc
	 Nm/yO0+wKqlz0kARgcXvHL3WZbDDQCKq2Vg56bs8TnRqHuh7tbFrDSeGm8hPrDyMAH/un
	 3kScACwb7HWzu9/qkMPWL/avFjNzUJ4HmaljzHnX7u26AQ5uZEVUqfnUNpwpIsFancqlU
	 zrAkX5zFqeSYveUGd8P2WMJ0cMZy0ScX1y9o+woF6jumtjRNWNws6o9zum9I8XTV47Lxm
	 un3wyLVf3jpdg9AEjqzd32Ww35CHSS8EV525vOQyLO+G+9D4zJ7ZSfzCV/nPDbI0rPQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB0AA606A31A;
	Tue,  1 Dec 2026 04:24:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=fiu3Yptk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B01D1F00893;
	Tue,  1 Dec 2026 04:24:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099063;
	bh=McgfQUW57LUPapuqQoqXymw00X3GPh5NtogRjUKUOPc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=fiu3YptkOBKFjBO+hk23u+qhIqi/So+kojn63MOolvgA1mvb41WBO30u4AACeId9J
	 F/BYXdTj3TEB+uOfw5aoqG2EnM30J6og1OMOxi2aUHfeucHleEYHkjYPtoIFuUy4ti
	 OqqCmk6f9BOG0bTouTDwRIEk3s2Lk76XApGu7jYGczqlVUyUX/czsEAyyNHIlVfhSg
	 Slci0cKQxyyCh/EfXZ5Q/zqqSjWKWXUETfXh6ti9BYJrDH/+lHgtyIM1kGXOzWAANg
	 w1kBbVzvCbf1RbDf7A81eORwnJrkez7xXMjzawX+JteCK7IO4QZwQKBMVdnaEiJS3k
	 6eT5eVYsdFyAQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 07/22] tracepoint: Mark __do_trace_##name() notrace
Date: Mon, 30 Nov 2026 20:21:46 -0800
Message-ID: <20261201042201.3199928-8-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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

__do_trace_##name() takes the tracepoint SRCU read lock and calls the
probes. It is called from trace_##name(), trace_call__##name(), and the
notrace rust_do_trace_##name(). It is a plain inline function, so if
the compiler emits it out of line, that copy is untraced only because
inline implies notrace.

Mark it notrace explicitly. No functional change.

Acked-by: Steven Rostedt <rostedt@goodmis.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/tracepoint.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/tracepoint.h b/include/linux/tracepoint.h
index e0d838c9ce93..1cd18b56c0a8 100644
--- a/include/linux/tracepoint.h
+++ b/include/linux/tracepoint.h
@@ -308,7 +308,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE(name, proto, args, cond, data_proto)			\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		if (cond) {						\
@@ -332,7 +332,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
 
 #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)		\
 	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
-	static inline void __do_trace_##name(proto)			\
+	static inline void notrace __do_trace_##name(proto)		\
 	{								\
 		TRACEPOINT_CHECK(name)					\
 		guard(rcu_tasks_trace)();				\
-- 
2.53.1-Meta

