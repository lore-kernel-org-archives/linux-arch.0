Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796908962;
	b=zJbo3bRE+TZJK1PnnXCKGnsHKIz3ZQfTtQiuvGOIpa4mSn/TlPz19BcmtUlxExTe6FZ3
	 AaRZQ0coDWF9+JqeO69iaBcj2rOLSdDNwMKl5DYCtKuCH9ci1QEzIXQLGMh/Hhmo2Gu2y
	 tmQMSKGyztOm/sQ/c3KKtzPC8bPkS0tt/rpJlkoeQT9DWoP8KhlwIjR5HDntqcvyp4abY
	 zwkGhSPxHriGiz4cfPFZflIEQ72O2wFIG47/Gjxvz4q1k8nxDxnpAaTuyH73+12B91xUM
	 NylZmT/C0Hdlgzu/DtHGGhGTTnIOtnkQ+VwiD6vmY1sR2OESNwBPJUBA9DRIDH9eNWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796908962;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
	b=FxvFjOlp0uUVswGvAlV3J7I0169RpMJNOjFbunGIYnvcTVeVFeMmrPF13ulNUj97dxuc
	 KFPOspeTdYhCYUnMAzEimkDeaKpm1/FK5vmhEOEwe/2DfrxgcE8ZzRZPicLuqeV2jnZB7
	 azs8+e2C+JHWBZaISX4zpm3lwGl34jaCxtycdwvwfKErLk5lYsi1dbcebU70YAV/QpmeG
	 YBVP2eRB+ZISp2L1XGL+4jpCLp6osFKR1j1tZxPBDYntvoulb5JgigCeGh/EWa8FQg3fJ
	 kc2ju2gmhaWsFW9eW8HSOZXUz2viLeNYfdvgwz9xVritlRrLqnvDdqm2C8nbf5oPwFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbmGL37p;
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44A62606A31A
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 13:22:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 44A62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sbmGL37p
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce146f2b8f9so315150a12.2
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 05:22:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796908962; x=1797513762; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=sbmGL37pn81Q5hhH2olkXNNPzUPr+9JKLEKBp/cg4FtbMgfs58S607tj1agVX1+59D
         nsBZ+wCTyhSvcKecpr8zf+ufPqNXT9oswS/nDVd3f/Ftzf65UiLK8VA1qEU3rmfPTnS2
         Jf7TAsqyvvZbiSap6GPU1AtaG7T9aW2bVKwUueZuTtSBd/oPUqReNq95IO1SXpY+xONX
         Q9th9nhiILYB20+F409V3np7q5Am3XrkWbmodGZeQUdAhj2SvE4hfkhz5hqcByVapHB0
         PHl5tdB2HGWTUYqLz5hrAjnqbAGFY7vS/iLmDsOUd93liRkmOAPtKAjXg3Dykj3d9RfG
         zriQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796908962; x=1797513762;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Mu2iotP5Y1IAVxz/IAMwiv5xOqAt/EuMbHpFUCiLoRE=;
        b=dv5+g1XxFfJAhPsCOp8slBFD3UpDEJQW1ywVtlaqDDUFKb53QFSDc0CoOTCQVMf/vF
         7tUY87/XFqWycmgCwNV81Td77+uJ620/sx/q/4MYZAQ+t/9iD1TXM4vSty9pcTVOxBMI
         oKpHT1IdRH9lBb5gW5VNmR6xFlFcLfPKkHUG2HV72OF5HSWNgcJ1H5B/4YJ/PxaH3+TX
         RPMdi0vSj6xmQmkAk71laaa47dm5hBuanGOEJFVy6vzpAuIJJy84IzXdTGvYxqr5tcb/
         ia0vNDZUDXbS3YFefWNrSQ4TYMkFkX1Zzejs0w4CUg6MMm7yN5Yw+AY+ijx/lSX30eVe
         lWaA==
X-Forwarded-Encrypted: i=1; AL+hErEfxkL0euI0BMGnn2B3fGN0uDsLam2XhY8/9cAz6rq8gyBJ5VYb7eHKpYROIK8O88+ryxmbb20jBV3e@vger.kernel.org
X-Gm-Message-State: APuU4Z/NPqOxXzyUH/LZpoJAcyyk1fFp78rR1klZlidswYsSeSK87kXf
	TliXiJ3DDxwOL8onbRbSxPgRsOV7tUguV0JVxhyUC1teQjNbt5HVOrYA
X-Gm-Gg: AZFdTZc+nKgPKXAVIVa6mAWkpEmk9TLooR1aPgwf9AVKVMRgn6wbSXsoienBaEsc1iU
	H2KTguJcW7ocwcBc+Zwd7uKvBCs98aPMDLhqqgETCMZCKyxbnm1y01cbEA4brpRFkwBW/gic9U6
	oPgX5NApbM/qiv2Fr3oSjAl+hwVRJ5k6lDRenNAoN0p1ShWGyXToojs67PTH68pMxA8ZLPJAy+Y
	hX+Vy3Z3pltMKD10KfpBR7dn6j1+FJ9sFEa1sf2EWdwZLSihdUz9InQTu2Wo+cWiVAt2bnJUyBY
	MBYm3xT3T4tca+tLlHEKy+qp2SljlhR7Z+60i3+5ChTcSO4SydvhJ4nJXM9gXFsfdRG7OlHjzuv
	cgGSTfmaOmeYyWVl/XeBjbEsCxLQ6LFU0PrmCxQtjsIrhQ2HYHyg/Fyz/8pppcI3Q4m4CVOtMAD
	UM9UrKNNna1HCxbmITATi1fF1wGPxFkUpbLvsPbEi3UCwhWkqw7KHRJYeBZ478ZSmyRhLlZ0CEA
	9y5mvYnaec/OBtDkPDWWBSlpzdxA2qIKUtqhP/WXdsuuOXUxAw4CU1pp7tJw3aOlV7eZG+exKIi
	meOeLrW3AWK9XlvuicLuTvrChcHUYyOjSH5cZu2j4BmKoApMG6Dl6uF5j5tnKBSNpA9LsKWCepe
	ZI0Bc1UxjR5NFbJMJxRbCr1SgkuINNRqWfWV9SFk0Hg==
X-Received: by 2002:a05:6a20:d705:b0:3fb:2d3e:e61a with SMTP id adf61e73a8af0-41c5b9d3e84mr6196506637.30.1796908961346;
        Thu, 10 Dec 2026 05:22:41 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1746e81c0sm3562609a12.6.2026.12.10.05.22.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:22:40 -0800 (PST)
Date: Thu, 10 Dec 2026 21:22:22 +0800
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
Message-ID: <20261210211534.Gef6a@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axmD238pr7JcIMb9@kernel.org>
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
In-Reply-To: <axmD238pr7JcIMb9@kernel.org>

Hi Mike,

On Wed, Dec 09, 2026 at 06:37:47PM +0200, Mike Rapoport wrote:
[...]
> > > > > On that rpi5, node 0 now lists CPUs 0-3, nodes 1-7 list none and has_cpu
> > > > > is 0, while the interleave policy the rpi5 kernel sets still spreads
> > > > > memory over all eight nodes.
> > > > > 
> > > > > Suggested-by: Tejun Heo <tj@kernel.org>
> > > > > Signed-off-by: Cheng-Yang Chou <yphbchou0911@gmail.com>
> > > > 
> > > > Hi Andrea and Mike, any thoughs on this patch?
> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Greg's question for that remained unanswered:
> 
>   Why not just properly describe the numa topology in your bootloader or
>   device tree and not need any such "fake" stuff at all?
> 
> [1] https://lore.kernel.org/all/2024062627-curler-unlucky-51e0@gregkh/
>  

Well, idk either :(. From that thread, it looks like Tvrtko's series [0]
was replaced by your numa_memblks series, which added fake NUMA to arm64,
and nobody really answered Greg's question. Is that right?

Thanks.

> > > > > ---
> > > > >  arch/x86/mm/numa.c         |  4 ---
> > > > >  include/asm-generic/numa.h |  4 ---
> > > > >  mm/arch_numa.c             | 26 ---------------
> > > > >  mm/numa_emulation.c        | 67 ++------------------------------------
> > > > >  4 files changed, 3 insertions(+), 98 deletions(-)
> > > > > 
> > > > > diff --git a/arch/x86/mm/numa.c b/arch/x86/mm/numa.c
> > > > > index ced66e68a68e..55d0fe9cd0b2 100644
> > > > > --- a/arch/x86/mm/numa.c
> > > > > +++ b/arch/x86/mm/numa.c
> > > > > @@ -323,7 +323,6 @@ void __init init_cpu_to_node(void)
> > > > >  
> > > > >  #ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  void numa_add_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_set_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > > @@ -333,7 +332,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	cpumask_clear_cpu(cpu, node_to_cpumask_map[early_cpu_to_node(cpu)]);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  #else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > >  
> > > > > @@ -393,7 +391,6 @@ void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > >  	return;
> > > > >  }
> > > > >  
> > > > > -# ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_set_cpumask(int cpu, bool enable)
> > > > >  {
> > > > >  	debug_cpumask_set_cpu(cpu, early_cpu_to_node(cpu), enable);
> > > > > @@ -408,7 +405,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_set_cpumask(cpu, false);
> > > > >  }
> > > > > -# endif	/* !CONFIG_NUMA_EMU */
> > > > >  
> > > > >  /*
> > > > >   * Returns a pointer to the bitmask of CPUs on Node 'node'.
> > > > > diff --git a/include/asm-generic/numa.h b/include/asm-generic/numa.h
> > > > > index e063d6487f66..f7397c158860 100644
> > > > > --- a/include/asm-generic/numa.h
> > > > > +++ b/include/asm-generic/numa.h
> > > > > @@ -49,8 +49,4 @@ static inline int early_cpu_to_node(int cpu) { return 0; }
> > > > >  
> > > > >  #endif	/* CONFIG_NUMA */
> > > > >  
> > > > > -#ifdef CONFIG_NUMA_EMU
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable);
> > > > > -#endif
> > > > > -
> > > > >  #endif	/* __ASM_GENERIC_NUMA_H */
> > > > > diff --git a/mm/arch_numa.c b/mm/arch_numa.c
> > > > > index a4b1732274fa..c69d301129d7 100644
> > > > > --- a/mm/arch_numa.c
> > > > > +++ b/mm/arch_numa.c
> > > > > @@ -59,7 +59,6 @@ EXPORT_SYMBOL(cpumask_of_node);
> > > > >  
> > > > >  #endif
> > > > >  
> > > > > -#ifndef CONFIG_NUMA_EMU
> > > > >  static void numa_update_cpu(unsigned int cpu, bool remove)
> > > > >  {
> > > > >  	int nid = cpu_to_node(cpu);
> > > > > @@ -82,7 +81,6 @@ void numa_remove_cpu(unsigned int cpu)
> > > > >  {
> > > > >  	numa_update_cpu(cpu, true);
> > > > >  }
> > > > > -#endif
> > > > >  
> > > > >  void numa_clear_node(unsigned int cpu)
> > > > >  {
> > > > > @@ -356,28 +354,4 @@ u64 __init numa_emu_dma_end(void)
> > > > >  {
> > > > >  	return memblock_start_of_DRAM() + SZ_4G;
> > > > >  }
> > > > > -
> > > > > -void debug_cpumask_set_cpu(unsigned int cpu, int node, bool enable)
> > > > > -{
> > > > > -	struct cpumask *mask;
> > > > > -
> > > > > -	if (node == NUMA_NO_NODE)
> > > > > -		return;
> > > > > -
> > > > > -	mask = node_to_cpumask_map[node];
> > > > > -	if (!cpumask_available(mask)) {
> > > > > -		pr_err("node_to_cpumask_map[%i] NULL\n", node);
> > > > > -		dump_stack();
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	if (enable)
> > > > > -		cpumask_set_cpu(cpu, mask);
> > > > > -	else
> > > > > -		cpumask_clear_cpu(cpu, mask);
> > > > > -
> > > > > -	pr_debug("%s cpu %d node %d: mask now %*pbl\n",
> > > > > -		 enable ? "numa_add_cpu" : "numa_remove_cpu",
> > > > > -		 cpu, node, cpumask_pr_args(mask));
> > > > > -}
> > > > >  #endif /* CONFIG_NUMA_EMU */
> > > > > diff --git a/mm/numa_emulation.c b/mm/numa_emulation.c
> > > > > index 55f26b22bb0b..63f3ce5ef839 100644
> > > > > --- a/mm/numa_emulation.c
> > > > > +++ b/mm/numa_emulation.c
> > > > > @@ -366,10 +366,10 @@ static int __init setup_emu2phys_nid(int *dfl_phys_nid)
> > > > >   *   are mapped to physical nodes and match the actual distances.
> > > > >   *
> > > > >   * - emu_nid_to_phys[] reflects how emulated nodes are mapped to physical
> > > > > - *   nodes.  This is used by numa_add_cpu() and numa_remove_cpu().
> > > > > + *   nodes.
> > > > >   *
> > > > > - * If emulation is not enabled or fails, emu_nid_to_phys[] is filled with
> > > > > - * identity mapping and no other modification is made.
> > > > > + * If emulation is not enabled or fails, the NUMA configuration is left
> > > > > + * unchanged.
> > > > >   */
> > > > >  void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  {
> > > > > @@ -547,65 +547,4 @@ void __init numa_emulation(struct numa_meminfo *numa_meminfo, int numa_dist_cnt)
> > > > >  
> > > > >  no_emu:
> > > > >  	numa_nodes_parsed = physnode_mask;
> > > > > -	/* No emulation.  Build identity emu_nid_to_phys[] for numa_add_cpu() */
> > > > > -	for (i = 0; i < ARRAY_SIZE(emu_nid_to_phys); i++)
> > > > > -		emu_nid_to_phys[i] = i;
> > > > >  }
> > > > > -
> > > > > -#ifndef CONFIG_DEBUG_PER_CPU_MAPS
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int physnid, nid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	BUG_ON(nid == NUMA_NO_NODE || !node_online(nid));
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	/*
> > > > > -	 * Map the cpu to each emulated node that is allocated on the physical
> > > > > -	 * node of the cpu's apic id.
> > > > > -	 */
> > > > > -	for_each_online_node(nid)
> > > > > -		if (emu_nid_to_phys[nid] == physnid)
> > > > > -			cpumask_set_cpu(cpu, node_to_cpumask_map[nid]);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	int i;
> > > > > -
> > > > > -	for_each_online_node(i)
> > > > > -		cpumask_clear_cpu(cpu, node_to_cpumask_map[i]);
> > > > > -}
> > > > > -#else	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > -static void numa_set_cpumask(unsigned int cpu, bool enable)
> > > > > -{
> > > > > -	int nid, physnid;
> > > > > -
> > > > > -	nid = early_cpu_to_node(cpu);
> > > > > -	if (nid == NUMA_NO_NODE) {
> > > > > -		/* early_cpu_to_node() already emits a warning and trace */
> > > > > -		return;
> > > > > -	}
> > > > > -
> > > > > -	physnid = emu_nid_to_phys[nid];
> > > > > -
> > > > > -	for_each_online_node(nid) {
> > > > > -		if (emu_nid_to_phys[nid] != physnid)
> > > > > -			continue;
> > > > > -
> > > > > -		debug_cpumask_set_cpu(cpu, nid, enable);
> > > > > -	}
> > > > > -}
> > > > > -
> > > > > -void numa_add_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, true);
> > > > > -}
> > > > > -
> > > > > -void numa_remove_cpu(unsigned int cpu)
> > > > > -{
> > > > > -	numa_set_cpumask(cpu, false);
> > > > > -}
> > > > > -#endif	/* !CONFIG_DEBUG_PER_CPU_MAPS */
> > > > > 
> > > > > base-commit: 95a4df9944cd5d57a92662269114ba99cb972394
> > > > > -- 
> > > > > 2.56.0
> > > > > 
> > > > 
> > > > -- 
> > > > Thanks,
> > > > Cheng-Yang
> > > 
> > > -- 
> > > Sincerely yours,
> > > Mike.
> > 
> > -- 
> > Cheers,
> > Cheng-Yang
> 
> -- 
> Sincerely yours,
> Mike.

-- 
Cheers,
Cheng-Yang
