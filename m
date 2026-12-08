Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764945;
	b=0u3aMi5hC/Zbwnk5Xz6h8xaKo3ecgi4bMgUzy6zPWGjBTrsNHqeXLoW9LWqgA/XIfUE6
	 WMVmOygd5Kt2adn+YvYtMMENYcejSR3u21jQaCPzwNZL5UxfOG8RzVx0DQ9e7JoC3bfr0
	 9HhtWg1eI87ibT24VTmWe5U7uniq4KvhLOc/TNXw7wFgtnh1gxob6VtUzDU9S++9uwOyS
	 HpaniqyktamHCcppEO+YbUD6mMKtq3Gt1+DVRMiLASvtmoA6IqADfkrL4wiaZncZKKGZB
	 rBynP9cdxYqVO1iriM90AVuLe/L9snDQ29iLo6qH6g6s5jfG+b7WLgNWCzJFl64U9WQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764945;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=gG0er3WQ2b5vmqVxzCp5C0XaVnHs52+Q7/YFKS/8udY=;
	b=GJfrlVK01nnk9ToWP4O6GfFSws/EGl3h/xo369ztI2SDLFw8AIX6TQjURkC/4/9DaOv5
	 uFJSujg4bONyfzGWEyGVK1Z/XigDhnY92RT80Ufo4+twwVLZlNcj5r43lB0hoiFoMUkhA
	 z28T+/tDtykCZXqlg3lRZKqJqqUgE79eevM/awSvrydl29B5D4EbjE7Yz4fVOn1mNlSXj
	 usegeZF9uKPAC25bGJ7W5khgGV9jBleg/Y70Dgnh9SNacpveP42/6tV89na1/alevgx7u
	 m89xc2hCt4xUDanNT3Q/ht267jEjlyOkbPV9EPy4peO3jUWRGe3ezpankLMMwO+s5xQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5t2zmiO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0371606A334;
	Tue,  8 Dec 2026 21:22:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Y5t2zmiO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 64DC01F00A1B;
	Tue,  8 Dec 2026 21:22:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764945;
	bh=gG0er3WQ2b5vmqVxzCp5C0XaVnHs52+Q7/YFKS/8udY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=Y5t2zmiO26/kTbjv0/q6SKOOcdGN1q3yrl6WgTghC4hvbfNYsnqI1fxRRK02MTIFp
	 04PxyyYOnc8gwjdr8y8EV9kNoCgBTr6T9PRxablKRcORHBOejUSRPEwdu4g9uC0W+m
	 cq0J4jo6nfz9ymQFAYatRjEn6KB6qa+ElfT/yW/wVbq+MtxbSCZ19c8N2mElEtIR/u
	 olaixulUsaoIs7THS5yLpjMPhKRnEjQskfj9lhgWcTKuxs46HXYPMWuvjI+jv6c5e9
	 9pznWd7OpKE7Fir70Sbhy3PCeT1SSvj2rLe3jWusWizz1p/smUTn1Cky7p5bGQfFRA
	 tEbbNsvGytb/A==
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
Subject: [PATCH v4 19/31] ftrace: Make function_graph_enter() and related helpers __always_inline
Date: Tue,  8 Dec 2026 13:20:11 -0800
Message-ID: <20261208212023.2149318-20-song@kernel.org>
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

The architecture function graph code, usually prepare_ftrace_return(),
calls ftrace_graph_is_dead() and function_graph_enter() before
function_graph_enter_regs() takes the recursion protection. Without
CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS, ftrace_get_regs(), which ftrace
callbacks such as kprobe_ftrace_handler() use, calls the generic
arch_ftrace_get_regs(). These are plain inline functions. Most of
their callers are in files built without ftrace flags, but the
function graph helpers run before the recursion protection, and an
out-of-line copy of arch_ftrace_get_regs() in csky's
kprobe_ftrace_handler() is untraced only because inline implies
notrace.

Make them __always_inline, which implies notrace. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/ftrace.h | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/include/linux/ftrace.h b/include/linux/ftrace.h
index bdb6ee6bc3b9..887b21085b28 100644
--- a/include/linux/ftrace.h
+++ b/include/linux/ftrace.h
@@ -166,7 +166,7 @@ struct ftrace_regs {
  * arch_ftrace_get_regs() where it only returns pt_regs *if* it is fully
  * populated. It should return NULL otherwise.
  */
-static inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
+static __always_inline struct pt_regs *arch_ftrace_get_regs(struct ftrace_regs *fregs)
 {
 	return &arch_ftrace_regs(fregs)->regs;
 }
@@ -1298,8 +1298,8 @@ function_graph_enter_regs(unsigned long ret, unsigned long func,
 			  unsigned long frame_pointer, unsigned long *retp,
 			  struct ftrace_regs *fregs);
 
-static inline int function_graph_enter(unsigned long ret, unsigned long func,
-				       unsigned long fp, unsigned long *retp)
+static __always_inline int function_graph_enter(unsigned long ret, unsigned long func,
+						unsigned long fp, unsigned long *retp)
 {
 	return function_graph_enter_regs(ret, func, fp, retp, NULL);
 }
@@ -1334,7 +1334,7 @@ extern void unregister_ftrace_graph(struct fgraph_ops *ops);
  */
 DECLARE_STATIC_KEY_FALSE(kill_ftrace_graph);
 
-static inline bool ftrace_graph_is_dead(void)
+static __always_inline bool ftrace_graph_is_dead(void)
 {
 	return static_branch_unlikely(&kill_ftrace_graph);
 }
-- 
2.53.1-Meta

