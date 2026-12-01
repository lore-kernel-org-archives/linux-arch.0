Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099152;
	b=Dbw8aXrmocJrpbxpoMvi54UWov2GRPypU5gzm4zX2xpdv/WC5x5Bmaa7vi2zJw2RPXs5
	 ocnt4e4JarB0VFqmwBSWq2+vNx98kxRejcqSj1EkFwsZFb85BpDVBf0O4cnZ0oM87Z0vp
	 oizQb45zLVU9mQO5rfBSCkk5r/2Y23TU6BltygRqEdDWM6gJcGjEJJeoRIGtUjK+KCI1w
	 eWvZx79kg3zEtkc58CfzqP64+TrSuh9vsTG822w8bbw5wjisxlRM1pLn78/WrhvKmLtV1
	 ox+7bLejKWePfqiuFcpyLdU8dHCYCsFOgrHEMx8jJyNtmGZMIk9eqGC6vwH6XAbdmlQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099152;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=omNodo3OqaII5cJsQOJ4BFSEOZn25YNScoYmPNtWZ0o=;
	b=VaLB26z3jCwLqUYweLD26KZDpeLyFTX6Fi8N1k9Ax4puqvqbinb4/D1SjlUrEc76Mv6Q
	 B6QAOybGrVgIWX/irIVse42DmUU82B9xNA8ieXcMU8/e77UugZQ/eUWqqBqn4on7AVILB
	 XN1ghwvGDR5gifbC4hIejJp/nKyNfdnlPB6SJh61kJRGQemeYkTMy0LrzV2s4Au9uL7Dt
	 ajYDXj7hK02lr+jk2yRCRGXeqroEjrkUDxZoYu+Jipa3W3plQukKEfYUg7NAsfopElk0Q
	 3j8JNrn5qnzWr9mdk9OWXXEp9W8lNQvbNeXwjGdGWFkx8Jx45TZqjxqJBLdGJhllO7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtPYVG9g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44F26606A31A;
	Tue,  1 Dec 2026 04:25:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtPYVG9g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5A7E31F00934;
	Tue,  1 Dec 2026 04:25:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099151;
	bh=omNodo3OqaII5cJsQOJ4BFSEOZn25YNScoYmPNtWZ0o=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=mtPYVG9g915nwnxvZdfY5ZFQ+BbM0bZ1zvfjGc+R0mXfq3guIZc/QfOSJwCN1pGyF
	 LRaC3cPpBgYheBygx1ycj51+Tu/ov2qIln8J6RO564R346rP/zdyWIUtCCeujaaWpf
	 H8clpyJpOE6ijuifJ5LPPEcd/SY5O/GpRSGXfXwZGpUKwTZhRNrhK3O5s7BNidDRua
	 5CSZAVFTXz5cOn6AVIb3IIUatmFyxkzOCHi6bSTFDpC63qdyijrxRX2T+viEDrHV7O
	 jm9E6A+nRKeet5FRB2x7lYSoudeX8CWc08l7xDdQ666yYvG5zHlBveZ/sYuHQOgxNY
	 QYdap94GetlCg==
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
Subject: [PATCH v3 12/22] tracing: Mark the tracing_gen_ctx helpers notrace
Date: Mon, 30 Nov 2026 20:21:51 -0800
Message-ID: <20261201042201.3199928-13-song@kernel.org>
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

tracing_gen_ctx(), tracing_gen_ctx_flags() and tracing_gen_ctx_dec()
are called by ftrace callbacks before they take any recursion
protection, for example function_test_events_call() in
kernel/trace/trace_events.c, which is built with -pg when
CONFIG_FUNCTION_SELF_TRACING=y. They are plain inline functions, so an
out-of-line copy is untraced only because inline implies notrace.

Mark them notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/trace_events.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de..6ff256b6655c 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -197,13 +197,13 @@ enum trace_flag_type {
 	TRACE_FLAG_BH_OFF		= 0x80,
 };
 
-static inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
+static inline unsigned int notrace tracing_gen_ctx_flags(unsigned long irqflags)
 {
 	unsigned int irq_status = irqs_disabled_flags(irqflags) ?
 		TRACE_FLAG_IRQS_OFF : 0;
 	return tracing_gen_ctx_irq_test(irq_status);
 }
-static inline unsigned int tracing_gen_ctx(void)
+static inline unsigned int notrace tracing_gen_ctx(void)
 {
 	unsigned long irqflags;
 
@@ -211,7 +211,7 @@ static inline unsigned int tracing_gen_ctx(void)
 	return tracing_gen_ctx_flags(irqflags);
 }
 
-static inline unsigned int tracing_gen_ctx_dec(void)
+static inline unsigned int notrace tracing_gen_ctx_dec(void)
 {
 	unsigned int trace_ctx;
 
-- 
2.53.1-Meta

