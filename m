Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796154358;
	b=LO1lbBAZfK7+EMLwbtpIcQoCw2sbyMOI4pNAbVCYrjEOWv7waWMfAEZ7+VpseCFrqudD
	 FwLdJAFbwouVuqjSK3DoXY7n70W7NVGXaDcIR3lbk9f4p2MwPuGVwLsNjODUWCibTpG4z
	 +EbQKfqrRc4MQcnxWCEE73KOytaQcBoOboFL/ZI2HItQsG1yCHjOSZeh3GU3dRLOZ7T9Y
	 l9BsvkcLNQGKrnChPqyjaNH6N53qvPdQePdS6lEc2czIzqmYsjl483+NQuoEcyC5uDLSw
	 c0PwF5olkR9cqUntYrCGfUEam9TJM2WTl3jtWd4r6IKpqzOhD3YG0+KrcOTmKWX5vNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796154358;
	h=Received:DKIM-Signature:Received:Date:From:To:Cc:Subject:Message-ID:
	 Reply-To:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=6wdXBE+RltHMdT+PJz161w8I7DBIuRjsF8P16qItBGQ=;
	b=xXRuIEzWuGUJOuD/I8v99dX19fy632SYKpSoYPYmQP93XpWPBzPZNJ6UTpUIc6T44TGD
	 5BHS3l/9kTAplbYKCNA7NwAmRQ616L47khGJIo97EtoI99FQKjWfjkZIPTL81ob8mkAXb
	 zVs6KD/4cUSG3nG3lksqgA9wSpWlCbN8K/mFbEAASiXED5Ctd2SB5r5wqiXQV9zdALlJU
	 kxAMokMTniM54eSjIc3ZGE/cF3g9nWfp7qHL4s400Wg41z370cnC8kcc6S9gN0MSWDzPF
	 V2kN4HYQaKk2AgKYxqs5Nd3Zy4vICggUgzGOdibWU5le7mLsY/nRAGTiXtkK1vxs5ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="ihdyvUB/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A949606A337;
	Tue,  1 Dec 2026 19:45:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ihdyvUB/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D5E171F000C1;
	Tue,  1 Dec 2026 19:45:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796154357;
	bh=6wdXBE+RltHMdT+PJz161w8I7DBIuRjsF8P16qItBGQ=;
	h=Date:From:To:Cc:Subject:Reply-To:References:In-Reply-To;
	b=ihdyvUB/4Ec/XVNosMIMacM9Gwce/t15AZs3B9bp649bdpDgOEP4JmtrzfnVjzk8E
	 v3Mc6JYzJtlGSmWFwAB/ChEYl8QWqAOR1xkOGOwG3PMDguxiRkB5EhxPcPS0iI3+Cp
	 OfVCP/xEI7Irwe/phn/p183XaqNvOUDmcB5YKqustRsMlifSMlavymdz6aWk+iOIyu
	 UVqPKHdE9WXDNTlZ+qOAgrj5LetTBzRtw3CgqHHcDr39w0uwpQdY3vj2ODnsFPwlrm
	 afHEX9L8DjMvv9qsmQWfGr/RnQaLQRz3WuMQ9ygObdWq+hB4o8nBQve+q3g2+7I90O
	 B7uJF1ugSb46Q==
Received: by paulmck-ThinkPad-P17-Gen-1.home (Postfix, from userid 1000)
	id 91973CE18FD; Tue,  1 Dec 2026 11:45:57 -0800 (PST)
Date: Tue, 1 Dec 2026 11:45:57 -0800
From: "Paul E. McKenney" <paulmck@kernel.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org, bpf@vger.kernel.org,
	rostedt@goodmis.org, mhiramat@kernel.org, mark.rutland@arm.com,
	peterz@infradead.org, tglx@kernel.org, frederic@kernel.org,
	catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
	mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org,
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu,
	alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
	andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 11/22] rcu: Mark the Tiny RCU rcu_is_watching() notrace
Message-ID: <8ac715bd-da0d-40f6-9bd0-64ab9e35af1f@paulmck-laptop>
Reply-To: paulmck@kernel.org
References: <20261201042201.3199928-1-song@kernel.org>
 <20261201042201.3199928-12-song@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261201042201.3199928-12-song@kernel.org>

On Mon, Nov 30, 2026 at 08:21:50PM -0800, Song Liu wrote:
> ftrace_test_recursion_trylock() calls rcu_is_watching() before it has
> taken the recursion lock. The Tree RCU version is a notrace function,
> but the Tiny RCU version is a plain inline function. An out-of-line copy
> of it is untraced only because inline implies notrace.
> 
> Mark it notrace explicitly. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Paul E. McKenney <paulmck@kernel.org>

> ---
>  include/linux/rcutiny.h | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/include/linux/rcutiny.h b/include/linux/rcutiny.h
> index e56ded733b1b..38a3427de0c7 100644
> --- a/include/linux/rcutiny.h
> +++ b/include/linux/rcutiny.h
> @@ -123,7 +123,7 @@ static inline void rcu_preempt_deferred_qs(struct task_struct *t) { }
>  void rcu_scheduler_starting(void);
>  static inline void rcu_end_inkernel_boot(void) { }
>  static inline bool rcu_inkernel_boot_has_ended(void) { return true; }
> -static inline bool rcu_is_watching(void) { return true; }
> +static inline bool notrace rcu_is_watching(void) { return true; }
>  static inline void rcu_momentary_eqs(void) { }
>  
>  /* Avoid RCU read-side critical sections leaking across. */
> -- 
> 2.53.1-Meta
> 
