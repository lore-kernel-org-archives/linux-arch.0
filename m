Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797075187;
	b=FzOj1rOjK7R3um4cAyjRyTWTJSEs2My5zYCh4p5LJNms6RAhpBKCgK/kSD+y04G864bK
	 XQlPgSYXmiKSrHfq6qxBLDpY6s9SU2MQN+/LGlNskkDf/I8hBHq7sUsPCyOvCclTePRbE
	 nGXUCGF9LKg4KBEltUKTwDINIASnldG4cKtaIxOv5bmjp8ohv1X18MxmrjMdzIvpcUWJA
	 dHjFg5lHAC3z5HZ/T05oMYEmjHW9Ix/zZ1HsXqNFD1q+AbwPTgAvUKFzEvqELlxFBu2c4
	 phHRzNHdqCPdHyYAYvCQVRvP3AJ2gtLBU4I84C8WTeTdkEB2k2CzK4lWRlhUudyOYnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797075187;
	h=Received:DKIM-Signature:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=CUYBeGRVaz3yJLrNDGak0x0kgARXlGu+Qrsntl4OtVc=;
	b=pNb9Gpp1fxw7jZ9Qs5nyjr+vv0vF8oNHr2TmnU+JWOeuGGFpBReZg5tXQZ9JHrxijxFi
	 Vfzm2Wunnn/tvs9kpy3u4zLFNWqnrvbbHvBEeP+OxjkhoLpmtyzDKEKNi1NN0QIc/epDR
	 l5LKljkegNBoTnM5CF8SkClrHDSNk5ZUC7XgqRsFjcc2gi/pmZFhyaGwIPVWGQZNR8cWj
	 cb0WJW67El+527kS/b5NHSPUnXuHVshcYJ6brV0BvWPz/iPpZVYPymVl/s9tc8HfPbG7Y
	 DxN6z5bDvx8xO1PxCrsdv6apGjQ5mIG34dfNYA2IPH9CqgiOTHCp5aLnxM64GovstXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCfyRQwH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11062606A325;
	Sat, 12 Dec 2026 11:33:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TCfyRQwH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 571691F00936;
	Sat, 12 Dec 2026 11:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797075186;
	bh=CUYBeGRVaz3yJLrNDGak0x0kgARXlGu+Qrsntl4OtVc=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=TCfyRQwHffjBBTUuRUHUVATdTQrslL3ZocN4qcsg1CxKlDzALUXyhVfybPRhGCCp/
	 87HHpkhqdYOwMx5KxVipxQ15yV6CkWKFs3TfSTPFzbFeEOsORZ0rcrqEc4ADraG0fY
	 TdXzOGIJ7B2KHfH0CkZkbKhS2A2QmkpeuiLPwQF0b98xx9s2hdPOinWZShTxQ+Ex5i
	 U23pacve9AJUAawEHKJMlINH4QULjhIkdsciKfEmlBRmkrcWY5r8U0PKePAOT8/Mig
	 PBTRRnAt7r7zx2RKYIqQjj5O+hzScSYfN6W7XNoyWv1OI6fwADjnVlQXtLY+QLIPf7
	 XrHhKuK66BSuw==
Message-ID: <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>
Date: Sat, 12 Dec 2026 11:32:57 +0000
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
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
To: Alexei Starovoitov <alexei.starovoitov@gmail.com>,
 Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-kbuild@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
 linux-modules@vger.kernel.org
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
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
 <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
Content-Language: en-GB
From: Alan Maguire <almagui@kernel.org>
In-Reply-To: <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/11/26 11:48 PM, Alexei Starovoitov wrote:
> On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
>> The ".inline" BTF may soon contain more data than just inline function
>> call sites. To reflect this, adjust the component naming to use "extra"
>> rather than "inline". This means:
>>
>>  * The ELF section becomes .BTF.extra
>>  * The kernel module name becomes btf_vmlinux_extra
>>  * The sysfs file suffix becomes .extra
>>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>>

Thanks for doing this Stephen!

>> In addition to these global renames, adjust local variable names and
>> comments to refer to "extra" BTF rather than "inline" where appropriate.
>> There are no intended changes to the BTF itself. This is just a rename.
>>
>> Note that the config name is changed without a transitional step to
>> migrate old configurations. Users who built a config on the old
>> BTF_INLINE name will need to update it.
>>
>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>> ---
>>
>> Hi Alexei, Andri, Alan,
>>
>> Although the discussion on the BTF global variable approach [1] is
>> ongoing, it seems like there is concensus that .BTF.inline should have a
>> more broad name like ".BTF.extras", and that this should happen soon --
>> before tools begin consuming it. This patch does that rename.
>>
>> It is based on Linus's master (applies on bpf tree master as well), as
>> my understanding is that we'd want the rename to occur before v7.4 is
>> released. It does unfortunately conflict with commit 6a82d647cfdd9
>> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
>> currently in bpf-next. Thankfully the conflict is minor, just context
>> lines changing.
>>
>> I've compile tested y/m/n on Fedora-based configs, booted all of them,
>> and am working on running BPF selftests now.
>>
>> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brennan@oracle.com/
>>
>> Stephen
>>
>>  .gitignore                                    |   2 +-
>>  Makefile                                      |   2 +-
>>  include/asm-generic/vmlinux.lds.h             |  26 +--
>>  include/linux/btf.h                           |   2 +-
>>  include/linux/module.h                        |   6 +-
>>  kernel/bpf/Makefile                           |   2 +-
>>  kernel/bpf/btf.c                              | 174 +++++++++---------
>>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>>  kernel/module/main.c                          |  10 +-
>>  lib/Kconfig.debug                             |  14 +-
>>  scripts/Makefile.btf                          |  10 +-
>>  scripts/gen-btf.sh                            |  36 ++--
>>  scripts/link-vmlinux.sh                       |   4 +-
>>  scripts/package/kernel.spec                   |   4 +-
>>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>>  tools/testing/selftests/bpf/config            |   2 +-
>>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>>  21 files changed, 209 insertions(+), 209 deletions(-)
> 
> This is huge. All that is not necessary to do in bpf tree.
> 
>> diff --git a/.gitignore b/.gitignore
>> index f3efefe2db77a..0f76aae80596e 100644
>> --- a/.gitignore
>> +++ b/.gitignore
>> @@ -73,7 +73,7 @@ modules.order
>>  /vmlinux.symvers
>>  /vmlinux.thinlto-index
>>  /vmlinux.unstripped
>> -/vmlinux.BTF.inline
>> +/vmlinux.BTF.extra
>>  /vmlinux-gdb.py
>>  /vmlinuz
>>  /System.map
>> diff --git a/Makefile b/Makefile
>> index f60562fdd64b3..50653a3655bd9 100644
>> --- a/Makefile
>> +++ b/Makefile
>> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>>  CLEAN_FILES += vmlinux.symvers modules-only.symvers \
>>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
>> -	       vmlinux.BTF.inline \
>> +	       vmlinux.BTF.extra \
> 
> this can stay.
> 
>> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
>> -#define BTF_INLINE							\
>> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
> 
> rename can be done in bpf-next.
> 
>> -	vmlinux_inline_attr = sysfs_btf_add("vmlinux.inline", NULL,
>> -					    vmlinux_inline_link->btf_size, true,
>> -					    vmlinux_inline_link->module_name);
>> -	if (IS_ERR(vmlinux_inline_attr)) {
>> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
>> -			PTR_ERR(vmlinux_inline_attr));
>> -		vmlinux_inline_attr = NULL;
>> +	vmlinux_extra_attr = sysfs_btf_add("vmlinux.extra", NULL,
> 
> only this one is needed.
> 
>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>> index e630e5f0f5fa5..aa274fe3a7dcb 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>> @@ -6,7 +6,7 @@
>>  #include <bpf/libbpf.h>
>>  
>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>> -#define BTF_INLINE_SUFFIX	".inline"
>> +#define BTF_INLINE_SUFFIX	".extra"
>>  
>>  /*
>>   * For a specific inline site, verify we have the right function,
>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>> index 3fde8598189f4..76834fa31e188 100644
>> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>> @@ -11,7 +11,7 @@
>>  #include <unistd.h>
>>  
>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>> -#define BTF_INLINE_SUFFIX	".inline"
>> +#define BTF_INLINE_SUFFIX	".extra"
> 
> and selftest changes.
> 
> pw-bot: cr

I think we should rename the ELF sections to .BTF.extra too as in Stephen's
patch; it is likely tools will want to read a .BTF.extra section in modules/vmlinux
files at some point so keeping name consistent there too has value IMO. So concretely
that would require the vmlinux.lds.h change, the kernel/module/main.c change, the
kernel.spec change preserving the section and the few related changes in gen-btf.sh.

I reviewed/tested the original patch, so feel free to add

Reviewed-by: Alan Maguire <almagui@kernel.org>
Tested-by: Alan Maguire <almagui@kernel.org>
