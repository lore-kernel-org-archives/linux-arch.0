Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809966;
	b=n5peEj5fR2V0lJaoVNyMPsg/p9dp0dUY/Tp28aIzjtmBrmJ9b8dGrwMhjufCmrh46Oc8
	 65yPxHRwXX0gUBUKUSJ0dlXRGThklnHbu42E8H/r+tJ08PhA3Mn6rFys8kYqnxfGf7ZJt
	 2nbiuA/JUMbCcMX9w+QVAIQUt4brC16KvChv7BTzOly1ZEw4N4O2nPIuZFugj+F2WPh3t
	 N3FX2D8SmevaQGd088IcDacltOQsRWIQVlP9JJBj2ysCqoLxA14UEINtJd/lm5lrS4bUZ
	 3p9OuJlIp7z5KrZdvpKF7N8/rbq85atsz/GPyhqL3yEo+hPmogy6ZyGfpe2e3KaHYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809966;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hrJmSawY0Q6OYy7e1QpV064FWxzzHgoYkKv/eqPV/tw=;
	b=v4LJzTzASFC4OcLJ+6YOWRGZGS+/rM0ENaL8EqdFTYq45KvQcKbIO/W9aLnd58CZuTDA
	 /DVMBOIMg5vwQ4s8DzziMDrG6Smd+Lfgyg7Hk0ETu6WcMgp9twSesZxEKrh8ua5yc29sv
	 m0z4azMYEePkP/GNo+DJawj6fZazhSKFbhs92JAtUALPt8rDRClcZyR7E074exuvbw4LK
	 iRwKaYOMJJ9HHJvmw+QLjg3qR7xstvnicd9x/uWfd24z+WiwTRRPlEBzQmJO39Gw5dpXy
	 Ju2bXV4+IYHHGlHI49ZkiktLSPPpI1z95rqHArnC+tD8YUyulvUoppP5i6doqLPEGzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csEjS28I;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C28BB606A330;
	Wed,  9 Dec 2026 09:52:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=csEjS28I
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CBE7A1F0092B;
	Wed,  9 Dec 2026 09:52:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809966;
	bh=hrJmSawY0Q6OYy7e1QpV064FWxzzHgoYkKv/eqPV/tw=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=csEjS28IKllwDbG+6hHC/rigIv+kq4E1moiTavgMm+s/aD1WUqPLYwI7sWtkduJKa
	 Li+0FAMRWr0Hf9Y19wtp4dv7QCSDHaoUrLEiDr4MvJkOa96meWfAXztqnXCp0YZR/C
	 sjEVf1Fe3tyjI3iCpDvW9RJKjSMMazY3TWIxRxYn1hpwY6fkjFcwZzR4/45MNJ+5k+
	 mPIZwDqBGgSPiRL4PdloUI5bPkwsqTZtX5oKeBfI0ozl3FlsO2vb2mmXj/OMb9EAE1
	 f9vFDIQ3oi6i3zgqU/cfosXXpGP5Vz+9a4+9kZL3YqPSuxMttN322OTmno3J+hNOWB
	 DLb5ZKTP2VH+Q==
Date: Wed, 9 Dec 2026 11:52:37 +0200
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
Message-ID: <axkk5aaTW5ciFR15@kernel.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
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
In-Reply-To: <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>

Hi Cheng-Yang,

On Sun, Dec 06, 2026 at 01:36:15PM +0800, Cheng-Yang Chou wrote:
> On Tue, Dec 01, 2026 at 05:18:02PM +0800, Cheng-Yang Chou wrote:
> > With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> > emulated node on its physical node, while cpu_to_node() returns only
> > one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8, all
> > eight nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0
> > for every CPU.
> > 
> > No real topology puts a CPU in more than one node, and code that walks
> > N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> > For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> > other nodes can never have an idle CPU even though N_CPU says they
> > have CPUs.
> > 
> > Set a CPU only in the cpumask of its own node, the same as without
> > emulation. The other emulated nodes on the same physical node become
> > memory-only nodes. Also drop the code this leaves unused.

This is a significant change to the behaviour of numa emulation.
I don't see an actual problem with it and I like the diffstat, but it
should be called out more explicitly in the changelog.
 
> > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > memory over all eight nodes.
> > 
> > Suggested-by: Tejun Heo <tj@kernel.org>
> > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> 
> Hi Andrea and Mike, any thoughs on this patch?
> I do think it's a real problem and can easily reproduce it on an RPi 5.

fake-numa is a debug feature. Could be that the real problem is actually
Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
 
> > ---
> >  arch/x86/mm/numa.c         |  4 ---
> >  include/asm-generic/numa.h |  4 ---
> >  mm/arch_numa.c             | 26 ---------------
> >  mm/numa_emulation.c        | 67 ++------------------------------------
> >  4 files changed, 3 insertions(+), 98 deletions(-)
> > 
> > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > index ced66e68a68e..55d0fe9cd0b2 100644
> > --- a/arch/x86/mm/numa.c
> > +++ b/arch/x86/mm/numa.c
> > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> >  
> >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> >  
> > -# ifndef CONFIG_NUMA_EMU
> >  void numa_add_cpu(unsigned int cpu)
> >  {
> >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> >  {
> >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> >  }
> > -# endif	/* !CONFIG_NUMA_EMU */
> >  
> >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> >  
> > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> >  	return;
> >  }
> >  
> > -# ifndef CONFIG_NUMA_EMU
> >  static void numa_set_cpumask(int cpu, bool enable)
> >  {
> >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> >  {
> >  	numa_set_cpumask(cpu, false);
> >  }
> > -# endif	/* !CONFIG_NUMA_EMU */
> >  
> >  /*
> >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > index e063d6487f66..f7397c158860 100644
> > --- a/include/asm-generic/numa.h
> > +++ b/include/asm-generic/numa.h
> > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> >  
> >  #endif	/* CONFIG_NUMA */
> >  
> > -#ifdef CONFIG_NUMA_EMU
> > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > -#endif
> > -
> >  #endif	/* __ASM_GENERIC_NUMA_H */
> > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > index a4b1732274fa..c69d301129d7 100644
> > --- a/mm/arch_numa.c
> > +++ b/mm/arch_numa.c
> > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> >  
> >  #endif
> >  
> > -#ifndef CONFIG_NUMA_EMU
> >  static void numa_update_cpu(unsigned int cpu, bool remove)
> >  {
> >  	int nid = cpu_to_node(cpu);
> > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> >  {
> >  	numa_update_cpu(cpu, true);
> >  }
> > -#endif
> >  
> >  void numa_clear_node(unsigned int cpu)
> >  {
> > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> >  {
> >  	return memblock_start_of_DRAM() + SZ_4G;
> >  }
> > -
> > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > -{
> > -	struct cpumask *mask;
> > -
> > -	if (node == NUMA_NO_NODE)
> > -		return;
> > -
> > -	mask = node_to_cpumask_map[node];
> > -	if (!cpumask_available(mask)) {
> > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > -		dump_stack();
> > -		return;
> > -	}
> > -
> > -	if (enable)
> > -		cpumask_set_cpu(cpu, mask);
> > -	else
> > -		cpumask_clear_cpu(cpu, mask);
> > -
> > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > -		 cpu, node, cpumask_pr_args(mask));
> > -}
> >  #endif /* CONFIG_NUMA_EMU */
> > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > index 55f26b22bb0b..63f3ce5ef839 100644
> > --- a/mm/numa_emulation.c
> > +++ b/mm/numa_emulation.c
> > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> >   *   are mapped to physical nodes and match the actual distances.
> >   *
> >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > + *   nodes.
> >   *
> > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > - * identity mapping and no other modification is made.
> > + * If emulation is not enabled or fails, the NUMA configuration is left
> > + * unchanged.
> >   */
> >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> >  {
> > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> >  
> >  no_emu:
> >  	numa_nodes_parsed = physnode_mask;
> > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > -		emu_nid_to_phys[i] = i;
> >  }
> > -
> > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > -void numa_add_cpu(unsigned int cpu)
> > -{
> > -	int physnid, nid;
> > -
> > -	nid = early_cpu_to_node(cpu);
> > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > -
> > -	physnid = emu_nid_to_phys[nid];
> > -
> > -	/*
> > -	 * Map the cpu to each emulated node that is allocated on the physical
> > -	 * node of the cpu's apic id.
> > -	 */
> > -	for_each_online_node(nid)
> > -		if (emu_nid_to_phys[nid] == physnid)
> > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > -}
> > -
> > -void numa_remove_cpu(unsigned int cpu)
> > -{
> > -	int i;
> > -
> > -	for_each_online_node(i)
> > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > -}
> > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > -{
> > -	int nid, physnid;
> > -
> > -	nid = early_cpu_to_node(cpu);
> > -	if (nid == NUMA_NO_NODE) {
> > -		/* early_cpu_to_node() already emits a warning and trace */
> > -		return;
> > -	}
> > -
> > -	physnid = emu_nid_to_phys[nid];
> > -
> > -	for_each_online_node(nid) {
> > -		if (emu_nid_to_phys[nid] != physnid)
> > -			continue;
> > -
> > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > -	}
> > -}
> > -
> > -void numa_add_cpu(unsigned int cpu)
> > -{
> > -	numa_set_cpumask(cpu, true);
> > -}
> > -
> > -void numa_remove_cpu(unsigned int cpu)
> > -{
> > -	numa_set_cpumask(cpu, false);
> > -}
> > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > 
> > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > -- 
> > 2.56.0
> > 
> 
> -- 
> Thanks,
> Cheng-Yang

-- 
Sincerely yours,
Mike.
