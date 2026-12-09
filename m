Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796785728;
	b=TQGYOVULWat1cqudJQaYRvYX2O8BIFRrOGfebbZ3B+Q56rdqIP8nzpBG7QTDyWcpX/an
	 A8NdUQvtz11eozAINrfW4ZnDvVvXqAbW6qQhCJnctX2N3pDQgBxRdY7e0PQKFqDbTWwsD
	 sQu+Ze+6C50u7ZZ5Qn6XpRPCSle9LyBElJF/dze6JppwW1uFrokw2Zrms4f0aFzqVjV/N
	 KViX+nemQWfFRHLKxQFaMQkHFy9SDtOwij1rYG70d/egWGn9JMq/0r+kax4es7UKd6YSK
	 z3VMhOMe/k64quAkXHh0Noc1zqmIacuPk7KAfpZLFsqJXEE5xJZ/dtSxtgl5s0q6hkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796785728;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=3RZC0AJzMOzSST8v8P3u/w/8H0sayWhCCjtBWuPfSH4=;
	b=I145ykbOSyc9RrIlv38ZCH2GkkvKQ8mkoCXLuR9YLz1uBwvZrzlAUQb58ErrUPDPIJWG
	 oT5Gf2jyPbb+YhawtnQL2xd2F+3/pJHHdIYM2lggEwp7pz1hEAq1eyE11xwt8Wx3uXVQq
	 Jmnus0uMnC3Rm9Kh9Uyl6MARa/kiqeGcJZ+aqKpxl+MPC9X196G0Qb0e4n/6WenvXBV7b
	 l5zXK8TwT2GL8/PxvPPTtDJv9EGTL9IE38Z/ErWVqUiNF+kLL132B9ULMrArSAGE1ev/K
	 mIQkx19EjvHTTV0Nfb8XK4LsB8J+NP61l/LeFy5eqblMVawyecxIfyF85k9ML9A5ULA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.100
Received: from out28-100.mail.aliyun.com (out28-100.mail.aliyun.com [115.124.28.100])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F15FF606A31D;
	Wed,  9 Dec 2026 03:08:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F15FF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.0406858-0.00281757-0.956497;FP=10205750527653332211|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033037033194;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=23;RT=23;SR=0;TI=SMTPD_---.kJb0nMF_1796785712;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kJb0nMF_1796785712 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 11:08:34 +0800
Subject: Re: [PATCH v4 03/31] bpf: Make bpf_spin_lock helpers __always_inline
To: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com,
 kernel-team@meta.com, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko <andrii@kernel.org>,
 bpf@vger.kernel.org, Thomas Gleixner <tglx@kernel.org>,
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>,
 Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>,
 x86@kernel.org, Juergen Gross <jgross@suse.com>
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-4-song@kernel.org>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <5d11728a-c1cd-70e4-399c-580fe8a08a95@open-hieco.net>
Date: Wed, 9 Dec 2026 11:08:39 +0800
User-Agent: Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:78.0) Gecko/20100101
 Thunderbird/78.14.0
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261208212023.2149318-4-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit



On 2026/12/9 5:19, Song Liu wrote:
> Commit 178c54666f9c ("bpf: Mark bpf_spin_{lock,unlock}() helpers with
> notrace correctly") made bpf_spin_lock() and bpf_spin_unlock()
> untraceable, so that an fentry program that also takes the lock cannot
> deadlock. These helpers call the static inline functions
> __bpf_spin_lock_irqsave(), __bpf_spin_unlock_irqrestore(),
> __bpf_spin_lock() and __bpf_spin_unlock(). __bpf_spin_unlock() releases
> the lock with queued_spin_unlock(), which is a plain inline function on
> x86 with CONFIG_PARAVIRT_SPINLOCKS. The generic version is
> __always_inline. __bpf_spin_unlock_irqrestore(), __bpf_spin_unlock()
> and queued_spin_unlock() run with the lock held, so an fentry program
> attached to an out-of-line copy of one of them can hit the same
> deadlock. These copies are untraced today only because inline implies
> notrace.
> 
> Make all of these helpers __always_inline, which implies notrace, so
> that they stay untraced. Later patches in this series do the same for
> the arm64, powerpc and loongarch atomic helpers that the lock uses.
> This does not cover the out-of-line functions that the lock can call,
> such as the queued spinlock slow path, which are traceable today. No
> functional change.

Reviewed-by: Li kunyu <likunyu@open-hieco.net>

> Cc: Alexei Starovoitov <ast@kernel.org>
> Cc: Daniel Borkmann <daniel@iogearbox.net>
> Cc: Andrii Nakryiko <andrii@kernel.org>
> Cc: bpf@vger.kernel.org
> Cc: Thomas Gleixner <tglx@kernel.org>
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Borislav Petkov <bp@alien8.de>
> Cc: Dave Hansen <dave.hansen@linux.intel.com>
> Cc: "H. Peter Anvin" <hpa@zytor.com>
> Cc: x86@kernel.org
> Cc: Juergen Gross <jgross@suse.com>
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>
> ---
>  arch/x86/include/asm/paravirt-spinlock.h |  2 +-
>  kernel/bpf/helpers.c                     | 12 ++++++------
>  2 files changed, 7 insertions(+), 7 deletions(-)
> 
> diff --git a/arch/x86/include/asm/paravirt-spinlock.h b/arch/x86/include/asm/paravirt-spinlock.h
> index 302bc2ba3a75..334d7f727f56 100644
> --- a/arch/x86/include/asm/paravirt-spinlock.h
> +++ b/arch/x86/include/asm/paravirt-spinlock.h
> @@ -71,7 +71,7 @@ static inline void queued_spin_lock_slowpath(struct qspinlock *lock, u32 val)
>  	pv_queued_spin_lock_slowpath(lock, val);
>  }
>  
> -static inline void queued_spin_unlock(struct qspinlock *lock)
> +static __always_inline void queued_spin_unlock(struct qspinlock *lock)
>  {
>  	kcsan_release();
>  	pv_queued_spin_unlock(lock);
> diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
> index 0f4a70968240..f8dcc37938e0 100644
> --- a/kernel/bpf/helpers.c
> +++ b/kernel/bpf/helpers.c
> @@ -284,7 +284,7 @@ const struct bpf_func_proto bpf_get_current_comm_proto = {
>  
>  #if defined(CONFIG_QUEUED_SPINLOCKS) || defined(CONFIG_BPF_ARCH_SPINLOCK)
>  
> -static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
>  {
>  	arch_spinlock_t *l = (void *)lock;
>  	union {
> @@ -299,7 +299,7 @@ static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
>  	arch_spin_lock(l);
>  }
>  
> -static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
>  {
>  	arch_spinlock_t *l = (void *)lock;
>  
> @@ -309,7 +309,7 @@ static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
>  
>  #else
>  
> -static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
>  {
>  	atomic_t *l = (void *)lock;
>  
> @@ -319,7 +319,7 @@ static inline void __bpf_spin_lock(struct bpf_spin_lock *lock)
>  	} while (atomic_xchg(l, 1));
>  }
>  
> -static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
>  {
>  	atomic_t *l = (void *)lock;
>  
> @@ -330,7 +330,7 @@ static inline void __bpf_spin_unlock(struct bpf_spin_lock *lock)
>  
>  static DEFINE_PER_CPU(unsigned long, irqsave_flags);
>  
> -static inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_lock_irqsave(struct bpf_spin_lock *lock)
>  {
>  	unsigned long flags;
>  
> @@ -353,7 +353,7 @@ const struct bpf_func_proto bpf_spin_lock_proto = {
>  	.arg1_btf_id    = BPF_PTR_POISON,
>  };
>  
> -static inline void __bpf_spin_unlock_irqrestore(struct bpf_spin_lock *lock)
> +static __always_inline void __bpf_spin_unlock_irqrestore(struct bpf_spin_lock *lock)
>  {
>  	unsigned long flags;
>  
> 

-- 
thanks,
kunyu
