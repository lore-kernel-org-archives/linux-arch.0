Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.140.110.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797251799;
	b=z3UFAq7BeHeIdVlV9K9BgsZeYFyDKaeDUVYf77WdIKdjyYVWNIbKeVFpXr3aJwpHxmLk
	 X/XctbYIQYHxu6GDT5Vpp+QIUnPpQan6CenmzFEufwr7uSK2WXJuSMiR65utFvlVvH64J
	 Ww3fbsyjHDMHjEjUUzP7IPxJUVC+KQ6eWKFA5zX9LVorNiGih0EUhy+1XDF86R+hjRAYB
	 fGw2KEEeOiDJod+lfDuraj9yZT+8wQEp3Q6kl7BMCACoAUlIaTaRp5CsArgbKcEyBp3/q
	 gg1piLJedb9bBwTycIzrlt+nMiDfk8ewpB4l4m39424KQK9IaZdimF4faxPb7+rfOnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797251799;
	h=DMARC-Filter:Received:Received:DKIM-Signature:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=h8O+GCUnkDwPumDTfJHM+H4qm2hoa/g4A78pQRr4gKc=;
	b=UyWSrVxIWxOju1SAevzkINTwumCtfFtiU47suUFLsGtA02nfRSJytugBAYT6v6VIFi8/
	 PZy4kfelJcQ+bUzbCSlDm2BDJ+kwLPXC3Df0GgreOWHBBgQjrZGNfFtKwrISIMCRic9Em
	 lbBk9RJMnnjRL+KbTEboQSOB8IU2GCo8nQ23WnBSnsAutLfcSDdy0BGbEAijbpUC2wRCl
	 ni1ypRgXFOfl7we7cmaaZjnqtMmkXbH8fB+qbBco6RLSVSGQB2QrlSwZTlbeE5kmdKiI2
	 iJYrwo5ooVn0+2HQcQOpXXDU+eASS9YrO3r+PirBKVEf/yMHcR66XYCRMCO+wQ9qgAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arm.com;
	spf=pass smtp.mailfrom=arm.com;
	dkim=pass header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YwSY5hh7;
	arc=none smtp.remote-ip=217.140.110.172
Received: from foss.arm.com (foss.arm.com [217.140.110.172])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 3D4AA606A31D;
	Mon, 14 Dec 2026 12:36:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D4AA606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=arm.com header.i=@arm.com header.a=rsa-sha256 header.s=foss header.b=YwSY5hh7
Received: from usa-sjc-imap-foss1.foss.arm.com (unknown [10.121.207.14])
	by usa-sjc-mx-foss1.foss.arm.com (Postfix) with ESMTP id 2FFEC143D;
	Mon, 14 Dec 2026 04:36:35 -0800 (PST)
Received: from arm.com (usa-sjc-mx-foss1.foss.arm.com [172.31.20.19])
	by usa-sjc-imap-foss1.foss.arm.com (Postfix) with ESMTPSA id 1089B3F628;
	Mon, 14 Dec 2026 04:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=simple/simple; d=arm.com; s=foss;
	t=1797251797; bh=z6xP+LFH6o3Tu+IQkRUUD5mx6BMK17wlooKFF1t+gUU=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To:From;
	b=YwSY5hh7HPvHdATAM2fgfTtS4UrqFtnCjwb7M4kGXEkAA2cxU3q1rKJAyBwtwkXCW
	 fG3CZBKoY/xX7cGLmFQv50TXSLDyra2cFuMbXy33mIRh4qWR2qBpZvcu5XStKUfIrI
	 n5d8QSgcDlaiU3iF8jfrztlLbVCudzCwCoX9Y1W8=
Date: Mon, 14 Dec 2026 12:36:31 +0000
From: Catalin Marinas <catalin.marinas@arm.com>
To: Ankur Arora <ankur.a.arora@oracle.com>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	bpf@vger.kernel.org, arnd@arndb.de, will@kernel.org,
	peterz@infradead.org, akpm@linux-foundation.org,
	mark.rutland@arm.com, harisokn@amazon.com,
	sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
	zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
	rdunlap@infradead.org, david.laight.linux@gmail.com,
	broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 10/16] bpf/rqspinlock: Use
 smp_cond_load_acquire_timeout()
Message-ID: <ax_iz8RG14Qmookt@arm.com>
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
 <20261116082437.66739-11-ankur.a.arora@oracle.com>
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
In-Reply-To: <20261116082437.66739-11-ankur.a.arora@oracle.com>

On Mon, Nov 16, 2026 at 02:24:31AM -0600, Ankur Arora wrote:
> diff --git a/kernel/bpf/rqspinlock.c b/kernel/bpf/rqspinlock.c
> index 1b249c6f0674..9e8f19afd7b0 100644
> --- a/kernel/bpf/rqspinlock.c
> +++ b/kernel/bpf/rqspinlock.c
[...]
> @@ -421,7 +425,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>  	 */
>  	if (val & _Q_LOCKED_MASK) {
>  		RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
> -		res_smp_cond_load_acquire(&lock->locked, !VAL || RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK) < 0);
> +		smp_cond_load_acquire_timeout(&lock->locked, !VAL,
> +					      RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
> +					      ts.duration);
>  	}
>  
>  	if (ret) {
> @@ -582,8 +588,9 @@ int __lockfunc resilient_queued_spin_lock_slowpath(rqspinlock_t *lock, u32 val)
>  	 * us.
>  	 */
>  	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT * 2);
> -	val = res_atomic_cond_read_acquire(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK) ||
> -					   RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK) < 0);
> +	val = atomic_cond_read_acquire_timeout(&lock->val, !(VAL & _Q_LOCKED_PENDING_MASK),
> +					       RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_PENDING_MASK),
> +					       ts.duration);

Looking at check_timeout(), it does a check_deadlock_ABBA() every 1ms.
With ts.duration a lot higher (0.25s), I think we miss this frequent
ABBA check if we ever disable the event stream on arm64. Shall we turn
the above into a fixed 1ms timeout, something like:

	RES_RESET_TIMEOUT(ts, RES_DEF_TIMEOUT);
	do {
		locked = smp_cond_load_acquire_timeout(&lock->locked, !VAL,
				RES_CHECK_TIMEOUT(ts, ret, _Q_LOCKED_MASK),
				NSEC_PER_MSEC);
	} while (!ret && locked);

(similarly for atomic_cond_*; completely untested)

-- 
Catalin
