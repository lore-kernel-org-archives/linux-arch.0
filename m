Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764933;
	b=CsDz13ax8viqfZGllLkl7rwdPwmc/1EdWMe1FCJmlCwHpIRpgRO+Zou8SrPkLeJFrZt2
	 xPdkcl4uptQ1JIn2hgVao4GeHRmnSwBpBc3EBsEKZgzV4UCDaY/gR4t842zQsYmTB9ftq
	 iZC0IOzU5IbDr43n7TDptelzVpZTAMRv0GIbqLjCB67QZhQckM07K6eRWv9DiCAl57JWu
	 I6FFDqf+7A5TWmNE6lWmrhacVQuRqIu5PfXbs8gnyl9mkP2OXe25BmKmMmq/opzBpOKj4
	 Etr/8Se744HNkVcnTF/3EMKXXaiK3ymYMXNezQdCFy6j/VPcmfFVIA/oaXGfdl5A5DA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764933;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=vy22kFzeHw2hBuPTs+ECBFbF8KXSNMH3849eC/vpeJ4=;
	b=Lipq6fD2T82dWjUwlTmUZsEh45SlnWvG7uUAKdoTGgfwqPAqYYnl0ekfN8yaxDPLi4dz
	 /n51JrYqzM9V7XNokkoqQqQ6HVPkep5paebHwEaYOIfPIDf00qv0ll8DdWOhz18UAAQjE
	 u517gfjhxAjsJAurH3oZcgAPzlMmAyInEBE2hpfSFH+HdFL4VLlktIBhSeI8+2Vvk/yh7
	 WtwEs46XpKWnPDjk1wUzMKcTC2ge+NAs7ptoIyK92v+Ct4yApiEjWm4HRZMtjTOTGpN/b
	 N8PtKWQlFlNnSFYvC6ALp/fc/9MQcz+aTKpEHJbHNlSZf4qlGhHbyb87M+3t6jZ5xOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijw2ltgM;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 752CC606A334;
	Tue,  8 Dec 2026 21:22:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ijw2ltgM
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37E401F0092B;
	Tue,  8 Dec 2026 21:22:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764933;
	bh=vy22kFzeHw2hBuPTs+ECBFbF8KXSNMH3849eC/vpeJ4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Ijw2ltgMPSUd0Sep+b0JuJI+1BJ9miGSi3AUKQdqiNZepm8JcMF8xXuYWDD4pRQ3F
	 3YLElOGWKYODH11NwdxAhxlI8ASKURDR3gxBBSlncECWz/sCga8TsIQPjTEdHVMKZ6
	 GuQS4ZrItNVtLhx+ww0kSnBVkv1vALbMMpP3+NFMFOWisEGc0keJdCMNowxSv90Aky
	 SBLg4gPPAcQtuGRhvIVQYkfMCw0RO0uSvABkSVRhQ+10/3/v7FLInR6jeU8R6DfpxL
	 kFsMWu3aiRsYaYVjKX0dgxlLlGgoKHdML5Ww3k81MDLFCgOOKzrxor0haCYV1CaWfz
	 YzLoqUJnMPdAA==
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
Subject: [PATCH v4 17/31] tracing: Make the tracing_gen_ctx helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:09 -0800
Message-ID: <20261208212023.2149318-18-song@kernel.org>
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

tracing_gen_ctx() and tracing_gen_ctx_flags() are called by ftrace
callbacks before they take any recursion protection, for example
function_test_events_call() in kernel/trace/trace_events.c, which is
built with ftrace flags when CONFIG_FUNCTION_SELF_TRACING=y. They are
plain inline functions, so an out-of-line copy is untraced only because
inline implies notrace.

Make them __always_inline, which implies notrace. tracing_gen_ctx_dec()
is not called that early, but make it __always_inline too, for
consistency. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/trace_events.h | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de..6199cc20305f 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -197,13 +197,13 @@ enum trace_flag_type {
 	TRACE_FLAG_BH_OFF		= 0x80,
 };
 
-static inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
+static __always_inline unsigned int tracing_gen_ctx_flags(unsigned long irqflags)
 {
 	unsigned int irq_status = irqs_disabled_flags(irqflags) ?
 		TRACE_FLAG_IRQS_OFF : 0;
 	return tracing_gen_ctx_irq_test(irq_status);
 }
-static inline unsigned int tracing_gen_ctx(void)
+static __always_inline unsigned int tracing_gen_ctx(void)
 {
 	unsigned long irqflags;
 
@@ -211,7 +211,7 @@ static inline unsigned int tracing_gen_ctx(void)
 	return tracing_gen_ctx_flags(irqflags);
 }
 
-static inline unsigned int tracing_gen_ctx_dec(void)
+static __always_inline unsigned int tracing_gen_ctx_dec(void)
 {
 	unsigned int trace_ctx;
 
-- 
2.53.1-Meta

