Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797096681;
	b=dilbCo/ss7av51i5yvncWbmMzWvLGewPNIZTKQxNMU18R53PEeeNC5rUZBb5FeRNgRUa
	 34AsfHc7/MmawWe9DsQjtvj8xVC/Yt++uJF1wCg9Dgyk6sSzNe7vyvT1YknSjoa60vaqW
	 oi70DvmIV0Wiw1k+sv3g7fJw5UutcRQJ/+IXjzbyd//uKfRkYJU/1Xd5XQRdRyl5Za1aH
	 3ZfBm3ZesF16chMFtzyApLDPMr4js3IeFARi0f/N27VZCqijmPRKJAzjqWIJdQjG08fl6
	 5cOUbuaFzHWjab9vJJpSXDNKyJ6XRGOsFkt9OAKSPCCgNNl0Grvq4wz7OKg7qu+iosQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797096681;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
	b=GBJzGobULPvTqDyEI6sShY5+VqK66/dt+xWRUrVw4HV9bb9SEZn42gv77RON2SsSHlmi
	 8UriNVmq7LV8nQu2p4acg+D6U7zmAxBHDkSXnJvh2lTdMtapUGQ+QsO+qod4itX+G7Z+G
	 9zv1S/LeLzzLZu7h6JeaVI54ZmW9IEFgQHD23+Agjk8T1BSjdnBXh8rC4Jh+IZDF6YgFC
	 wp7EMqRAppRcVAaZuqQE194FduuI/OAaXblTpnd31GKsfnEMgxD6divC5uMkU8cmO51I4
	 RdvAiPx+MY97MKVE1Kujy133MNpU6aRef6qH1u2B5nfEKCQCqrVdXwNaJvXlMZqWupQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV;
	arc=none smtp.remote-ip=209.85.221.180
Received: from mail-vk1-f180.google.com (mail-vk1-f180.google.com [209.85.221.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 908B2606A327
	for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 17:31:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 908B2606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i9+XyOOV
Received: by mail-vk1-f180.google.com with SMTP id 71dfb90a1353d-5f037541aefso710185e0c.1
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 09:31:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797096679; x=1797701479; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=i9+XyOOVDqg3mnsFCfk91MIRSWk8wIOry8KKkgWNwYq6onmOtv33L+ABN7oydCr0cD
         6tFZEO6jkjwHg4kd/1JeoqnodmLPgfzzQ623gDKoV0qxbIAQyysPZFEncwpI9ykXao6w
         5wDYi9yH8aiWtZV1JAsT/FYRTQuKKKtzJEBsurx4/WNYJY86DB7FmU4dV32rPke8mRJI
         5+vbIRfE30Fd3V6cYXz8CpFq2EXkIc2hhdyi/l7/Sh+O1HSWDRSfPQ2IyJwDO2KW45PH
         bvTsbkQWIgCDQrWnTb0uouiLzoeJDswCpGanIvhq8YM9nm13L8tmO6buPPIoDy7+TRTs
         kljQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797096679; x=1797701479;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5t93I2uN3C0PF2zyi4Nb6pF4F+i5c7KvwaEMYVSm6aQ=;
        b=Jec+/rsEg90pAf+PMNS8fB2pVEo+5k04QLc1sV1FfKEQqryj6hAa4n28sZ35YW3tMa
         LvC6syCVSyANJDHiCJdRzMLKJQ4DimLz2HHD06MK8R7Etc4aegc674SizFf1QaLzBOWi
         x3SLo3MVblHbhpj4rtvP9hg0X3DY4VAKrMH9m16UmZ094z4PVYK+f/dzNubrJ50hDDhO
         wEMjrte0z+RMgQjvOBpcQEo0Cj9ebt6op8VuvZu3JC2OW8HtaCTm6fSbA6Y+EYHQrBid
         1l64YWvsFbwdhJsGUU1OJnvVcuzuI/Zy5ODFdDbcnU827f5pRjHbLLMiqI+mTyggaCrH
         AizA==
X-Forwarded-Encrypted: i=1; AL+hErF09f2vyGNXajhUCuy4bKC98LuO7ysFfreHXoC0F90pNXBIGIt5UK615hd4k1hjVvAmqCj9LqMMZ7QE@vger.kernel.org
X-Gm-Message-State: AB4q+uGj6wF8EkrLRzsbl1r87pgGqBJUZaA9HsKJTflWWuh9ep8RgwoY
	5Nr300XVNdAIVnbt0JuxVcGecRyQsMP+f6Wp652L65KQPABBaRnj7ME+
X-Gm-Gg: AZFdTZdYXPOs8N3oyaURnbSRFeD74hh3gt6xq3lKMvoVIzOvps5gi85ru2EMl4yjE0z
	u66RzItjMz56GnsosSRTmHeMAiSzT0h125cpMVQnvYAEVGQHj1vM4HdYa22oow0nEwcPvkrKFiJ
	U8VNj76GSj+Bn/+l0JY7Km6xd0e3YxJZ0VSdSwudXMFIemlsIKqsjk98C9/82dmjT09UkVxQ+tY
	RKBHkhUvDubGfGTSaUcipet9grXBHftisli/BggPdPlqfVi9VmRNn2gdvuakWVHSO4hRSz3ffsS
	hcB9s1xaThCsgbqBFCHXFZmjOQjlNmEVj/URKHKInvoo5YXBuXdIt37BaswSkpYcRmMpeiBZ6ET
	g+3hSgn2SJddzgNPVbmaoPOn91hXpES4QY5s/UuaQQSquM1Rmorxcz30Rxuu0fzUVd/Kfcr3HY9
	0BvL+Z102cAjJft6LUKDiFP70AR2UFuC3RFkdAT+UqGpdD2jgvUN8E7VWO+wrUPE27WcuBjUbST
	dPUtXANybIgRq0bjfduQD1wUkkb2xcfMzCBx7/aVpQwlh+mvtwnPmNM+FqQvvusiC4XZPLqV0vO
	J9w8No07iQmIEcuE85El2DFCUNJeCDz784MjM7wVsxmbtKGnqax25oPgjBHXjcDjLSHe94L+RjC
	MvfMzLQ1/1bsJP0vQx/0G6QYnPk2OEjh98R0keEsARRZIzz8P8Wl2y8k=
X-Received: by 2002:a05:6122:4b1a:b0:5f0:5058:ec76 with SMTP id 71dfb90a1353d-5f17ea9c7ccmr1723625e0c.13.1797096679239;
        Sat, 12 Dec 2026 09:31:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a1479b3f25sm409435241.6.2026.12.12.09.31.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 12 Dec 2026 09:31:18 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 12 Dec 2026 09:31:08 -0800
Message-Id: <DNIXLO8CIVT4.L5B850PGN8PR@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov"
 <ast@kernel.org>, "Andrew Morton" <akpm@linux-foundation.org>, "Andrii
 Nakryiko" <andrii@kernel.org>, "Arnd Bergmann" <arnd@arndb.de>, "Daniel
 Borkmann" <daniel@iogearbox.net>, "Daniel Gomez" <da.gomez@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>, "Emil Tsalapatis"
 <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai Lau"
 <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Omar Sandoval" <osandov@osandov.com>, "Petr
 Pavlu" <petr.pavlu@suse.com>, "Sami Tolvanen" <samitolvanen@google.com>,
 "Shuah Khan" <shuah@kernel.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Alan Maguire" <almagui@kernel.org>, "Stephen Brennan"
 <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
X-Mailer: aerc 0.22.0
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
 <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
 <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>
In-Reply-To: <982a1666-e295-44a0-8bf2-8ba1528e10d5@kernel.org>

On Sat Dec 12, 2026 at 3:32 AM PST, Alan Maguire wrote:
> On 12/11/26 11:48 PM, Alexei Starovoitov wrote:
>> On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
>>> The ".inline" BTF may soon contain more data than just inline function
>>> call sites. To reflect this, adjust the component naming to use "extra"
>>> rather than "inline". This means:
>>>
>>>  * The ELF section becomes .BTF.extra
>>>  * The kernel module name becomes btf_vmlinux_extra
>>>  * The sysfs file suffix becomes .extra
>>>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>>>
>
> Thanks for doing this Stephen!
>
>>> In addition to these global renames, adjust local variable names and
>>> comments to refer to "extra" BTF rather than "inline" where appropriate=
.
>>> There are no intended changes to the BTF itself. This is just a rename.
>>>
>>> Note that the config name is changed without a transitional step to
>>> migrate old configurations. Users who built a config on the old
>>> BTF_INLINE name will need to update it.
>>>
>>> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
>>> ---
>>>
>>> Hi Alexei, Andri, Alan,
>>>
>>> Although the discussion on the BTF global variable approach [1] is
>>> ongoing, it seems like there is concensus that .BTF.inline should have =
a
>>> more broad name like ".BTF.extras", and that this should happen soon --
>>> before tools begin consuming it. This patch does that rename.
>>>
>>> It is based on Linus's master (applies on bpf tree master as well), as
>>> my understanding is that we'd want the rename to occur before v7.4 is
>>> released. It does unfortunately conflict with commit 6a82d647cfdd9
>>> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
>>> currently in bpf-next. Thankfully the conflict is minor, just context
>>> lines changing.
>>>
>>> I've compile tested y/m/n on Fedora-based configs, booted all of them,
>>> and am working on running BPF selftests now.
>>>
>>> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.bre=
nnan@oracle.com/
>>>
>>> Stephen
>>>
>>>  .gitignore                                    |   2 +-
>>>  Makefile                                      |   2 +-
>>>  include/asm-generic/vmlinux.lds.h             |  26 +--
>>>  include/linux/btf.h                           |   2 +-
>>>  include/linux/module.h                        |   6 +-
>>>  kernel/bpf/Makefile                           |   2 +-
>>>  kernel/bpf/btf.c                              | 174 +++++++++---------
>>>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>>>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>>>  kernel/module/main.c                          |  10 +-
>>>  lib/Kconfig.debug                             |  14 +-
>>>  scripts/Makefile.btf                          |  10 +-
>>>  scripts/gen-btf.sh                            |  36 ++--
>>>  scripts/link-vmlinux.sh                       |   4 +-
>>>  scripts/package/kernel.spec                   |   4 +-
>>>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>>>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>>>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>>>  tools/testing/selftests/bpf/config            |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>>>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>>>  21 files changed, 209 insertions(+), 209 deletions(-)
>>=20
>> This is huge. All that is not necessary to do in bpf tree.
>>=20
>>> diff --git a/.gitignore b/.gitignore
>>> index f3efefe2db77a..0f76aae80596e 100644
>>> --- a/.gitignore
>>> +++ b/.gitignore
>>> @@ -73,7 +73,7 @@ modules.order
>>>  /vmlinux.symvers
>>>  /vmlinux.thinlto-index
>>>  /vmlinux.unstripped
>>> -/vmlinux.BTF.inline
>>> +/vmlinux.BTF.extra
>>>  /vmlinux-gdb.py
>>>  /vmlinuz
>>>  /System.map
>>> diff --git a/Makefile b/Makefile
>>> index f60562fdd64b3..50653a3655bd9 100644
>>> --- a/Makefile
>>> +++ b/Makefile
>>> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>>>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>>>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>>>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
>>> -	       vmlinux.BTF.inline \
>>> +	       vmlinux.BTF.extra \
>>=20
>> this can stay.
>>=20
>>> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
>>> -#define BTF_INLINE							\
>>> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
>>=20
>> rename can be done in bpf-next.
>>=20
>>> -	vmlinux_inline_attr =3D sysfs_btf_add("vmlinux.inline", NULL,
>>> -					    vmlinux_inline_link->btf_size, true,
>>> -					    vmlinux_inline_link->module_name);
>>> -	if (IS_ERR(vmlinux_inline_attr)) {
>>> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
>>> -			PTR_ERR(vmlinux_inline_attr));
>>> -		vmlinux_inline_attr =3D NULL;
>>> +	vmlinux_extra_attr =3D sysfs_btf_add("vmlinux.extra", NULL,
>>=20
>> only this one is needed.
>>=20
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tool=
s/testing/selftests/bpf/prog_tests/btf_inline.c
>>> index e630e5f0f5fa5..aa274fe3a7dcb 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
>>> @@ -6,7 +6,7 @@
>>>  #include <bpf/libbpf.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>> =20
>>>  /*
>>>   * For a specific inline site, verify we have the right function,
>>> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools=
/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> index 3fde8598189f4..76834fa31e188 100644
>>> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
>>> @@ -11,7 +11,7 @@
>>>  #include <unistd.h>
>>> =20
>>>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
>>> -#define BTF_INLINE_SUFFIX	".inline"
>>> +#define BTF_INLINE_SUFFIX	".extra"
>>=20
>> and selftest changes.
>>=20
>> pw-bot: cr
>
> I think we should rename the ELF sections to .BTF.extra too as in Stephen=
's
> patch; it is likely tools will want to read a .BTF.extra section in modul=
es/vmlinux
> files at some point so keeping name consistent there too has value IMO. S=
o concretely
> that would require the vmlinux.lds.h change, the kernel/module/main.c cha=
nge, the
> kernel.spec change preserving the section and the few related changes in =
gen-btf.sh.

rc7 is tomorrow. 200 line diff is not something I can PR at this point.

user space would have to deal with it then.

