Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796089980;
	b=0FHlYy6F926BtXu40LGWxBdmbsqQJYUmwuGiu9pCkD+4FFVvx7A3cOITvmaVMHxxrYtA
	 4GCbACF5frlvawirwcE9xRIW1CyxZKTLPKit8lQnuphzQkjcgaU1hXLDEMJdnmqFnQZ6I
	 UBp4kyyZYC0WHzvHhqgfbf1l6lpQi0e9oj4D2sgVdLQofzkoRa9zO+OHqY7Zj2U0RSaaf
	 aOa238N6E5WA2kpA39BmOA5x3WhHBM1PIrgmQHWpc0e23GREY5feGj90RVkHQqLcBzFFI
	 uqMsHWBIuyWOgXGlvqsIyLRvEozNhaJxthahDo0VUSanIU9AZNkCtatateVC1zDUiBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796089980;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
	b=TcPgpuZb9WMNBPmfEFF2o90ASGB9+piZP24jLy+SbBOYsPf73DP6ECUK+oXL69jMPhHK
	 Co4VZ+h57KSif0AFETGe2IMWd9s2W7ckWWPXqsWjotajzGG6rHhpmUhsBnz8pNlbCWZlS
	 F7c+JnaMm9rkDh6/UuOiDBWET4YfpTBilbXeC6jxTQFPZ2d3TN62nTbk6Tw6GMEJzF75Q
	 1J6ObnbMW8mgfJkTiMxJvKFM00+D3QYdAOhbhzeMDkVS9QBvzPWuGSXyz36hhr6xiR9yx
	 TQr+/EU6PpDwBsHPFVzDDScMUhtGUp4ijRxAm7T8tkfGs4WzIUaakEJ5ro/knCKa99Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fb+1e2OW;
	arc=none smtp.remote-ip=209.85.128.44
Received: from mail-wm1-f44.google.com (mail-wm1-f44.google.com [209.85.128.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95F2F606A31A
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 01:52:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95F2F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fb+1e2OW
Received: by mail-wm1-f44.google.com with SMTP id 5b1f17b1804b1-4bb64c99d2fso100152205e9.3
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 17:52:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796089978; x=1796694778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
        b=fb+1e2OWUDaxROIZtD1RY8U9L+D1GnK+yA68RYcpo/loXwoD5FnX+rTacJZ8qe+Zxb
         MyN7W7XRPqSph69gdzznEdjS3waBwlqxFnZcX0WRg3ThyZ/lSqzD96XGxMC+xhkUeoK2
         zRKXNe3jl9AqDZjU9F4pKPRv0w1dzzuceLWK9Rg9IYk4z0R7IqXswRXCTEDvuG1fjZyv
         16HWIL61KmvmmkVGinhu7spxdhwkG4grFC2XGHGnonNAGPfsDSOEp9KS9iKg6cGhMJ16
         f8oV8215YEGCMJq++xqvQrdxwxpZlMkWS6joYU3iVYCCGCIq8u7l+7aKjPrRt4CVBqUs
         BC6w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796089978; x=1796694778;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=UOk8WqKw3dNzDIhyg79OJ5O9B11pdpwZkNvz2sz4XAI=;
        b=XCGeIvD1ETaSdlaTXbCJAFK4D1oJfw1pVNgK57aI7+2jiOwmwWnddaY2rLVfgyIsFs
         5N0QIbugmYViEY8HPNM5DVRtLkT9HrZKs2C6VKS+RVElK47fMMkkv6pl+jO1sN0jKNrE
         iE1Rq5jpJxz3JTMAXQn1IZexcMKuSkHAjjdmU/DpI49RHvLN+njo2YlcdyPg1Ykiw9SM
         2nzYdobd9H6g/WeTZ7LAt8RqOBSwXFh5ULDEp7pHOeUOoDr3T2B7Tka3lam1Ld4pZRNo
         VOp4eQ567j+8so2QVCztWxkJQ6pem6HYZLnKmq2lMaSCmsTIzktqx7g3hU0MF9bTnAqB
         qWLg==
X-Forwarded-Encrypted: i=1; AL+hErHVzM5a8jG0M4gO5CMP7mIcrqh4HlbPCElNBUK7y5PeFfQ/WHlRDfAdTOsqP6KdRiwK4z1k0DXIbKah@vger.kernel.org
X-Gm-Message-State: APuU4Z/gTv7gDOaSCZSMXdjw8R63GOBdFvYme5tSfzQTgtCHUTTQMtEg
	cTDWyuGJN4G1ZCVbppsxxhrmCqEia/HTn8l65F58/o+QvCIXhNPnUvRS
X-Gm-Gg: AZFdTZfARg58+3iRfB1FfClRRU/ml+XuDI7bT5GgLxnL6+FepmAapVQwaakp1GNMQKT
	+M9repNumIjPZcEynWbyE+k7FZci/FRutIKYrZGxjZsq7QXeltz+dF9IUv0NOzQto1jO5ds2mFI
	lCsqcAMJZJpH7JrRxWvRQ0vqu9Ipmrvo/9reTICbRxVW9mIrg6+9vcHKSYjDY1SdWD9aAFpUzMy
	bRKzAiGuvk2L89HyGeGM8Sz3JmoQTKvYN9i5E5qXiTGFiLFlDLzzsOZrqCg6a24okYvq7gMdqeJ
	BxzjQ1Zutp31FxBSw08W7ffdPykJuCoLx6omWJO3qxW1N3Kf8jbSg8YWL/03ZMZtNDa8WnMw5D8
	X3Pz/oGZWtoOSgFfZshmTpb00sn6/p44RG32xy6+MnW5TH8AWMDU2METnnkqr6SkPoKq2XzVBla
	EwivF2zJCQhzNqTWpWVMj6sJnu23XW6iom+X/X45vi8wTQHCn1VVUWs4KA7M1ilF21LKm3uJDoC
	Wblmlc6T3pOlRGyJ8sMt6UKZ7s3aCzE1vCfJyapCpfF18DjLha670JGEnOh06/lL39JD8mBYXcf
	dgqPGsgnpr9nizojapgPgoDSpwF+6N+XW350yw==
X-Received: by 2002:a05:600c:8210:b0:4bb:6a2d:b438 with SMTP id 5b1f17b1804b1-4bb88786c81mr697835255e9.0.1796089977931;
        Mon, 30 Nov 2026 17:52:57 -0800 (PST)
Received: from NULL.Home.net ([2001:8a0:7280:4000:12d:c3b9:cecc:8966])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884911e3sm1199037055e9.6.2026.11.30.17.52.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 17:52:57 -0800 (PST)
From: Eric Curtin <ericcurtin17@gmail.com>
To: linux-arm-kernel@lists.infradead.org
Cc: Ryan Roberts <ryan.roberts@arm.com>,
	Vlastimil Babka <vbabka@suse.cz>,
	Arnd Bergmann <arnd@arndb.de>,
	Ingo Molnar <mingo@redhat.com>,
	Peter Zijlstra <peterz@infradead.org>,
	Juri Lelli <juri.lelli@redhat.com>,
	Vincent Guittot <vincent.guittot@linaro.org>,
	Dietmar Eggemann <dietmar.eggemann@arm.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Ben Segall <bsegall@google.com>,
	Mel Gorman <mgorman@suse.de>,
	Valentin Schneider <vschneid@redhat.com>,
	K Prateek Nayak <kprateek.nayak@amd.com>,
	David Hildenbrand <david@kernel.org>,
	"Liam R. Howlett" <liam@infradead.org>,
	Vlastimil Babka <vbabka@kernel.org>,
	Mike Rapoport <rppt@kernel.org>,
	Michal Hocko <mhocko@suse.com>,
	Kees Cook <kees@kernel.org>,
	Andrey Ryabinin <ryabinin.a.a@gmail.com>,
	Alexander Potapenko <glider@google.com>,
	Andrey Konovalov <andreyknvl@gmail.com>,
	Dmitry Vyukov <dvyukov@google.com>,
	Vincenzo Frascino <vincenzo.frascino@arm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	kasan-dev@googlegroups.com
Subject: [RFC PATCH v2 07/43] fork: Permit boot-time THREAD_SIZE determination
Date: Tue,  1 Dec 2026 01:51:39 +0000
Message-ID: <20261201015240.1017259-8-ericcurtin17@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261201015240.1017259-1-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com>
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

From: Ryan Roberts <ryan.roberts@arm.com>

THREAD_SIZE is the size of a kernel thread stack. It has been a
compile-time constant, but with vmap stacks it must be a multiple of
PAGE_SIZE, so with boot-time page size selection it can no longer be
fixed at build time.

Defining THREAD_SIZE for the largest supported page size would waste
memory with smaller pages. For example, arm64 needs 16K stacks, but 64K
pages with a vmap stack require 64K; paying that with 4K or 16K pages
would waste 48K per kernel thread.

So allow THREAD_SIZE to be a runtime value. Add THREAD_SIZE_MAX and
THREAD_ALIGN_MAX, defaulting to THREAD_SIZE and
max(THREAD_ALIGN, THREAD_SIZE_MAX), and use THREAD_SIZE_MAX to size
init_stack, thread_union and the init stack in the linker script.

In fork.c, replace the compile-time split between the page allocator
and the kmem_cache based stack allocator with run-time checks of
THREAD_SIZE >= PAGE_SIZE, and make thread_stack_cache_init() return
early when stacks are page based. The weak stub in init/main.c is now
conditional on CONFIG_VMAP_STACK. KASAN's init_task_stack_addr() uses
THREAD_SIZE rather than sizeof() of the stack array.

No functional change when THREAD_SIZE is a compile-time constant.

Signed-off-by: Ryan Roberts <ryan.roberts@arm.com>
Acked-by: Vlastimil Babka <vbabka@suse.cz>
Signed-off-by: Eric Curtin <eric.curtin@docker.com>
(cherry picked from commit 13e7b56091910f3533cee539b7c1ef857f61fe4d)
---
 include/asm-generic/vmlinux.lds.h |  6 +++-
 include/linux/sched.h             |  4 +--
 include/linux/thread_info.h       | 10 +++++-
 init/main.c                       |  2 +-
 kernel/fork.c                     | 53 ++++++++++---------------------
 mm/kasan/report.c                 |  3 +-
 6 files changed, 35 insertions(+), 43 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 2a86599cb620..4df6c8fd38cb 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -56,6 +56,10 @@
 #define LOAD_OFFSET 0
 #endif
 
+#ifndef THREAD_SIZE_MAX
+#define THREAD_SIZE_MAX		THREAD_SIZE
+#endif
+
 /*
  * Only some architectures want to have the .notes segment visible in
  * a separate PT_NOTE ELF Program Header. When this happens, it needs
@@ -428,7 +432,7 @@
 	init_thread_union = .;						\
 	init_stack = .;							\
 	KEEP(*(.data..init_thread_info))				\
-	. = __start_init_stack + THREAD_SIZE;				\
+	. = __start_init_stack + THREAD_SIZE_MAX;			\
 	__end_init_stack = .;
 
 #define JUMP_TABLE_DATA							\
diff --git a/include/linux/sched.h b/include/linux/sched.h
index e4f6323d7855..2b649bbd668a 100644
--- a/include/linux/sched.h
+++ b/include/linux/sched.h
@@ -1998,14 +1998,14 @@ union thread_union {
 #ifndef CONFIG_THREAD_INFO_IN_TASK
 	struct thread_info thread_info;
 #endif
-	unsigned long stack[THREAD_SIZE/sizeof(long)];
+	unsigned long stack[THREAD_SIZE_MAX/sizeof(long)];
 };
 
 #ifndef CONFIG_THREAD_INFO_IN_TASK
 extern struct thread_info init_thread_info;
 #endif
 
-extern unsigned long init_stack[THREAD_SIZE / sizeof(unsigned long)];
+extern unsigned long init_stack[THREAD_SIZE_MAX / sizeof(unsigned long)];
 
 #ifdef CONFIG_THREAD_INFO_IN_TASK
 # define task_thread_info(task)	(&(task)->thread_info)
diff --git a/include/linux/thread_info.h b/include/linux/thread_info.h
index 307b8390fc67..73d0a77a3c2c 100644
--- a/include/linux/thread_info.h
+++ b/include/linux/thread_info.h
@@ -89,7 +89,15 @@ static inline long set_restart_fn(struct restart_block *restart,
 }
 
 #ifndef THREAD_ALIGN
-#define THREAD_ALIGN	THREAD_SIZE
+#define THREAD_ALIGN		THREAD_SIZE
+#endif
+
+#ifndef THREAD_SIZE_MAX
+#define THREAD_SIZE_MAX		THREAD_SIZE
+#endif
+
+#ifndef THREAD_ALIGN_MAX
+#define THREAD_ALIGN_MAX	max(THREAD_ALIGN, THREAD_SIZE_MAX)
 #endif
 
 #define THREADINFO_GFP		(GFP_KERNEL_ACCOUNT | __GFP_ZERO | __GFP_SKIP_KASAN)
diff --git a/init/main.c b/init/main.c
index 3d619be281aa..2a44990521eb 100644
--- a/init/main.c
+++ b/init/main.c
@@ -849,7 +849,7 @@ void __init __weak smp_prepare_boot_cpu(void)
 {
 }
 
-# if THREAD_SIZE >= PAGE_SIZE
+#ifdef CONFIG_VMAP_STACK
 void __init __weak thread_stack_cache_init(void)
 {
 }
diff --git a/kernel/fork.c b/kernel/fork.c
index 5a0db5a89615..87c102ea8d62 100644
--- a/kernel/fork.c
+++ b/kernel/fork.c
@@ -393,45 +393,15 @@ static void free_thread_stack(struct task_struct *tsk)
  * Allocate pages if THREAD_SIZE is >= PAGE_SIZE, otherwise use a
  * kmemcache based allocator.
  */
-#if THREAD_SIZE >= PAGE_SIZE
-
-static void thread_stack_free_rcu(struct rcu_head *rh)
-{
-	__free_pages(virt_to_page(rh), THREAD_SIZE_ORDER);
-}
-
-static void thread_stack_delayed_free(struct task_struct *tsk)
-{
-	struct rcu_head *rh = tsk->stack;
-
-	call_rcu(rh, thread_stack_free_rcu);
-}
-
-static int alloc_thread_stack_node(struct task_struct *tsk, int node)
-{
-	struct page *page = alloc_pages_node(node, THREADINFO_GFP,
-					     THREAD_SIZE_ORDER);
-
-	if (likely(page)) {
-		tsk->stack = kasan_reset_tag(page_address(page));
-		return 0;
-	}
-	return -ENOMEM;
-}
-
-static void free_thread_stack(struct task_struct *tsk)
-{
-	thread_stack_delayed_free(tsk);
-	tsk->stack = NULL;
-}
-
-#else /* !(THREAD_SIZE >= PAGE_SIZE) */
 
 static struct kmem_cache *thread_stack_cache;
 
 static void thread_stack_free_rcu(struct rcu_head *rh)
 {
-	kmem_cache_free(thread_stack_cache, rh);
+	if (THREAD_SIZE >= PAGE_SIZE)
+		__free_pages(virt_to_page(rh), THREAD_SIZE_ORDER);
+	else
+		kmem_cache_free(thread_stack_cache, rh);
 }
 
 static void thread_stack_delayed_free(struct task_struct *tsk)
@@ -444,7 +414,16 @@ static void thread_stack_delayed_free(struct task_struct *tsk)
 static int alloc_thread_stack_node(struct task_struct *tsk, int node)
 {
 	unsigned long *stack;
-	stack = kmem_cache_alloc_node(thread_stack_cache, THREADINFO_GFP, node);
+	struct page *page;
+
+	if (THREAD_SIZE >= PAGE_SIZE) {
+		page = alloc_pages_node(node, THREADINFO_GFP, THREAD_SIZE_ORDER);
+		stack = likely(page) ? page_address(page) : NULL;
+	} else {
+		stack = kmem_cache_alloc_node(thread_stack_cache,
+					      THREADINFO_GFP, node);
+	}
+
 	stack = kasan_reset_tag(stack);
 	tsk->stack = stack;
 	return stack ? 0 : -ENOMEM;
@@ -458,13 +437,15 @@ static void free_thread_stack(struct task_struct *tsk)
 
 void thread_stack_cache_init(void)
 {
+	if (THREAD_SIZE >= PAGE_SIZE)
+		return;
+
 	thread_stack_cache = kmem_cache_create_usercopy("thread_stack",
 					THREAD_SIZE, THREAD_SIZE, 0, 0,
 					THREAD_SIZE, NULL);
 	BUG_ON(thread_stack_cache == NULL);
 }
 
-#endif /* THREAD_SIZE >= PAGE_SIZE */
 #endif /* CONFIG_VMAP_STACK */
 
 /* SLAB cache for signal_struct structures (tsk->signal) */
diff --git a/mm/kasan/report.c b/mm/kasan/report.c
index e804b1e1f886..7b170efd224b 100644
--- a/mm/kasan/report.c
+++ b/mm/kasan/report.c
@@ -366,8 +366,7 @@ static inline bool kernel_or_module_addr(const void *addr)
 static inline bool init_task_stack_addr(const void *addr)
 {
 	return addr >= (void *)&init_thread_union.stack &&
-		(addr <= (void *)&init_thread_union.stack +
-			sizeof(init_thread_union.stack));
+		(addr <= (void *)&init_thread_union.stack + THREAD_SIZE);
 }
 
 static void print_address_description(void *addr, u8 tag,
