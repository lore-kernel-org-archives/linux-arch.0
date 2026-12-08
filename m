Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764902;
	b=J98mGT4AJwozFO7UU/ZdPBGEw7UTKdoAxCAmHHmkQ8Xpwz02j8jssr+xyZjm0RRC71VH
	 9LfLhfI4VDsJCorkpHCLZ4m7vWiE+ACj8G0w+P2zXdgMfKwyAgzZOasTwS5sJ0hOcYIhS
	 hA9RwFi9kIyX6Fazqf7f1eBvD66uAact2rgrWEJwUmI8rZX0lIbFul9FnCIz520iOQKQl
	 pQIMdomZGt2fWhM7ZSNWDZgMdYtO6jkUisKfQJajALmqKmLCWULu9OeU/GClXSxwHaQlV
	 nqdPoLYdBeBfHe808nQM86ehvMfdf/BAtgUuObciLMe29bXeI58+NJoq9EjFz2STxYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764902;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=u6gByIxdz2SI7AWOxTf9vmHIZbNRy/iRTiNwAnY5bvU=;
	b=fhRv/Six3ErLsG5IF1JWRfgsFNS/evsmf1+70ntnsp9pvvYb47EUFc0sFtd4jsLdxU97
	 VBIm7k9TLgiXhjDuQOYwjoz7Fcb5McYXjFKFM+QJjsWObRuEVD7f46R3FpRjdwamS++iG
	 QsOydcMO49rAAzm5gPAxucxYWGQp9nsBmWzDPBL/lXULmgLeadqIRvLTvU/zw1Jez0Cyq
	 4pkb/FOvT22ocBDJTH5kHwLQoIkj3PJZRsTcYV4pClDCgGUSYGwwsxxeVi2+vCJrqWzD5
	 eQ4TtaV7BpHTtE2tDpymgh6RkLYTUIfWTgoWtnKoEbpAMD0PBh6Jym4kOGxO1fEYcMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Vy/mLVGt";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED944606A31D;
	Tue,  8 Dec 2026 21:21:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Vy/mLVGt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5DBC81F00936;
	Tue,  8 Dec 2026 21:21:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764901;
	bh=u6gByIxdz2SI7AWOxTf9vmHIZbNRy/iRTiNwAnY5bvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Vy/mLVGtAbqr8arSUgR5YUgFAQrpG22f0qOO+BqhMGUO06mpZ0vAeJ0Zz4IJtkmUB
	 or38zxBhPu4/J1iQB1M8Vx+2ZehFXb4mrmmaExkR1JBPtveNpIVvXAsuSGgUDuIATP
	 ad3MGQua0BBJbRLYKj/cxc3uiUSsASrP6NqwLaVUcBxf6NSN9iRZ4NvT/F2NeElX0k
	 9gLNllonjCptk8c9TtcNBpdvDa/td0AWinRHHeuLVO2uYZspHJmFQVImYR6gv8Solq
	 NIj5gD2NsknUgGfsWsv8lP8P7Wz0dxVzCVnmkDLR+zxqIcFn1WoHVirx3NAC+4BLgG
	 EGNFbZynNpcqA==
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
Subject: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
Date: Tue,  8 Dec 2026 13:20:03 -0800
Message-ID: <20261208212023.2149318-12-song@kernel.org>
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

__do_trace_##name() takes the tracepoint SRCU read lock and calls the
probes. It is called from trace_##name(), trace_call__##name(), and the
notrace rust_do_trace_##name(). It is a plain inline function, so if
the compiler emits it out of line, that copy is untraced only because
inline implies notrace.

Mark it notrace explicitly. No functional change.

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

