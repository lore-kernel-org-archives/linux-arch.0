Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=90.155.50.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796830869;
	b=zxWMrzX2yXtrVEzNI0ysNz3qzhZczgzBQPwu/bOSIGnxJeX6yTH8rnVTkQFvm+s9yqVA
	 fOJ6ViHGRMnLPpuWTb95D7EMDTl9fYqzaS56hUciXiDuCIwSwu2NR42LrThyF9p3vgU1+
	 t1LDzEiRlvGnaxCP6kao2/SKyvQZ6kPifcOq2Mz1A5Hhx+VV+x0Lfd+DPMSd4qGatIkC8
	 /guHY3/7/y1La/w5X9rdheCss2x8cynfGBvitAGq2QjILnqfvu/iqDEJ/e7I7116/HDvS
	 RtG2B393kqG3aNH7XDXJ3pS6V61rBMBUenW+whx9YKT1ZlvFx8yuUiHRiuRo6wHv/ng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796830869;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=pUFXnFgKgnvSgJDqKSTIqJVpLQ1F6UNCddhRoo4qVWk=;
	b=nT6xaIp+0bP5W0umiZV4/L5C0OwBaBCvvLrqa64321woXLkA3EEEPyX/YKrzWQwVhgHK
	 GSV3Lo41PBI9Q4EunuO7QoTh0YSv8Tn8rXN8VOgf2OyaDP5zUCNTo3SyCpOKrpIF575O4
	 1MUjHYp0hfl2PcyKZgeXdJQ8ZWW1gxZgBUjE24Nm6ZvnsNYRZrj8OXH8naTPM74HSMTcc
	 lMEg86Q5QveKECR/6GNF8kHxR1SyszcSzCUHgbalz+sq9vYy5Q7Kpj7256oGz3apIeJ+2
	 tkmXKx1kgP9HFXDSaRwFV7SKrmzFucoM6mo70I30P4dkva5D/REA65fTaqapqyV2G1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=infradead.org;
	spf=pass smtp.mailfrom=infradead.org;
	dkim=pass header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=c0PExumf;
	arc=none smtp.remote-ip=90.155.50.34
Received: from casper.infradead.org (casper.infradead.org [90.155.50.34])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47164606A32D;
	Wed,  9 Dec 2026 15:41:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47164606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=infradead.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=infradead.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=casper.20170209 header.b=c0PExumf
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=infradead.org; s=casper.20170209; h=In-Reply-To:Content-Type:MIME-Version:
	References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description;
	bh=pUFXnFgKgnvSgJDqKSTIqJVpLQ1F6UNCddhRoo4qVWk=; b=c0PExumfsQmKKXbx+bmUHXtN8u
	QR0pk1Juce7ZjCwSBxBVr65M1VXY0zZRRM7q67JwhnMt2/vEhsBzdA4609L9cfxT70aZdpMXDRjLV
	XFBGYIPg3JEBBZT6D7DVto/51ZtgiaMgpdozmIeBpO73Qlt8XLZGNlwRRTPQmbMdqw4/O1rGL0/4x
	kZjeC391KozRUqc80J9g6/oJiXToUoluAoy0Bs1DnezvHx3r1uydb3zhdTAZK4fDgPoS+dIBVdUt8
	WTWvLLeQ5rm5WzIdBwPX2rhLVu0SvGs0xLghvn31ltRSKA9YcqxLOyn8u9hJG/1I6hL0u2bPJzJyR
	zYf3vDIA==;
Received: from 77-249-17-252.cable.dynamic.v4.ziggo.nl ([77.249.17.252] helo=noisy.programming.kicks-ass.net)
	by casper.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
	id 1xbJml-00000009wpa-3AcV;
	Wed, 09 Dec 2026 15:40:54 +0000
Received: by noisy.programming.kicks-ass.net (Postfix, from userid 1000)
	id 62DAB3003F4; Wed, 09 Dec 2026 16:40:39 +0100 (CET)
Date: Wed, 9 Dec 2026 16:40:39 +0100
From: Peter Zijlstra <peterz@infradead.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: Mike Rapoport <rppt@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org,
	Dave Hansen <dave.hansen@linux.intel.com>,
	Andy Lutomirski <luto@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>,
	x86@kernel.org, Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>,
	Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com,
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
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

ISTR suggesting deprecating/removing fake numa support for x86 due to
qemu and friends allowing spoofing all sorts of numa topologies in a
more consistent manner.
