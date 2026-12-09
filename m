Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796828290;
	b=z+Rt/9q6UhYJIqwoB2iuOj/RXtq6bOo5Ta/lytNdT4WrrDcwlKR0q0WMANcSy9UeXCo+
	 SEanRYOW3UfowMyWkn3oPFZLMyAeNzTdPFR/jVKPCreLRtlfUa8DLA3fIXcXlqAgvICcr
	 LSiwDgaXFBZ+kD4vWSVw56c/G9iUOdFY+S0JfFASW4SNWoIfXORj32bneg/AG7e2Wd8uZ
	 Rt4ynoyF6BrzUtrVytn78ailagr/856FVYONbT7K31fAgcCjFkW2bLImg08Q7WRYkQvHU
	 LV9nmLBTSfQX0Ng6aWzINUMVMTBJq+XDq7UwOWDCPV0+R/xtBaGxbS9BmaTP0iVuX0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796828290;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
	b=S5yn5zpxeurZHtnbmJFngC1QIHmWOg1yF0UUtymkmILrO236jGXc0FHkDECFcbXSog5D
	 hYXHTloDq/h064sjw0nod8wThh3PtFG9aLoczSCUctTJMQjECoMW0QpLQg2iKa2o41mR5
	 01e69LfOtB22W3ioTQQE/nbuI2JEcGS5anwOaM8K+l3wU0qbOEohmJ2rk4MLfKaO8v9Sx
	 eX8I6LGFLcTu1HBVZdpEX1lVFOqQGDdYbQERcfF+g4J2U4oWlUbqHGV7iKKm+gxpX+sEI
	 PUS30FKdhwdaShv4c0wegIJjgr6GA1/KjUCC6jgGXSsOvM5q/1qj/Rhie8nZYrl83sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C39qQDch;
	arc=none smtp.remote-ip=209.85.214.176
Received: from mail-pl1-f176.google.com (mail-pl1-f176.google.com [209.85.214.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CD82606A32F
	for <linux-arch@vger.kernel.org>; Wed,  9 Dec 2026 14:58:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CD82606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=C39qQDch
Received: by mail-pl1-f176.google.com with SMTP id d9443c01a7336-2f1d18fbb98so7204635ad.3
        for <linux-arch@vger.kernel.org>; Wed, 09 Dec 2026 06:58:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796828290; x=1797433090; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=C39qQDchAIyfwL6fkhJXRw5cBrHsA7470hVf8BMPNBw2ZiUvQ30if99lrXV6VTq8/L
         PztOGdTtB0wM6KMW5gnhqdkhwWj8MBG02GKYh/D55UQcAPrNRtrbDZ2JKlYyRKx6rzmm
         jO8a5rEF1dDx10AW8rnsAZPyci5iQfYjLvnoNfNokZpgE228ICrKIUAgSt8UXi8V0lqx
         bhLOxUGSM8MeJcRg4B8SeO3ePLoY7H8V4nLbwPlVfD6KY3bswMPHU1RK2oU1WNc9ehBp
         sNP+ye7i8jiyFP6F/3bWFyQDgj5SqnXmrlZL247Z3IVq4u5/n1s98xWGBhBR1QT6zJZi
         VUWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796828290; x=1797433090;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Wyvvla6HVVi9jfhe7cqOQYqZgjt2Tz3SpM2FWSdJ17A=;
        b=bpOt+o6xRVv6ZIo5OPQWpbMG0Gq20A4WqsiJ1m2G6lGchI9rGSQmgaz9vP4G3PmHIG
         DUAoY9Jx0nTfT9eXKNScPZltDa88Be2BkHZ06QHtH5LeKDJmD19L1RI9n3AbyHnLP2Ik
         M5by4RSKs9SJ5SZSiNcDidOViIquktvkwo49+MTkFFHhaCgRf5MsbhL5YN/8phOW1PHL
         tZbsFmQJB4nwUlNPMN1o+Ihz3Xm1WiqSJEPYufN16UqI5vEI2VUfAVuRvhSzeNQ5pCq5
         RB2bAvJD6ufMXmn84zTT5waqbhaqlAk6B4NJ/ZGg4ibtEUC9Aaw0RMLGymq9v2Cd0phm
         LxjQ==
X-Forwarded-Encrypted: i=1; AL+hErFTqw8hniEW5C5fP8SdvsGM1NnRU56T3j+O8ZtfNKoP9V+zk92HkayHk8H9klIJncskss2kYxeJPEwV@vger.kernel.org
X-Gm-Message-State: AB4q+uH5vm+95Mt11JLmgD7VHhA8GOVGbPA9jGeP5X/75dhWm2TOoWaI
	DbQ+iFgk+k8PT+b/e4GaPxIxuDmYppFKJp4wC5gxR0Nit7WI9hGegd+d
X-Gm-Gg: AZFdTZcYLB4mIdJBqx0LAvL1X1PVEk8dVtgfrtWDJm7bSZXaUCZz0QHT9iAr5ZrOcsB
	0g7dMez6ExlOi2Tq4vX4iGYLCj/g2cYI+zqRKy32vUgvXsm1m0m1IEeTbngVzv2ZB4NyvrE1WOe
	doDMt1j7iOCSdsfmWq8gu+WW276YXfFJT7tLWrn5KEBzRGFXPsaDuPbeNUP4T3WTaL250B1+bje
	IYdG1yCEIgIgWsk4wgVwHr8YUMrcyeDqW7og5mYwxIfFsnQjitOz76a/g6X+Zv5VOjje/TqAvpm
	kYMHzelhNbTJyFtCPn6Q5ShGeB1uWG2K33FzC0ih+c/xWxFkG27Gpr69R8Clu1Tz2VKoTfNupZV
	TUNC7ea8H0Po8wp0wlCshNpG1IVvd5AemFwlkgNrYR+QaE3ovYfAuh60ZXpgdz0GD6T5YdDi7VI
	5cdsUjV7T4PvAlaxHKjIIbJl567pL7Nt2uXkH3rPCM0r1ewsvRBVmLGIl2r3Bt3rIe7w3uA9TTj
	i+WeCKifrOvS0bION2Jzx4wonMykMg04eHDRV7reO75CvuOXc5zU9sSIrYs4E7J2R/FenHc9BfX
	4c6TSl/yie3BeNYYhbm2pGkOor57+L0QDtIecRId5///MgGmI83avAWIXvucjA3tZ9xwOPx8Z3C
	7JWPTPaYemjNj0n5myYhT2FI1KY9OLvsfOTE=
X-Received: by 2002:a17:902:d54a:b0:2ed:352d:c619 with SMTP id d9443c01a7336-2f42c42cb8fmr27715775ad.46.1796828289514;
        Wed, 09 Dec 2026 06:58:09 -0800 (PST)
Received: from cchengyang.duckdns.org (1-164-85-162.dynamic-ip.hinet.net. [1.164.85.162])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3de304sm18167455ad.49.2026.12.09.06.58.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 06:58:08 -0800 (PST)
Date: Wed, 9 Dec 2026 22:58:02 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: sched-ext@lists.linux.dev, Tejun Heo <tj@kernel.org>, 
	David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261209223202.G67ae@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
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
In-Reply-To: <axkk5aaTW5ciFR15@kernel.org>

Hi Mike,

On Wed, Dec 09, 2026 at 11:52:37AM +0200, Mike Rapoport wrote:
> Hi Cheng-Yang,
> 
> On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> > On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > > emulated node on its physical node, while cpu_to_node() returns only
> > > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > > for every CPU.
> > > 
> > > No real topology puts a CPU in more than one node, and code that walks
> > > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > > other nodes can never have an idle CPU even though N_CPU says they
> > > have CPUs.
> > > 
> > > Set a CPU only in the cpumask of its own node, the same as without
> > > emulation. The other emulated nodes on the same physical node become
> > > memory-only nodes. Also drop the code this leaves unused.
> 
> This is a significant change to the behaviour of numa emulation.
> I don't see an actual problem with it and I like the diffstat, but it
> should be called out more explicitly in the changelog.

Will do in v3.

>  
> > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > memory over all eight nodes.
> > > 
> > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > 
> > Hi Andrea and Mike, any thoughs on this patch?
> > I do think it's a real problem and can easily reproduce it on an RPi 5.
> 
> fake-numa is a debug feature. Could be that the real problem is actually
> Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
>

I found this patch [0], which explains it right at the beginning:

  "Obvious question is why? Short answer - it can bring a significant
  performance uplift on Raspberry Pi 5."

So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
which the firmware passes as well.

[0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/

> > > ---
> > >  arch/x86/mm/numa.c         |  4 ---
> > >  include/asm-generic/numa.h |  4 ---
> > >  mm/arch_numa.c             | 26 ---------------
> > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > 
> > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > --- a/arch/x86/mm/numa.c
> > > +++ b/arch/x86/mm/numa.c
> > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > >  
> > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  void numa_add_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > >  
> > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > >  	return;
> > >  }
> > >  
> > > -# ifndef CONFIG_NUMA_EMU
> > >  static void numa_set_cpumask(int cpu, bool enable)
> > >  {
> > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_set_cpumask(cpu, false);
> > >  }
> > > -# endif	/* !CONFIG_NUMA_EMU */
> > >  
> > >  /*
> > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > index e063d6487f66..f7397c158860 100644
> > > --- a/include/asm-generic/numa.h
> > > +++ b/include/asm-generic/numa.h
> > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > >  
> > >  #endif	/* CONFIG_NUMA */
> > >  
> > > -#ifdef CONFIG_NUMA_EMU
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > -#endif
> > > -
> > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > index a4b1732274fa..c69d301129d7 100644
> > > --- a/mm/arch_numa.c
> > > +++ b/mm/arch_numa.c
> > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > >  
> > >  #endif
> > >  
> > > -#ifndef CONFIG_NUMA_EMU
> > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > >  {
> > >  	int nid = cpu_to_node(cpu);
> > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > >  {
> > >  	numa_update_cpu(cpu, true);
> > >  }
> > > -#endif
> > >  
> > >  void numa_clear_node(unsigned int cpu)
> > >  {
> > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > >  {
> > >  	return memblock_start_of_DRAM() + SZ_4G;
> > >  }
> > > -
> > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > -{
> > > -	struct cpumask *mask;
> > > -
> > > -	if (node == NUMA_NO_NODE)
> > > -		return;
> > > -
> > > -	mask = node_to_cpumask_map[node];
> > > -	if (!cpumask_available(mask)) {
> > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > -		dump_stack();
> > > -		return;
> > > -	}
> > > -
> > > -	if (enable)
> > > -		cpumask_set_cpu(cpu, mask);
> > > -	else
> > > -		cpumask_clear_cpu(cpu, mask);
> > > -
> > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > -		 cpu, node, cpumask_pr_args(mask));
> > > -}
> > >  #endif /* CONFIG_NUMA_EMU */
> > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > --- a/mm/numa_emulation.c
> > > +++ b/mm/numa_emulation.c
> > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > >   *   are mapped to physical nodes and match the actual distances.
> > >   *
> > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > + *   nodes.
> > >   *
> > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > - * identity mapping and no other modification is made.
> > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > + * unchanged.
> > >   */
> > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  {
> > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > >  
> > >  no_emu:
> > >  	numa_nodes_parsed = physnode_mask;
> > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > -		emu_nid_to_phys[i] = i;
> > >  }
> > > -
> > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	int physnid, nid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	/*
> > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > -	 * node of the cpu's apic id.
> > > -	 */
> > > -	for_each_online_node(nid)
> > > -		if (emu_nid_to_phys[nid] == physnid)
> > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	int i;
> > > -
> > > -	for_each_online_node(i)
> > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > -}
> > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > -{
> > > -	int nid, physnid;
> > > -
> > > -	nid = early_cpu_to_node(cpu);
> > > -	if (nid == NUMA_NO_NODE) {
> > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > -		return;
> > > -	}
> > > -
> > > -	physnid = emu_nid_to_phys[nid];
> > > -
> > > -	for_each_online_node(nid) {
> > > -		if (emu_nid_to_phys[nid] != physnid)
> > > -			continue;
> > > -
> > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > -	}
> > > -}
> > > -
> > > -void numa_add_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, true);
> > > -}
> > > -
> > > -void numa_remove_cpu(unsigned int cpu)
> > > -{
> > > -	numa_set_cpumask(cpu, false);
> > > -}
> > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > 
> > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > -- 
> > > 2.56.0
> > > 
> > 
> > -- 
> > Thanks,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang
