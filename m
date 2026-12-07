Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796613214;
	b=4OztdYR2VXPwEeq3MB34JOqpx+77aKCg8L8wkQPyUTi+fCVEbpaAM5z0gqg+E1Y4pXmp
	 548Y2+5eBu6Y+96nrtWTRgeQF1W26r88Xki57hBaBu2Hg7ZVQoq37H1UVZduFSxZuziUx
	 YXNQ7zE3vr74BNJvplqNEDIrKKqyqhs9V8DJEqmki/4sDoGxHgDFCNq7xEWauW838W70m
	 GvoxPOK7vCZn2YBxEdSkGaAbxuXq7lbL07YANw2J+esNjUGMnGPe0d8Sv8uZaTVSQ/c2y
	 kakFvtkDofKzvL4mhLQwN66psjQTpwbmHGin9tnU3yFguDiMnK6vGNzldrfC/SeKqFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796613214;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=WzM3DZwF24ObhlSLfemuaZp5gjcz6zJR2vYdAow4DSY=;
	b=W+HT5bHbMVYytLiFi6qexNG5kHcRd2biaCaW7mH3t+SGq4irsWcBA5NOGxruhgiBxzUx
	 c/InzZ873sSkbu3MIJ4J9+oxH5c8cLZl4tLEKgr7MG01pQLspVAuEoFrhSXZLbjBnxHsO
	 6Eyv5Zi65OuQjxDo+gj2Vwy37aWE7hAPcKLOs5d2CnwzvGNw0AHmegiboy96foHd3T7S+
	 lW022/N7xoZRMVIjREvLPkQgQYpyldLIAG5FVOQNHJoWaB7cyis2xvpaVxZOoGgg7O/zG
	 43ApQJl1x62NpcTD2I66gZ3QgMjBIYzeMb5rfee0brD/TX+8U4Gb4+lkusrUuaPMVyw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=fail reason="signature verification failed" header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0bn3gz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C7B1606A31F;
	Mon,  7 Dec 2026 03:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Si0bn3gz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5F4621F0093B;
	Mon,  7 Dec 2026 03:13:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796613214;
	bh=WzM3DZwF24ObhlSLfemuaZp5gjcz6zJR2vYdAow4DSY=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Si0bn3gz/26Yq0+EH57tpp4C2iMO03uUKxTRfbwkMkuBqON8c83+EBq6lk0wOVEpO
	 7qdyXmh5Mw9FSoH7v6H6664lPsFNsE0OXn4CgGYm1c1QfnMXo8wuRHMptSIHtghPzE
	 AofcvpvPiW9v8jUk0+kDyVVeSlxl+g9HJI9cD6BOL15cInWGs1tDggdFz7BdH8MmHG
	 n0bw96ZY8XRzkB/8cBRxP4KQtFIWQ91c21HP+lCUwKPOXL2cAZn5fFMfEjV2iyOstP
	 sQSqQ3cBPdBupdWrUJ4syI166HVK7ux6XPerBE+DuaPVhDkGIg35iLDQY7iXxiQ5jp
	 hktsmRR9pun9w==
Content-Type: multipart/mixed; boundary="===============5002509378178249333=="
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a0e4739a2f8419f78aee9bf4ebe5f4c631bc5d47fb7c926f29e0af752153d8b8@mail.kernel.org>
In-Reply-To: <20261207023553.4591-4-cuiyunhui@bytedance.com>
References: <20261207023553.4591-4-cuiyunhui@bytedance.com>
Subject: Re: [PATCH v13 03/10] riscv: add common helpers for preemptible this_cpu operations
From: bot+bpf-ci@kernel.org
To: cuiyunhui@bytedance.com,pjw@kernel.org,palmer@dabbelt.com,aou@eecs.berkeley.edu,alex@ghiti.fr,dennis@kernel.org,tj@kernel.org,cl@gentwo.org,oleg@redhat.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,bjorn@kernel.org,pulehui@huawei.com,puranjay@kernel.org,broonie@kernel.org,cuiyunhui@bytedance.com,dave@stgolabs.net,david.laight.linux@gmail.com,jszhang@kernel.org,tglx@kernel.org,conor.dooley@microchip.com,thuth@redhat.com,ajones@ventanamicro.com,ben.dooks@codethink.co.uk,rkrcmar@ventanamicro.com,samuel.holland@sifive.com,zong.li@sifive.com,debug@rivosinc.com,seanwascoding@gmail.com,andybnac@gmail.com,menglong8.dong@gmail.com,cyrilbur@tenstorrent.com,wangruikang@iscas.ac.cn,atishp@rivosinc.com,apatel@ventanamicro.com,arnd@arndb.de,nathan@kernel.org,nick.desaulniers+lkml@gmail.com,morbo@google.com,justinstitt@google.c
 om,qingfang.deng@siflower.com.cn,linux-riscv@lists.infradead.org,linux-kernel@vger.kernel.org,linux-mm@kvack.org,bpf@vger.kernel.org,linux-arch@vger.kernel.org,llvm@lists.linux.dev
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 03:13:29 +0000 (UTC)

--===============5002509378178249333==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> riscv: add common helpers for preemptible this_cpu operations

TL;DR: Not a bug, but the '.option arch, +a' wrapper in the new riscv percpu
AMO helpers may be unnecessary; only the Zabha callers might need an option
string.

> diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
> --- a/arch/riscv/include/asm/percpu.h
> +++ b/arch/riscv/include/asm/percpu.h

[ ... ]

> +#ifdef CONFIG_AS_HAS_OPTION_ARCH
> +#define __PCPU_AMO_OPTION(isa)					\
> +	".option arch, +" isa "\n"
> +#else
> +#define __PCPU_AMO_OPTION(isa)
> +#endif

[ ... ]

> +#define __PERCPU_AMO_OP_CASE(name, sz, sfx, op)				\
> +static __always_inline unsigned long					\
> +__percpu_##name##_case_##sz(void __percpu *pcp, unsigned long val)	\
> +{									\
> +	u##sz tmp;							\
> +									\
> +	__PERCPU_AMO("amo" #name #sfx, "a", tmp, pcp, (u##sz)val);	\

This isn't a bug, but is the '.option arch, +a' wrapper needed here, along
with the CONFIG_AS_HAS_OPTION_ARCH #else branch that exists to support it?

arch/riscv/Makefile always builds with -march=rv32ima or rv64ima, so '+a'
does not change anything for these native width AMOs.

The Zabha users are already under IS_ENABLED(CONFIG_RISCV_ISA_ZABHA),
which depends on TOOLCHAIN_HAS_ZABHA and so on AS_HAS_OPTION_ARCH.
Neighbouring code in cmpxchg.h emits a plain amoswap in __arch_xchg() and
writes '.option arch, +zabha' inline in __arch_xchg_masked().

Could __PERCPU_AMO take an optional option string so that only the Zabha
callers emit '.option arch, +zabha'?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47737943077
--===============5002509378178249333==--
