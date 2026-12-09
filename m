Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.28.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796795864;
	b=pmzFhf+8H49cS9GdzSzh2QfgjwQnWIPIy1LQS6g2NEKnXgp0dG3Fhpm78evY8u99HLCi
	 HFHZjfUoqSlQWPr8/xqP02t2190jmsJOAffIKE/LiCYzrlVFs1P4shwOP50T0dU9auYgp
	 gXa4Tyfxha16kFK5lSWZd+VE3biZsK6RUAUG3Ra2CczYhNRpBBK2AXe4OxrdOMUjMR8Hh
	 pcbDAnupq0HP5yMa5JBMPU44gtKLbRiUbjclSwDLIhGOpXyd1da1eAhrmbQN3bDc1kQDo
	 DGrQWHLz6aGAMZN0ieGWvN4uO9Mb3uxAMoyL+0+1Paq+nPfca8COSLS3ThV22B09EqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796795864;
	h=DMARC-Filter:X-Alimail-AntiSpam:Received:Subject:To:Cc:References:
	 From:Message-ID:Date:User-Agent:MIME-Version:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Mw829ranpnbIgnfpz03/LtUcPqoZa2HsMvgmAYXnJkI=;
	b=YwnT6EFyJOFk6u1reFY7IUlsfnNZ0h4p0HPVGGXjCWPH7wZB3f1cu5hBrzm98+/esg3I
	 XzMv0x2woR32S2Mfpguv9JYdaD3UuDTxHNMY5KHMIr5gtFjA2CiE87cph/Zg3RuyPshRv
	 uxQNGZFXzLJO5aEP10oTw65bpWgASlHErIduBUORL6XsbHwVRsgh1VHqPb/TiCfHaOuvR
	 W7d5enOVSL0FXE2JeAitYI8GFFhTQHHTFohfTKHqmmimY4N+w3FP46BEfv2o3uUR04E7z
	 ttTvlmKX43cDm9NTMllf4mhmO+9MtFDoqA3ESN1xKULUIQAv8zCyfU80d8HxoB/IQmw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=open-hieco.net;
	spf=pass smtp.mailfrom=open-hieco.net;
	arc=none smtp.remote-ip=115.124.28.145
Received: from out28-145.mail.aliyun.com (out28-145.mail.aliyun.com [115.124.28.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B77F6606A320;
	Wed,  9 Dec 2026 05:57:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B77F6606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=open-hieco.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=open-hieco.net
X-Alimail-AntiSpam:AC=CONTINUE;BC=0.07436259|-1;CH=green;DM=|CONTINUE|false|;DS=CONTINUE|ham_regular_dialog|0.259298-0.0259674-0.714735;FP=12426293407859246267|0|0|0|0|-1|-1|-1;HT=maildocker-contentspam033032056217;MF=likunyu@open-hieco.net;NM=1;PH=DS;RN=16;RT=16;SR=0;TI=SMTPD_---.kJoq4kH_1796795855;
Received: from 172.18.25.145(mailfrom:likunyu@open-hieco.net fp:SMTPD_---.kJoq4kH_1796795855 cluster:ay29)
          by smtp.aliyun-inc.com;
          Wed, 09 Dec 2026 13:57:37 +0800
Subject: Re: [PATCH v4 06/31] u64_stats: Make the update helpers used by BPF
 __always_inline
To: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 live-patching@vger.kernel.org
Cc: rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
 peterz@infradead.org, ojeda@kernel.org, david.laight.linux@gmail.com,
 kernel-team@meta.com, Ingo Molnar <mingo@redhat.com>,
 Will Deacon <will@kernel.org>, Boqun Feng <boqun@kernel.org>,
 bpf@vger.kernel.org
References: <20261208212023.2149318-1-song@kernel.org>
 <20261208212023.2149318-7-song@kernel.org>
From: Li kunyu <likunyu@open-hieco.net>
Message-ID: <3cb39f2b-ee52-01a4-5b1d-ec9b6806f662@open-hieco.net>
Date: Wed, 9 Dec 2026 13:57:43 +0800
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
In-Reply-To: <20261208212023.2149318-7-song@kernel.org>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 7bit



On 2026/12/9 5:19, Song Liu wrote:
> bpf_prog_inc_misses_counter() is notrace because it runs when a BPF
> program was not run due to recursion. If it could call traced code, an
> fentry program attached to that code would recurse forever. It calls
> u64_stats_update_begin_irqsave(), u64_stats_inc() and
> u64_stats_update_end_irqrestore(). The BPF trampoline calls
> u64_stats_add() and u64_stats_inc() from __update_prog_stats() in the
> same way. These are plain inline helpers, so an out-of-line copy is
> untraced only because inline implies notrace.
> 
> Make these helpers, and the __u64_stats_*() helpers they call,
> __always_inline, which implies notrace. On 32-bit, the update helpers
> take a seqcount, so do the same for the seqcount write helpers and the
> seqcount_t property helpers they use. On 64-bit, they use local64_t;
> the local_t helpers that this ends up in are handled in separate
> patches. No functional change.

Reviewed-by: Li kunyu <likunyu@open-hieco.net>

> 
> Cc: Ingo Molnar <mingo@redhat.com>
> Cc: Will Deacon <will@kernel.org>
> Cc: Boqun Feng <boqun@kernel.org>
> Cc: bpf@vger.kernel.org
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>
> ---
>  include/linux/seqlock.h        | 16 ++++++++--------
>  include/linux/u64_stats_sync.h | 30 +++++++++++++++---------------
>  2 files changed, 23 insertions(+), 23 deletions(-)
> 
> diff --git a/include/linux/seqlock.h b/include/linux/seqlock.h
> index f865491c4f2c..b220a3002ea6 100644
> --- a/include/linux/seqlock.h
> +++ b/include/linux/seqlock.h
> @@ -197,7 +197,7 @@ __seqprop_##lockname##_assert(const seqcount_##lockname##_t *s)		\
>   * __seqprop() for seqcount_t
>   */
>  
> -static inline seqcount_t *__seqprop_ptr(seqcount_t *s)
> +static __always_inline seqcount_t *__seqprop_ptr(seqcount_t *s)
>  {
>  	return s;
>  }
> @@ -212,12 +212,12 @@ static inline unsigned __seqprop_sequence(const seqcount_t *s)
>  	return smp_load_acquire(&s->sequence);
>  }
>  
> -static inline bool __seqprop_preemptible(const seqcount_t *s)
> +static __always_inline bool __seqprop_preemptible(const seqcount_t *s)
>  {
>  	return false;
>  }
>  
> -static inline void __seqprop_assert(const seqcount_t *s)
> +static __always_inline void __seqprop_assert(const seqcount_t *s)
>  {
>  	lockdep_assert_preemption_disabled();
>  }
> @@ -426,7 +426,7 @@ do {									\
>  	do_raw_write_seqcount_begin(seqprop_ptr(s));			\
>  } while (0)
>  
> -static inline void do_raw_write_seqcount_begin(seqcount_t *s)
> +static __always_inline void do_raw_write_seqcount_begin(seqcount_t *s)
>  {
>  	kcsan_nestable_atomic_begin();
>  	s->sequence++;
> @@ -447,7 +447,7 @@ do {									\
>  		preempt_enable();					\
>  } while (0)
>  
> -static inline void do_raw_write_seqcount_end(seqcount_t *s)
> +static __always_inline void do_raw_write_seqcount_end(seqcount_t *s)
>  {
>  	smp_wmb();
>  	s->sequence++;
> @@ -473,7 +473,7 @@ do {									\
>  	do_write_seqcount_begin_nested(seqprop_ptr(s), subclass);	\
>  } while (0)
>  
> -static inline void do_write_seqcount_begin_nested(seqcount_t *s, int subclass)
> +static __always_inline void do_write_seqcount_begin_nested(seqcount_t *s, int subclass)
>  {
>  	seqcount_acquire(&s->dep_map, subclass, 0, _RET_IP_);
>  	do_raw_write_seqcount_begin(s);
> @@ -499,7 +499,7 @@ do {									\
>  	do_write_seqcount_begin(seqprop_ptr(s));			\
>  } while (0)
>  
> -static inline void do_write_seqcount_begin(seqcount_t *s)
> +static __always_inline void do_write_seqcount_begin(seqcount_t *s)
>  {
>  	do_write_seqcount_begin_nested(s, 0);
>  }
> @@ -519,7 +519,7 @@ do {									\
>  		preempt_enable();					\
>  } while (0)
>  
> -static inline void do_write_seqcount_end(seqcount_t *s)
> +static __always_inline void do_write_seqcount_end(seqcount_t *s)
>  {
>  	seqcount_release(&s->dep_map, _RET_IP_);
>  	do_raw_write_seqcount_end(s);
> diff --git a/include/linux/u64_stats_sync.h b/include/linux/u64_stats_sync.h
> index f47cf4d78ad7..61d39dc0efc0 100644
> --- a/include/linux/u64_stats_sync.h
> +++ b/include/linux/u64_stats_sync.h
> @@ -92,7 +92,7 @@ static inline void u64_stats_set(u64_stats_t *p, u64 val)
>  	local64_set(&p->v, val);
>  }
>  
> -static inline void u64_stats_add(u64_stats_t *p, unsigned long val)
> +static __always_inline void u64_stats_add(u64_stats_t *p, unsigned long val)
>  {
>  	local64_add(val, &p->v);
>  }
> @@ -102,16 +102,16 @@ static inline void u64_stats_sub(u64_stats_t *p, s64 val)
>  	local64_sub(val, &p->v);
>  }
>  
> -static inline void u64_stats_inc(u64_stats_t *p)
> +static __always_inline void u64_stats_inc(u64_stats_t *p)
>  {
>  	local64_inc(&p->v);
>  }
>  
>  static inline void u64_stats_init(struct u64_stats_sync *syncp) { }
> -static inline void __u64_stats_update_begin(struct u64_stats_sync *syncp) { }
> -static inline void __u64_stats_update_end(struct u64_stats_sync *syncp) { }
> -static inline unsigned long __u64_stats_irqsave(void) { return 0; }
> -static inline void __u64_stats_irqrestore(unsigned long flags) { }
> +static __always_inline void __u64_stats_update_begin(struct u64_stats_sync *syncp) { }
> +static __always_inline void __u64_stats_update_end(struct u64_stats_sync *syncp) { }
> +static __always_inline unsigned long __u64_stats_irqsave(void) { return 0; }
> +static __always_inline void __u64_stats_irqrestore(unsigned long flags) { }
>  static inline unsigned int __u64_stats_fetch_begin(const struct u64_stats_sync *syncp)
>  {
>  	return 0;
> @@ -145,7 +145,7 @@ static inline void u64_stats_set(u64_stats_t *p, u64 val)
>  	p->v = val;
>  }
>  
> -static inline void u64_stats_add(u64_stats_t *p, unsigned long val)
> +static __always_inline void u64_stats_add(u64_stats_t *p, unsigned long val)
>  {
>  	p->v += val;
>  }
> @@ -155,7 +155,7 @@ static inline void u64_stats_sub(u64_stats_t *p, s64 val)
>  	p->v -= val;
>  }
>  
> -static inline void u64_stats_inc(u64_stats_t *p)
> +static __always_inline void u64_stats_inc(u64_stats_t *p)
>  {
>  	p->v++;
>  }
> @@ -166,19 +166,19 @@ static inline void u64_stats_inc(u64_stats_t *p)
>  		seqcount_init(&__s->seq);		\
>  	} while (0)
>  
> -static inline void __u64_stats_update_begin(struct u64_stats_sync *syncp)
> +static __always_inline void __u64_stats_update_begin(struct u64_stats_sync *syncp)
>  {
>  	preempt_disable_nested();
>  	write_seqcount_begin(&syncp->seq);
>  }
>  
> -static inline void __u64_stats_update_end(struct u64_stats_sync *syncp)
> +static __always_inline void __u64_stats_update_end(struct u64_stats_sync *syncp)
>  {
>  	write_seqcount_end(&syncp->seq);
>  	preempt_enable_nested();
>  }
>  
> -static inline unsigned long __u64_stats_irqsave(void)
> +static __always_inline unsigned long __u64_stats_irqsave(void)
>  {
>  	unsigned long flags;
>  
> @@ -186,7 +186,7 @@ static inline unsigned long __u64_stats_irqsave(void)
>  	return flags;
>  }
>  
> -static inline void __u64_stats_irqrestore(unsigned long flags)
> +static __always_inline void __u64_stats_irqrestore(unsigned long flags)
>  {
>  	local_irq_restore(flags);
>  }
> @@ -213,7 +213,7 @@ static inline void u64_stats_update_end(struct u64_stats_sync *syncp)
>  	__u64_stats_update_end(syncp);
>  }
>  
> -static inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync *syncp)
> +static __always_inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync *syncp)
>  {
>  	unsigned long flags = __u64_stats_irqsave();
>  
> @@ -221,8 +221,8 @@ static inline unsigned long u64_stats_update_begin_irqsave(struct u64_stats_sync
>  	return flags;
>  }
>  
> -static inline void u64_stats_update_end_irqrestore(struct u64_stats_sync *syncp,
> -						   unsigned long flags)
> +static __always_inline void u64_stats_update_end_irqrestore(struct u64_stats_sync *syncp,
> +							    unsigned long flags)
>  {
>  	__u64_stats_update_end(syncp);
>  	__u64_stats_irqrestore(flags);
> 

-- 
thanks,
kunyu
