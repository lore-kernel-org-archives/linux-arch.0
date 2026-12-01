Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099132;
	b=cIh739ZzAq6oSijhJKV6hktFhiTborTVoXU/i5NVFVwHNyjfWFJoGppwSGQv4eOwzpIW
	 ixp4zCRQhekEGtENUZSKl99cejzAm3R/MzSE1wV3U7mBhAS9TivuvQfpMH5PE6qrn1/0w
	 qdXRw9qtT7Hfwz/GWmPaIhni8bMBZw4ttEgx9XehruXTRg/bIZJVl5eY6KrBjIJ6X6aWL
	 yAB1XAziYfPKoI+MWGc3fX2vTdNENwqw9Vj1eVr03pPCc7EsLij8HOMJW2A7aQ/OYkRlr
	 JR8N8OharyO/eIxalxSBT6t+lE/EODWT5o3D57o4pA6OjYq2S/8qgGKqnjlLWKK4f9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099132;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=rxVfbzJ22bFavhMwa3T+/dNizAgPDE9q+u5vIj+aSn0=;
	b=CWocVKksWdjmDlSEeh+wabw12Tn1qhb7d1REmZlGtJL40CykeX13PkNn+vYyTFnZXYTd
	 LvJIieBWP8+PRybkpXuXPKxR6Ad9mDXw/2V7ic7x8iDETVrbkNC9hZoK39NIWrSnLcjp1
	 WWR6rGKt8ZSE0KnaDg0mTxnq8Y+1md8lAroBZxdTw4YvH6aS8qbMW6+O/aisM+6of0ydC
	 eonpOcYWc4jvOt8NKuH/CQ1EuPjXyQ8136Vy/X+chdW3tn2eAe18zerP9Vk3e7Af8XPG4
	 02vW8N7iFQeUgNGTbV0/qX5Mga5+LwZftMw2a4XvqC8bcxuraqiZRcjhAXjWl33SsAg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2OV2oiy;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBDEC606A31A;
	Tue,  1 Dec 2026 04:25:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=i2OV2oiy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 99EDD1F0089F;
	Tue,  1 Dec 2026 04:25:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099131;
	bh=rxVfbzJ22bFavhMwa3T+/dNizAgPDE9q+u5vIj+aSn0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=i2OV2oiyvhx2yucg4Lio5yrQJqnIKp8pCyma0Yt2t6rVXxkFhzF6b64UAXtW12Umu
	 tB/B7DqG/yUYZ3WmZG0uf/e5objIUcRzMkO5CYPCR47JVErzSKnbE38h68hjvI/f5G
	 eeobvqUJpnU+kQx7XCI68DHw8Mxo+VHGYbn0arTcuX++0Ih29aCVsL+PwQNgBI/2td
	 5ywNhtHbJ7ZjM7z45COY689WKtePISkciD48l5ZLhHbWYHON0peAQPCv7Smg3AtHwE
	 4vG3ESWRTzFfA6k8XwoyIeW0bwky0Qo5wK6wwE2C7uv1a+y7O24KxkCBIhKbKAkoFR
	 fmEMHvDa9Rwmg==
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
Subject: [PATCH v3 11/22] rcu: Mark the Tiny RCU rcu_is_watching() notrace
Date: Mon, 30 Nov 2026 20:21:50 -0800
Message-ID: <20261201042201.3199928-12-song@kernel.org>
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

ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
taken the recursion lock. The Tree RCU version is a notrace function,
but the Tiny RCU version is a plain inline function. An out-of-line copy
of it is untraced only because inline implies notrace.

Mark it notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/rcutiny.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
index e56ded733b1b..38a3427de0c7 100644
--- a/include/linux/rcutiny.h
+++ b/include/linux/rcutiny.h
@@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
 void rcu_scheduler_starting(void);
 static inline void rcu_end_inkernel_boot(void) { }
 static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
-static inline bool rcu_is_watching(void) { return true; }
+static inline bool notrace rcu_is_watching(void) { return true; }
 static inline void rcu_momentary_eqs(void) { }
 
 /* Avoid RCU read-side critical sections leaking across. */
-- 
2.53.1-Meta

