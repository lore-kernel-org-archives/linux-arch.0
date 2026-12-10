Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796906192;
	b=Op59vLXWf2k0NYhElddXknwq7b6lcw+ixPXcKIwrcogbVeGaD8i6D+x6D0LH/OzjBTqr
	 TSGvvod91EJydj9bcdUs2zOvo2ER9+sz85278tHkG3Nbj6dLJuw0hgpCm5x9k+1dH0UCW
	 k+pq2s0uU6aQVuia72Fu3h4u51OGwuyxc1ocnTmHeX+oiPEvw5FjYzhyVo6pZJnCzLrod
	 CLLY5+2UhVex12co5dto9GWxL5/Mpb6HCPk0EO5THoQlYMCd4A/QD1HgHYS6gCMflNEXi
	 68VG8N/O3MJOBLnK+GBtp6lMJQU95FeaOJMA0IOU2dAn3iNyVbPEO/XIILYUVmBXulA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796906192;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=8ZLLa5ljtKZvrrBmwsrpJxn/BV9mkPRQCqTHyXs+q7k=;
	b=13jQ6KVvHgEaPq6AnVTuoULODF7/swhUyGH9U1ZLDRhsx2eomRwc6x1SvvoaC0GhHBn4
	 nu/noEdIIbNewKiRLi2zz/CE+baYUkSPVYhM8lyekWdMuj5QUaOV+0R/TjCMdBrYUDMJ8
	 SPel/6HPrh5+baTZQhB/dAbUmdlTJ3YijQSWPMYsnixmeqMLY7YD5SZqOxW8Kzn1EQ+bu
	 u97QcQoBEK4K4Tvv2TNEGoSazr6H+6eTjt+uKvBafLylCnUs5uY6xYgdOhwbqlKQOmJS0
	 XWnODl2+qiH5zSmTuaPE9hjjRJ8ovYvtVM9kVL9TLiuJrJfRCfqgd49ybCdGRvXQJGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guktm39g;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92569606A31D;
	Thu, 10 Dec 2026 12:36:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=guktm39g
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 119CE1F00A1B;
	Thu, 10 Dec 2026 12:36:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796906192;
	bh=8ZLLa5ljtKZvrrBmwsrpJxn/BV9mkPRQCqTHyXs+q7k=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=guktm39gNiF5m5f8QW4xVxS7f/7QNTtaU7QAjt9INdURB/9tI3etJNOoX14eWQ3iV
	 e2HtH9LMb2c4uv9wYzOECZsNQcfOLNWZwVTZa6pi9OfC/I++oXfTCbBm2YvsxTmJao
	 Lrt5Ed58HRY+kh7YtDgqFmuivKOZ6w5+jXSUPlLsmgFoGH5M2AsB9AiMOxuVN0/Tkf
	 +qsTwygFzKIBdMnPpXZ5Mvpwm6X56qK6jccZhdE44CvFGgf85tL+ZbJBSpt0ewals8
	 2phN6Au8lVpW8c+IuB6nEuBPKkwtCkuHqFoguUz8YeTa7aWP7iJr+ZvNjhDrg1KA5V
	 NYAgd9YjIx8Tg==
Date: Thu, 10 Dec 2026 14:36:23 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com,
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <axqcx1HFyYDxhN_R@kernel.org>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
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
In-Reply-To: <20261209153749.15475-1-yphbchou0911@gmail.com>

Hi,

Andrea replied to a previous version of this patch:

https://lore.kernel.org/all/axl4ShrTL0u6GhJg@gpd4

Let's continue the discussion there.

On Wed, Dec 09, 2026 at 11:37:22PM +0800, Cheng-Yang Chou wrote:
> With numa=fake, numa_add_cpu() sets a CPU in cpumask_of_node() of every
> emulated node on its physical node, while cpu_to_node() returns only
> one of them. On a Raspberry Pi 5, whose firmware adds numa=fake=8 so
> that memory can be interleaved across the emulated nodes, all eight
> nodes list CPUs 0-3 and have N_CPU set, but cpu_to_node() is 0 for
> every CPU.
> 
> No real topology puts a CPU in more than one node, and code that walks
> N_CPU or cpumask_of_node() expects them to agree with cpu_to_node().
> For example, sched_ext tracks idle CPUs by cpu_to_node(), so the seven
> other nodes can never have an idle CPU even though N_CPU says they
> have CPUs.
> 
> Set a CPU only in the cpumask of its own node, the same as without
> emulation, and drop the code this leaves unused.
> 
> On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> is 0, while the interleave policy the rpi5 kernel sets still spreads
> memory over all eight nodes.
> 
> This changes what numa=fake looks like. Each CPU is only listed in the
> node cpu_to_node() returns, and the other emulated nodes become
> memory-only nodes. Their cpulist in sysfs is empty, they are no longer
> in N_CPU or /sys/devices/system/node/has_cpu, and binding tasks to them
> by CPU, with "numactl --cpunodebind=N", no longer works.
> 
> Suggested-by: Tejun Heo <tj@kernel.org>
> Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> ---
> Changes in v3:
> - Spell out what changes for numa=fake users. (Mike)
> - Rebase on memblock/for-next. Drop Patch 2 of v2, which is merged.
> - Link to v2:
>   https://lore.kernel.org/all/20261201091829.16311-1-yphbchou0911@gmail.com/
> 
>  arch/x86/mm/numa.c         |  4 ---
>  include/asm-generic/numa.h |  4 ---
>  mm/arch_numa.c             | 26 ---------------
>  mm/numa_emulation.c        | 67 ++------------------------------------
>  4 files changed, 3 insertions(+), 98 deletions(-)
> 
> diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> index ced66e68a68e..55d0fe9cd0b2 100644
> --- a/arch/x86/mm/numa.c
> +++ b/arch/x86/mm/numa.c
> @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
>  
>  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
>  
> -# ifndef CONFIG_NUMA_EMU
>  void numa_add_cpu(unsigned int cpu)
>  {
>  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
>  
> @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
>  	return;
>  }
>  
> -# ifndef CONFIG_NUMA_EMU
>  static void numa_set_cpumask(int cpu, bool enable)
>  {
>  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_set_cpumask(cpu, false);
>  }
> -# endif	/* !CONFIG_NUMA_EMU */
>  
>  /*
>   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> index e063d6487f66..f7397c158860 100644
> --- a/include/asm-generic/numa.h
> +++ b/include/asm-generic/numa.h
> @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
>  
>  #endif	/* CONFIG_NUMA */
>  
> -#ifdef CONFIG_NUMA_EMU
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> -#endif
> -
>  #endif	/* __ASM_GENERIC_NUMA_H */
> diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> index 940e6d5f0023..0388b50bad63 100644
> --- a/mm/arch_numa.c
> +++ b/mm/arch_numa.c
> @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
>  
>  #endif
>  
> -#ifndef CONFIG_NUMA_EMU
>  static void numa_update_cpu(unsigned int cpu, bool remove)
>  {
>  	int nid = cpu_to_node(cpu);
> @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
>  {
>  	numa_update_cpu(cpu, true);
>  }
> -#endif
>  
>  void numa_clear_node(unsigned int cpu)
>  {
> @@ -332,28 +330,4 @@ u64 __init numa_emu_dma_end(void)
>  {
>  	return memblock_start_of_DRAM() + SZ_4G;
>  }
> -
> -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> -{
> -	struct cpumask *mask;
> -
> -	if (node == NUMA_NO_NODE)
> -		return;
> -
> -	mask = node_to_cpumask_map[node];
> -	if (!cpumask_available(mask)) {
> -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> -		dump_stack();
> -		return;
> -	}
> -
> -	if (enable)
> -		cpumask_set_cpu(cpu, mask);
> -	else
> -		cpumask_clear_cpu(cpu, mask);
> -
> -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> -		 cpu, node, cpumask_pr_args(mask));
> -}
>  #endif /* CONFIG_NUMA_EMU */
> diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> index d79b5e42b541..c0094808285f 100644
> --- a/mm/numa_emulation.c
> +++ b/mm/numa_emulation.c
> @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
>   *   are mapped to physical nodes and match the actual distances.
>   *
>   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> + *   nodes.
>   *
> - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> - * identity mapping and no other modification is made.
> + * If emulation is not enabled or fails, the NUMA configuration is left
> + * unchanged.
>   */
>  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  {
> @@ -548,65 +548,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
>  no_emu:
>  	memblock_free(phys_dist, phys_size);
>  	numa_nodes_parsed = physnode_mask;
> -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> -		emu_nid_to_phys[i] = i;
>  }
> -
> -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	int physnid, nid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	/*
> -	 * Map the cpu to each emulated node that is allocated on the physical
> -	 * node of the cpu's apic id.
> -	 */
> -	for_each_online_node(nid)
> -		if (emu_nid_to_phys[nid] == physnid)
> -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	int i;
> -
> -	for_each_online_node(i)
> -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> -}
> -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> -static void numa_set_cpumask(unsigned int cpu, bool enable)
> -{
> -	int nid, physnid;
> -
> -	nid = early_cpu_to_node(cpu);
> -	if (nid == NUMA_NO_NODE) {
> -		/* early_cpu_to_node() already emits a warning and trace */
> -		return;
> -	}
> -
> -	physnid = emu_nid_to_phys[nid];
> -
> -	for_each_online_node(nid) {
> -		if (emu_nid_to_phys[nid] != physnid)
> -			continue;
> -
> -		debug_cpumask_set_cpu(cpu, nid, enable);
> -	}
> -}
> -
> -void numa_add_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, true);
> -}
> -
> -void numa_remove_cpu(unsigned int cpu)
> -{
> -	numa_set_cpumask(cpu, false);
> -}
> -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> 
> base-commit: ac7c811188aff9c65e9ae64d876a5a7146e26fa2
> -- 
> 2.56.0
> 

-- 
Sincerely yours,
Mike.
