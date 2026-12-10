Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796917399;
	b=D9Lkkxkkg98DcnzD0r/2z9o4qybSq29Bf6ziBK6gyoIQCO4cwFOj8ncnEj/WmYhYRsh8
	 n2mv2xqkRQSWgntlTuUZxPqYwlpMtMluYQqfKd4xW9mneTBPXcQd01Hoe4l0rDaA1uomE
	 YMkw6cJA2qbi5QGmEB5UXOhKlR/H2gzGDaQsC5l8inzBvMkPKUz9hU4pyzuBV7C2RIVFl
	 KO+kIMnAn1K7rkQ6DPIOqnLNvsH/A3qPHV/i4cRpUw5OLqEh5c3eMorlJa/ITD5CXevrB
	 AxUvailxvXqbDtVV/pR88GOhONpmuEZ7T5PI6a0C3nFyQzC6xr37CvTMFT031jEvRYg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796917399;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=A6+57wjjrsMnef7rAPJGarSSo+MQtOiv0o+LrSuNlXk=;
	b=YEnpLzpnUsLL24UqZTpu9xQybrDkOyntGZ7wiT4aCQ/+j68LguLNqBZN8qGLmXM7rWqf
	 oOCNTuTRSrCx1UQO3j9RRsm3Asq/BmG8yuHLmK0uQI+XSjfr30M6LRnr+xaZ5D2YnFMUO
	 XTotNdxvbFuI4WEwspZYcoKbVjIt3OPzwfvyp1n0/zmxCRuuaBqgfS7syGIf+vRW5LZZt
	 eoR1ZdX+vL4gkahiqxwGBhUwd7avwtmYOfcA0ehT37e1KCUFEASGwTLkm42nKcOA8roZv
	 /bk/q8IDVnFZQDt68XCd8sKni+N1A158v3ebOyWFtBF4trZi5IPdCkjj2qdyenoIFxg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACzqOB6b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CACC606A31A;
	Thu, 10 Dec 2026 15:43:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ACzqOB6b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D95841F00936;
	Thu, 10 Dec 2026 15:43:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796917399;
	bh=A6+57wjjrsMnef7rAPJGarSSo+MQtOiv0o+LrSuNlXk=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=ACzqOB6bGxGvlh+Mngcori4cNsCNS9M8vm3o0TMIyrIPMra45SZh2WZPqr6e8kbpb
	 N1DLG8T+5gJ/J6Nzmu8g8CwM+QXZa0Mg5SvcV6+eXbzjhZpCXauVXWBQ3BuY4MP62e
	 YFEgqo18zVEdg7Ts+um2fL9HphAvQwXbtLFOVJ51W6uE+mDeMKoA/jVDODS08wbvN+
	 QVe3HNqlLEnkWpjAyL1F6hJfmpz4nufGBwit4ssbeAhdDzNkRDLkpOaW7+tTaRONu5
	 YCIc0IA0pJMVbZvmOvjqwPPZCDmt0vYiZnOtsvlRE1aXmIusjwy22bxid3Kf/g54yQ
	 cL2d/ebttmwEA==
Date: Thu, 10 Dec 2026 17:43:10 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Andrea Righi <arighi@nvidia.com>, sched-ext@lists.linux.dev,
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>,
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
Message-ID: <axrIjrijO8GiamSI@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axl4ShrTL0u6GhJg@gpd4>
 <20261210212707.G974e@cchengyang.duckdns.org>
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
In-Reply-To: <20261210212707.G974e@cchengyang.duckdns.org>

Hi Cheng-Yang,

On Thu, Dec 10, 2026 at 09:42:12PM +0800, Cheng-Yang Chou wrote:
> Hi Andrea,
> 
> On Wed, Dec 09, 2026 at 04:48:26PM +0100, Andrea Righi wrote:
> [...]
> > > > > Hi Andrea and Mike, any thoughs on this patch?
> 
> Oops, I meant "Andrew" here. Sorry for the confusion, and thanks for
> the review!
> 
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
> > Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
> > local to each node's backing memory. With 1/2, node 1's CPU mask would
> > be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.
> > 
> 
> Yes, I also noted this in the v3 changelog [1]: binding tasks with
> "numactl --cpunodebind=N" no longer works.
> 
> I see your point, but I still don't understand why the emulated nodes
> should list those CPUs at all. For example, on the RPi 5 all eight
> nodes list CPUs 0-3, but cpu_to_node() returns 0 for every CPU. Doesn't
> that look strange?
> 
> This was added on purpose in commit c1c3443c9c5e ("x86, numa: Fake
> node-to-cpumask for NUMA emulation"), but the changelog only says it
> is necessary, not why.

We could ask David but I really doubt he remembers :)
 
> Or, Peter suggested removing fake NUMA on x86 [2], since QEMU can fake
> NUMA topologies in a more consistent way. Could we do the same on other
> architectures too? 

Yes, qemu supports NUMA on many architectures and it's emulation is more
accurate than fake-numa.

> The RPi 5 does seem to need it, though. I'm fine with dropping this
> patch, I'm just confused.

RPi 5 isn't really a NUMA machine and fake-numa is there as a workaround
for missing proper support for the memory controller capabilities.

I'm not familiar with RPi hardware and firmware, but probably you can
achieve what fake-numa does by defining NUMA nodes in DT, like Greg
suggested.

> [1] https://lore.kernel.org/all/20261209153749.15475-1-yphbchou0911@gmail.com/
> [2] https://lore.kernel.org/all/20261209154039.GV2883950@noisy.programming.kicks-ass.net/

-- 
Sincerely yours,
Mike.
