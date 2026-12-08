Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764869;
	b=wlgnazHjTYTvXUR/bvhw+GEkDrvagPZXSDc80U9koY6cjQKsdPzxtuDeaOyd7258L3m3
	 ZPmL4LVcmiGeePUTb4IvWN5JqQVaO5ARoyBoZGbvrRbNFoeINXuN24QL9e1IXMiM/b7jS
	 VTB4wgc2jtFQL+JSz02ZVHZ6CYABr3mOOhW/djKOt55PT9VyM8fX/tpvpMDwZVfBQeCFm
	 DCurGa/MOmtFRVa0C9LJYVD/qY3j23OoSK69zGSDIauCAKbmUc6KV0roU57QPTHQwiw+Y
	 q5tN73gxK/yzzpMwi26RR+L/pzoc662PaZ/eJy8yS8mXORKynZs5m+36gRa0iHkBzHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764869;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=3MGYK0nmlZjGqUH/C+qZyErVnjFNO0ARGePrDQP6avg=;
	b=MeebUR+apuR/B2Gk9E8cVdgs6HgenZ/EUEXDDtlo3Rq6564yT+4RjZ6lQYbBQkkaBUyd
	 jM9iSUgD4fK5J9r1pL/u2z/dcMQvvP0M3ItfWfaE9Uqbclivixpq1jGe7DldBXMLqxLJx
	 /sq+cmDTqBSe/XG2EoP/UNCouTWf9AuD9Hw/mBaYFGk5l+Iwysv4u95X1naBBSKQvZlsz
	 gNN9MIYXrOcQ4TZAetn4M0u8iR7yW1ZiZIWttM4rTOjkFIAgmsJ/CuzSmJQcmlbedHVVm
	 aGvYit3Ao4SsV1n61lU3uSXRiCY8vklOzF/9sO+CJ4AlM5056x6lHg9J5cZ9SL5lUoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBY89KIx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA969606A338;
	Tue,  8 Dec 2026 21:21:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nBY89KIx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C59851F00936;
	Tue,  8 Dec 2026 21:21:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764868;
	bh=3MGYK0nmlZjGqUH/C+qZyErVnjFNO0ARGePrDQP6avg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=nBY89KIxFvCYZWnoRFO9a13d/RsM0pFdP26RBswgv+2X655g9Z2pYDI6KkDYszDSu
	 AH3Jxnponkt68F00sCt61NpkGo3wOOzuZ7plYuAWANSoO1/UVkA/1NdArA5QLbX1C8
	 q2cBvtrn26wWIwSbUNI4KtJMfiVPwZ9FWiUZLCTFtbFznOEcWUH9+cs3+O9xv7iYMW
	 u+o+EECQjlYOAA8WCrQPeOJ1Lxmu6XBirL0u37iVnaYMIc/c2OJWT7TmqZMIjCQjxZ
	 /30VjrGlIuqHX12Uuu0avTmBTsxfI4PTN0Bd/FJWn7lYdW1VNTnWV21pFcGo/91G8F
	 qTy3sQthY+lNg==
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
	x86@kernel.org
Subject: [PATCH v4 05/31] bpf: Make the bpf_mem_alloc fast path helpers __always_inline
Date: Tue,  8 Dec 2026 13:19:57 -0800
Message-ID: <20261208212023.2149318-6-song@kernel.org>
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

unit_alloc(), unit_free() and unit_free_rcu() are notrace so that BPF
programs cannot attach to them and corrupt the per-CPU free lists, as
the comment above unit_alloc() says. To take and release c->active and
to update the free lists, they call local_inc_return()
(local_add_return() on x86), local_dec(), __llist_add() and
llist_add(). These are plain inline functions, as are
__llist_add_batch() and llist_add_batch(), which the llist helpers call.
An out-of-line copy of any of them is untraced only because inline
implies notrace.

Make them __always_inline, which implies notrace. No functional change.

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
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/x86/include/asm/local.h |  4 ++--
 include/linux/llist.h        | 16 ++++++++--------
 2 files changed, 10 insertions(+), 10 deletions(-)

diff --git a/arch/x86/include/asm/local.h b/arch/x86/include/asm/local.h
index 9aa06aa2644d..3272f2f64771 100644
--- a/arch/x86/include/asm/local.h
+++ b/arch/x86/include/asm/local.h
@@ -22,7 +22,7 @@ static __always_inline void local_inc(local_t *l)
 		     : "+m" (l->a.counter));
 }
 
-static inline void local_dec(local_t *l)
+static __always_inline void local_dec(local_t *l)
 {
 	asm volatile(_ASM_DEC "%0"
 		     : "+m" (l->a.counter));
@@ -103,7 +103,7 @@ static inline bool local_add_negative(long i, local_t *l)
  *
  * Atomically adds @i to @l and returns @i + @l
  */
-static inline long local_add_return(long i, local_t *l)
+static __always_inline long local_add_return(long i, local_t *l)
 {
 	long __i = i;
 	asm volatile(_ASM_XADD "%0, %1"
diff --git a/include/linux/llist.h b/include/linux/llist.h
index 413249764f7b..f6f94ddcdcc0 100644
--- a/include/linux/llist.h
+++ b/include/linux/llist.h
@@ -231,9 +231,9 @@ static inline struct llist_node *llist_next(struct llist_node *node)
  *
  * Return whether list is empty before adding.
  */
-static inline bool llist_add_batch(struct llist_node *new_first,
-				   struct llist_node *new_last,
-				   struct llist_head *head)
+static __always_inline bool llist_add_batch(struct llist_node *new_first,
+					    struct llist_node *new_last,
+					    struct llist_head *head)
 {
 	struct llist_node *first = READ_ONCE(head->first);
 
@@ -244,9 +244,9 @@ static inline bool llist_add_batch(struct llist_node *new_first,
 	return !first;
 }
 
-static inline bool __llist_add_batch(struct llist_node *new_first,
-				     struct llist_node *new_last,
-				     struct llist_head *head)
+static __always_inline bool __llist_add_batch(struct llist_node *new_first,
+					      struct llist_node *new_last,
+					      struct llist_head *head)
 {
 	new_last->next = head->first;
 	head->first = new_first;
@@ -260,12 +260,12 @@ static inline bool __llist_add_batch(struct llist_node *new_first,
  *
  * Returns true if the list was empty prior to adding this entry.
  */
-static inline bool llist_add(struct llist_node *new, struct llist_head *head)
+static __always_inline bool llist_add(struct llist_node *new, struct llist_head *head)
 {
 	return llist_add_batch(new, new, head);
 }
 
-static inline bool __llist_add(struct llist_node *new, struct llist_head *head)
+static __always_inline bool __llist_add(struct llist_node *new, struct llist_head *head)
 {
 	return __llist_add_batch(new, new, head);
 }
-- 
2.53.1-Meta

