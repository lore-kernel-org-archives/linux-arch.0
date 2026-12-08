Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764957;
	b=sxobjTdMI0awgygS1nq15j+3jSGLyyAlLYXtQ5MiFOHnyI4/ntbk+Cjx4dZ/rY9yTzjj
	 eWeQZiuikezAbbkvg8RxQCv3qu8DIcYSNK23KGsWGL0Yj9ttCae4K4t4cGy3J6o2hQ72a
	 a3NfgbIDqRRMQBfpOmo/W07H9PjVSHwkTQqcoQjd9ufkBVN/S5MsWuBFH7+7vcfFytOOA
	 2pIYKMomd5ntPMWC9zEI533mV1buSz7UCpucFqwP2GMnE6kTHMYS9TFsUf2di3Wqzeiay
	 jtLuj15nQZJdkveOWELC9FV0VTgnlhFSIOJ/PkV2vCrjbPqEIsiHTdlTVkv9WqziKfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764957;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hsl54qJ2mdLxqZLuuqJgBnAV2M7Khb4Zinxc4MGIovM=;
	b=F+8TySSrG1yK+8XWGa9ZGXqFVNvTrKo8bJc1/2IZxshVk845jAieLxfhrnTRu1/IV7Kt
	 UgS1vkXWU1t/QJdGk0eznW1IfE9FhYh1rlQmBtZ2UF4CrHChvBSyOW+n93hBlKJ1+gRxG
	 s7ZJjObf6nCClxLfk76iep/mIPCKJ7Nzk/uaiMCRKEAzKPjPGyrDyrctOq4nbZpUQ7x5e
	 aJdKzQ5GsSq2B9sPeXR/tYQPFzPJniUBbN8bkyYUwf6l//Po+zhkyY/P3KOLQSe7XvBAO
	 x9rYFAIa0vVEAGmJquCNFlQRajB+fmisR7DZQdsAUUU2FfOZ9JTL/WrP6Aelt+H1TJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="NaDSIyd/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED47606A335;
	Tue,  8 Dec 2026 21:22:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NaDSIyd/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CED021F0092B;
	Tue,  8 Dec 2026 21:22:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764956;
	bh=hsl54qJ2mdLxqZLuuqJgBnAV2M7Khb4Zinxc4MGIovM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=NaDSIyd/KyKYp0ZBLrr46ghzlMsmx21/NTtWutiv4YWWXx0sRhfh/fP+DfwBwBzLO
	 aN/NbzupdBsv1Kp7ZFauu76R7WHa11QixTFonPU3qG8lOojWHOOGdOpcYAYHvGBZgR
	 RvXDAOEn03cwFNJm3ZcB/tTmcMFK0idBNXlyK4uB3LnmAj0RltWFIy8PjRgpYBMq+Q
	 /22oAx/DJ9U0AnE/f6NvrECmVgKuCEuCItQPlPB47PwKm2tYfY4mOoIdkjP45Z8hti
	 zEvLX7nfUt1JaJU+XK4R0yv+lq7tb4GuekymyuMD8rtLWrUWvL/9iyTvg3EthfQy/e
	 d2LE4mFK0PjMg==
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
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	Christophe Leroy <chleroy@kernel.org>,
	linuxppc-dev@lists.ozlabs.org,
	Huacai Chen <chenhuacai@kernel.org>,
	WANG Xuerui <kernel@xen0n.name>,
	loongarch@lists.linux.dev
Subject: [PATCH v4 21/31] powerpc, loongarch: Make the livepatch IP setters __always_inline
Date: Tue,  8 Dec 2026 13:20:13 -0800
Message-ID: <20261208212023.2149318-22-song@kernel.org>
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

klp_ftrace_handler() is the notrace ftrace callback that redirects a
livepatched function to its new version. It calls
ftrace_regs_set_instruction_pointer(), which uses regs_set_return_ip()
on powerpc and instruction_pointer_set() on loongarch. These are plain
inline functions, as is set_return_regs_changed(), which
regs_set_return_ip() calls. An out-of-line copy of any of them is
untraced only because inline implies notrace.

Make them __always_inline, which implies notrace. On the other
architectures with livepatch, ftrace_regs_set_instruction_pointer() sets
the register directly. No functional change.

Cc: Madhavan Srinivasan <maddy@linux.ibm.com>
Cc: Michael Ellerman <mpe@ellerman.id.au>
Cc: Nicholas Piggin <npiggin@gmail.com>
Cc: Christophe Leroy <chleroy@kernel.org>
Cc: linuxppc-dev@lists.ozlabs.org
Cc: Huacai Chen <chenhuacai@kernel.org>
Cc: WANG Xuerui <kernel@xen0n.name>
Cc: loongarch@lists.linux.dev
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 arch/loongarch/include/asm/ptrace.h | 2 +-
 arch/powerpc/include/asm/ptrace.h   | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/arch/loongarch/include/asm/ptrace.h b/arch/loongarch/include/asm/ptrace.h
index 2a7ed442d905..ed9def8a003d 100644
--- a/arch/loongarch/include/asm/ptrace.h
+++ b/arch/loongarch/include/asm/ptrace.h
@@ -48,7 +48,7 @@ static inline unsigned long kernel_stack_pointer(struct pt_regs *regs)
  * sense on LoongArch.  We rather want an error if they get invoked.
  */
 
-static inline void instruction_pointer_set(struct pt_regs *regs, unsigned long val)
+static __always_inline void instruction_pointer_set(struct pt_regs *regs, unsigned long val)
 {
 	regs->csr_era = val;
 }
diff --git a/arch/powerpc/include/asm/ptrace.h b/arch/powerpc/include/asm/ptrace.h
index d53c4dd4d8b6..43c633a8f289 100644
--- a/arch/powerpc/include/asm/ptrace.h
+++ b/arch/powerpc/include/asm/ptrace.h
@@ -174,7 +174,7 @@ extern unsigned long profile_pc(struct pt_regs *regs);
 #define profile_pc(regs) instruction_pointer(regs)
 #endif
 
-static inline void set_return_regs_changed(void)
+static __always_inline void set_return_regs_changed(void)
 {
 #ifdef CONFIG_PPC_BOOK3S_64
 	WRITE_ONCE(local_paca->hsrr_valid, 0);
@@ -182,7 +182,7 @@ static inline void set_return_regs_changed(void)
 #endif
 }
 
-static inline void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
+static __always_inline void regs_set_return_ip(struct pt_regs *regs, unsigned long ip)
 {
 	regs->nip = ip;
 	set_return_regs_changed();
-- 
2.53.1-Meta

