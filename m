Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797514719;
	b=f+im9CodeODuPa+Ypgd07b0u25EDcKyl0PY4GRRVxRAsjf0TtnFjL89/FcTS9TMe39Re
	 wjOiF4EKQDzUOehNap2jbq16OR6tJowRcIY3VKScqXfV71m0SXq5WO8iaK0p1OpbYlkSZ
	 1/1DkbpJCY+LAMB6fY3jA5hK/lnqgzZtSkI34m5SmYX0tra+riuzUxLy85qlwAAFATlSB
	 4WUb4cbfrrRKyVysYW+PnZfQTUZXwj2z6hJ2+23A3Wv+vfwivS4jFGoYUGpKL9NCYN+zd
	 4L6VQ1R6UGOPULpp6b30kwgd/5jy+Hhwv/zDotr9F2M6uftKwgtqWUINTQdt5N3f2Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797514719;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=D5kjcnElkgO2TggNMbv1BKZY/rzodAYZvWGktne9vnM=;
	b=oLj3npR4knUNlOR5NSsplMQioHYjFvQHxOIxAxHHbKKERUH2KjxCcRW233v8jYedWnay
	 NukicAuFU9+IhLPy6tUfNprTIrfNpdknKhyQKOEf9wxbYbXJ+jgC6/m5kjGVOhYEpn9yK
	 EvmD04kNI+0az7vJAAjeb2LM8SbnhGvTW7+KXZMiPJxs0VpGDil5Qi36AwA6hGmWHkklA
	 q9dNGIa0jOUJ9igVg7DZJQ71RSC1SlafA59rjYOsTlj1Il7tKAl0XKHUWHvDK775QTYKg
	 1J8zgSmEkk5HgXpOamYHQbh5L4LY3pHx+DvpJihN2llaZvDXINfA3nXgTHzD4eevq4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkTYAwLr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CBD9606A329;
	Thu, 17 Dec 2026 13:38:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IkTYAwLr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 273171F00936;
	Thu, 17 Dec 2026 13:38:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797514719;
	bh=D5kjcnElkgO2TggNMbv1BKZY/rzodAYZvWGktne9vnM=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=IkTYAwLrxfQ8HpCLb/r6Y4PRU+TetTRf+EAjl7qtwUse+i8fNiMR0e06uc9i6kBM1
	 LC5nlRneILxfr0DhOpDRkybDhSw9WRbP314p2Wf6/lf6YTagceup9JgnG9BEOmDp8M
	 FMkGXqrLewW370FDHfoLKAFUd2io0E5LK/1z/+8vUHyToixTCrE6xcJ89466T/VxB5
	 aB8PfA4bzmBd/Oj7DewQWK1BkHjFzWhOUM4PslHEVkVUxCYuacQ69d6iG6ceOeK8SU
	 4Bu3fdaBEnjELK5Hcpu3bReWUcX3HF0xlBS/CSgf9wfpvMmKQSsn1l9u0perHvbKVa
	 UPKcfF2kS9u6w==
Message-ID: <b89415ae-2503-4091-9d67-8a5141edfcec@kernel.org>
Date: Thu, 17 Dec 2026 13:38:31 +0000
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH bpf-next v2 0/3] Include all global vars in vmlinux &
 module BTF
To: Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-debuggers@vger.kernel.org,
 linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
 Andrew Morton <akpm@linux-foundation.org>,
 Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
 Daniel Borkmann <daniel@iogearbox.net>, Daniel Gomez <da.gomez@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>, Emil Tsalapatis
 <emil@etsalapatis.com>, Ihor Solodrai <ihor.solodrai@linux.dev>,
 Jiri Olsa <jolsa@kernel.org>, Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Martin KaFai Lau
 <martin.lau@linux.dev>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Omar Sandoval <osandov@osandov.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Sami Tolvanen <samitolvanen@google.com>,
 Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/17/26 8:31 AM, Stephen Brennan wrote:
> Hello all,
> 
> This is v2 of the patches to introduce global variables in kernel BTF.
> 
> Changes since v1 [1]:
> - Eliminate the separate module for BTF global variables. Move them into
>   the main BTF, with a boolean Kconfig controlling generation.
> - Drop the generation of DATASECs for global variables. (But of course,
>   retain the percpu datasec.)
> 
> That second bullet point is worth going into a bit more detail on.
> Global variables are NOT guaranteed to be unique by name.
> 
> 1. Non-static globals are indeed unique within an ELF file, enforced by
> the linker. However, their names may collide across modules. This is
> generally fine; you normally know which module your variable is in.
> (Though it gets tricky across distros: some tristates are "m" in one
> distro and "y" elsewhere.)
> 2. Static globals are only unique within their CU. So there can be many
> static VARs of the same name in an ELF object like vmlinux. They can
> even share the name of a non-static global!
> 
> Kallsyms contains symbols for all these variables (assuming
> CONFIG_KALLSYMS_ALL is enabled, which it almost always is [5]). However
> we can't know *which* symbol a VAR corresponds to, in the case of a name
> collision. A DATASEC can resolve that ambiguity, but only if you know
> the memory address of the variable you care about. While I care very
> deeply about resolving this ambiguity, I also have several years of
> experience using CTF with drgn for debugging. CTF has this same
> ambiguity, and it has not impacted our debugging experience. Thus, I
> think that the DATASECs are not worth the extra 300-500KB they add to
> the vmlinux BTF. I've dropped them from the series and would like to
> merge this as-is. Separately, I'll be looking into a BTF extension to
> help resolve the ambiguity fully, by annotating ambiguous VARs with
> their CU name.
> 
> One more note: Patch 1 is the completion of the pending ".inline" ->
> ".extra" rename, which was started in "bpf: rename sysfs BTF .inline to
> .extra" for v7.4 [2]. I decided to include that in this series since the
> subsequent patches depend on it. Feel free to pick that separately. Per
> Nathan Chancellor's recommendation on v1 of the rename [3], I've made
> CONFIG_DEBUG_INFO_BTF_INLINE transitional, and per Nicolas Schier's
> recommendation, I've kept the vmlinux.BTF.inline .gitignore entry and
> added a line to scripts/remove-stale-files.
> 
> BTF Size:
> 
> Similar to v1, I've done a comparison of BTF sizes between GLOBAL={n,y}.
> I used a Fedora v7.4-rc config as a base, which contained 5,131 modules.
> The overall increase in vmlinux BTF size was around 24%, or 1.7MB.
> 
> Object           GLOBAL=n     GLOBAL=y      Change  Change %
> ------------  -----------  -----------  ----------  --------
> vmlinux         7,121,169    8,836,707  +1,715,538   +24.09%
> Module total  101,818,145  107,253,986  +5,435,841    +5.34%
> 
> Top 5 modules by byte change
> Module                                 Baseline  Comparison    Change  Change %
> ------------------------------------  ---------  ----------  --------  --------
> fs/xfs/xfs.ko                           631,753     942,598  +310,845   +49.20%
> drivers/gpu/drm/amd/amdgpu/amdgpu.ko  3,412,446   3,605,142  +192,696    +5.65%
> fs/ocfs2/ocfs2.ko                       222,335     333,816  +111,481   +50.14%
> drivers/gpu/drm/xe/xe.ko                638,773     731,337   +92,564   +14.49%
> net/wireless/cfg80211.ko                358,937     451,474   +92,537   +25.78%
> 
> A few modules' BTF actually shrank due to new strings in the vmlinux
> BTF which they could use! But that effect is too small to bother
> showing.
> 
> Testing:
> 
> I used the same Fedora configurations for testing. I booted them and
> used the current state of my drgn BTF pull request [4] (eeb4bc61 ("cli:
> Add a -B convenience flag")). I ran a variety of drgn's contrib scripts
> using the provisional "-B" BTF flag, and all worked great!
> 

For the series

Tested-by: Alan Maguire <almagui@kernel.org>
Reviewed-by: Alan Maguire <almagui@kernel.org>

> [1]: v1: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brennan@oracle.com/
> [2]: https://lore.kernel.org/bpf/179729820416.3783616.5740266014298091556.git-patchwork-notify@kernel.org/
> [3]: https://lore.kernel.org/bpf/20261211184657.924216-1-stephen.s.brennan@oracle.com/
> [4]: drgn BTF PR: https://github.com/osandov/drgn/pull/625
> [5]: https://oracle.github.io/kconfigs/?config=UTS_RELEASE&config=KALLSYMS_ALL
> 
> Stephen Brennan (3):
>   bpf: rename various "inline" references to "extra"
>   resolve_btfids: drop non-percpu DATASEC
>   bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL
> 
>  .gitignore                            |   1 +
>  Makefile                              |   2 +-
>  include/asm-generic/vmlinux.lds.h     |  26 ++--
>  include/linux/btf.h                   |   2 +-
>  include/linux/module.h                |   6 +-
>  kernel/bpf/Makefile                   |   2 +-
>  kernel/bpf/btf.c                      | 170 +++++++++++++-------------
>  kernel/bpf/btf_vmlinux_extra.c        |  29 +++++
>  kernel/bpf/btf_vmlinux_inline.c       |  29 -----
>  kernel/module/main.c                  |  10 +-
>  lib/Kconfig.debug                     |  27 +++-
>  scripts/Makefile.btf                  |  12 +-
>  scripts/Makefile.modfinal             |   6 +-
>  scripts/Makefile.vmlinux              |   1 +
>  scripts/gen-btf.sh                    |  36 +++---
>  scripts/link-vmlinux.sh               |   4 +-
>  scripts/package/kernel.spec           |   4 +-
>  scripts/remove-stale-files            |   2 +
>  tools/bpf/resolve_btfids/btf_colors.c |  68 ++++++-----
>  tools/bpf/resolve_btfids/btf_colors.h |   3 +-
>  tools/bpf/resolve_btfids/main.c       |  82 ++++++++-----
>  tools/testing/selftests/bpf/config    |   2 +-
>  22 files changed, 295 insertions(+), 229 deletions(-)
>  create mode 100644 kernel/bpf/btf_vmlinux_extra.c
>  delete mode 100644 kernel/bpf/btf_vmlinux_inline.c
> 
> 
> base-commit: c37bbddc046e38709f759f9f2fab4bf7c5c99be2

