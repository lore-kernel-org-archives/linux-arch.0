Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796916925;
	b=2It8RQsiTQdFmIrDD/gAdbksIIfqY6Y/XTNFhIxjlEiFvVvLb//BqaKoFNDMmXaoDc4I
	 YagMoIwdO7AUSZgjEjg2EzekmJ4b6WZYb5dtxM+9OI7+ww6yu1u1Y6HN0ChUEdYOEi2Rr
	 5dsuRXTmKadvVYxCMkt5nII0kGzMzPWQ+63iOO2lUv7rYriWtyQTEMF3L+0vDT4LH7T6E
	 tm43CXRm0jf9AjnGPh9v4cXfCglGkaUGLZ8RPFVM3KFr9sK8fQVJSd41gnL+Z7Eltupae
	 PmqCaECsTvtT8+6daWOv1YpDOAHaO5SnKMu0kDm8/DgjBwUeHxNvUvKoP6ZIpv91Ywg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796916925;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=cVRBRUesqW7ZiQrLhLTdV06qt2dQZ72ibCBflXfSiko=;
	b=ei6b70Q+21doCfkEpKcSyoH8lg6dDPRhhRVziWZeGtCyMg4CLqaIo0F3Hw2WRhJBPblK
	 UOmuW1KP5RvitZacurIjhnz/OHcqTgRUx3ozVHU27UXckWEkmMNQLFPvsusbEyQIjmqMJ
	 c32ucOB8tX0SxbGgUuc2Ow6Ot9ce5NGgOgLArrSNHhcK9+ncD7zcSWezFPrAf7ScJsnOg
	 2f/XWM9TjFMnTzshUDT1NQvb5PULTnyWflcEl9pBANfT0BiQ+87k8rblkrarIETQOnWcZ
	 b1ca4Yl8YZgJnLJthIGR95m8Rl5si3cWZ37p+c8UZazRaHwbl3aXu7wr11dXwG5Plbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="nVnMry//";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A178606A680;
	Thu, 10 Dec 2026 15:35:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nVnMry//
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 42A181F00A13;
	Thu, 10 Dec 2026 15:35:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796916925;
	bh=cVRBRUesqW7ZiQrLhLTdV06qt2dQZ72ibCBflXfSiko=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=nVnMry//36MVBVuhmCMmOJYHghr5qwILPhQKd3stTzOZAibms9d7JOMwmtvgUicWU
	 48yISAhAdkH9I6Hm5dZ0LqYk7iw6eYpeUdLD0nGYm2cWPFHfHqn6L7GARnN6NLEELW
	 UHpDXS/FkctbKL9bLFhAccBVjVd5izZQbpFUlHIpyPCYCNjnzEH7hW1/4BvTMfJO6c
	 QqzjnzVjSsNk9ijbhWV8LNWu+HQyCkpdLLHxn/E2RIilc9LXm6HXikhmmZRR3C+6CZ
	 XnjYDHf9KRTG54z4P3+VKjcODD2IYFp+LFYfj2xYooWQyb4Ub7gUo/kvyDyoH9H8j0
	 +1T+0f2OSltIg==
Date: Thu, 10 Dec 2026 17:35:16 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>,
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>,
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org,
	Andrew Morton <akpm@linux-foundation.org>,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <axrGtLBTEE21NrEP@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axmD238pr7JcIMb9@kernel.org>
 <20261210211534.Gef6a@cchengyang.duckdns.org>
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
In-Reply-To: <20261210211534.Gef6a@cchengyang.duckdns.org>

Hi Cheng-Yang,

On Thu, Dec 10, 2026 at 09:22:22PM +0800, Cheng-Yang Chou wrote:
> Hi Mike,
> 
> On Wed, Dec 09, 2026 at 06:37:47PM +0200, Mike Rapoport wrote:
> [...]
> > > > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > > > memory over all eight nodes.
> > > > > > 
> > > > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > > > 
> > > > > Hi Andrea and Mike, any thoughs on this patch?
> > > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > > 
> > > > fake-numa is a debug feature. Could be that the real problem is actually
> > > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > > >
> > > 
> > > I found this patch [0], which explains it right at the beginning:
> > > 
> > >   "Obvious question is why? Short answer - it can bring a significant
> > >   performance uplift on Raspberry Pi 5."
> > > 
> > > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > > which the firmware passes as well.
> > > 
> > > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> > 
> > Greg's question for that remained unanswered:
> > 
> >   Why not just properly describe the numa topology in your bootloader or
> >   device tree and not need any such "fake" stuff at all?
> > 
> > [1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
> >  
> 
> Well, idk either :(. From that thread, it looks like Tvrtko's series [0]
> was replaced by your numa_memblks series, which added fake NUMA to arm64,
> and nobody really answered Greg's question. Is that right?

I never seen an answer to Greg's question.

My series superseded Tvrtko patches indeed, but the intention was to make
NUMA initialization to look alike on more architectures. And fake numa on
arm64 and riscv was a side effect :)
 
-- 
Sincerely yours,
Mike.
