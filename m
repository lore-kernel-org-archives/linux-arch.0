Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.217.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032901;
	b=Q/m3MYWTw7y1Ruv1DzlVJZ91sDRsZEF+dWMKrGCT1sXghDVr8+IYt0l4dnhxuuuuJWMo
	 zqx0YxZlveq596xO06fnz3N/nzWEW30KAneqWHR+dXQo66uWhntbDlkyMUAf9FQcjry8f
	 WYzrpEwD16Qm5PxwImKKX66rl2XtU10mgnaHDqtFCh1jqDcnfMTin6EI6vwwekBFwxWTA
	 jvgme3EVwZwm++1TLIg6XduKrN8JitugEWe95n+cHKieRGuijffdRmZ/FgdsU1JSg1p1e
	 WmOFw8lJlG6Sz4a9oK54ICwakiMpM4RYl8IPfeUf2FDaAGDvRM3XWeEwPSYRTg9XrOg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032901;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Subject:From:To:Cc:X-Mailer:References:In-Reply-To;
	bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
	b=37FprX3Y37NWvbRJ2KyhQe6uJYx1I/zBHRpZzK+8sGZzASkXBvtsE5n8fML6PyYuTnVi
	 PI8oNDr5dO28KRfoXUr11KKYU5Yp9XSXAoC1pEVkEfMxo82io2mWx8n2kr2QpzXSl58eD
	 lsFWsVs7nk2flfK2zjcQlinWOPPWcLW+sqSS2XiBTwjtRtWCDh1kCMGtcQRdMAhLsEcTO
	 QH1Y+/dBuBNEqHQuRHLNalzUMA70ElJIbsPcmZbSuSz/0AJbXVeP5rH0FQTxZCCqLBiVR
	 PEsENuRgmIVrVS6pUBYAJFxKkSRuNEKvB2taZzUSaMAu4pjdowjkiLXj8S6ktzz4jJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBq1cEd;
	arc=none smtp.remote-ip=209.85.217.48
Received: from mail-vs1-f48.google.com (mail-vs1-f48.google.com [209.85.217.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96567606A32E
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 23:48:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 96567606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AeBq1cEd
Received: by mail-vs1-f48.google.com with SMTP id ada2fe7eead31-7d2b25786d9so811795137.0
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 15:48:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797032899; x=1797637699; darn=vger.kernel.org;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
        b=AeBq1cEd/Xz0bC1f9ZqfLDvcFxLBJZETtExkSyxcCCwRtWdFdr1BjlBf9vzLzS58Cd
         9UJO+gHaNLNrCCAiLJB5NWnfilJdpvMY7IDXD8sYIjCJWBoT7Wq1smr5umbXE6wghk4+
         OltbnUw0/OMfEjLxWKEwWJR1JV5LnoJFNJ3qH7c7M6yeK5W554mZVLQ6tR8ZCdb1ea6l
         IBVAGrf8NSK/t2vvK3U/yX5iUa08k7Sxx4nm+aBuYHyMlL+9HqWz3oIgWwDFCvZId4Sg
         ko+nNZaS3vooW4Ogez06FKUDoTAGcWN3zanYdkmUBAwIobm8U6UOTbuI6hjFlixxfc21
         z/DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797032899; x=1797637699;
        h=in-reply-to:references:cc:to:from:subject:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/SXiID6TVatxMX3c91ysRFrCKtCYSZnMy+o5ReqPngU=;
        b=Wy8tQsIAUFJPY54ykGuZVq5Llhc9WpGfOd5cXws/spsIHeIO+UhQ6Jo7d8gv3M4mXJ
         AN90njJWIVgfEk3Q/weJ9OqSMMLDGsypCAijk02F61Jur2aRcAsiCGIOudfwE7pFKtCi
         eMRApDe2dOB6XE/Byid7BjFSqhpXzkgwsSXzNjGU8GJCWGiU/OaqLhDFcaBX9fVnC+iQ
         XKHxDyDrpJCdmIC/utjSJ0gLtFGkEhuNhl6ug/Rit33itVKfxjGTyfFVmkQvHG9BX9kQ
         Bl4+o8k4h5hdlpuQePnfUpuVtQbd1HpzXzhiyBQ6KtRpwkpqZgnkbWXooXEGRh68yscH
         IoIQ==
X-Forwarded-Encrypted: i=1; AL+hErHJ+oeJt4JMYVknPnAL4p4Gc+qmmYylTmFVythypxKwkWeK4Vz/Ub6P1V6Ilf4huG9mvkXtTPOPfXxD@vger.kernel.org
X-Gm-Message-State: AB4q+uGL6IdibjMzojDvPh3SQ+wmCBSvKgNAijMd8NVg2ZqDbfSrd299
	Ll0eDgWA8EPy3yXdoDb1SMTfxc7flUkQArFeD1l0M5iR8Trb/SEUc0bP
X-Gm-Gg: AZFdTZe58xfc/s3viINYSXNGZfhUX9zP0n+TuXD0KG31MkIoCrENFCtS0wn5TU1RspC
	mIzm0NopUFMmGhTwek0u/RhKZSvpibW5N+ZRxgFp4pzwI0nY9N6DRlwGeDHkHQ17W9/zh9DLDCn
	2cnp1bMjWtpCe/pn6+i/ngco2gtuos7OzjJ45T8QD3Z1K9GBnd9thmZORN28x9OGT+YRQWH2yO1
	LfOaaWYX3OpFvimuMAT1GB3c8DjAwn4xcm8jeqwd2cxXASvWgr1B0ULIeBpkDSP2oCOHuZbcHrm
	E2zbnOGBKhRslkzSJR4tqmIeBthHInC+mOkgDf03i9bElNbrqqzRjDh2tjxR/j/CFFEg/ZwKMiU
	Z8S3IpPUuuwqlrH4MPzsOkgy9N8+UMtg37Wvgioa13HdIiu3NFYwIqhSgxmp06hfZT8eWCeuHhP
	GQ6efiXswtfojLUyygGacelcOhrVYBV0w+NLkyt1DeHAvFPzgwPZJlDvyuLmCsqVcLvoP0kAi37
	YMQZWGjMwyvr4QABkUDc6TdyLvTQ/raE2t01MUfXgy2oooqCh3t9Md/GvmoJb47q9OpbAotNjul
	sCox55BuBGvEqCSV0SXGdhLeQ2XtI9z+nQRT0sk6WY6fP67JX+3BF3kEYNCgdCMaGCNUSksBRQY
	bZpWah0hOecyUKQgPbwe1KtQgz1NS0zBg5A==
X-Received: by 2002:a05:6102:2b83:b0:7c3:1395:a090 with SMTP id ada2fe7eead31-7db731716dcmr3377930137.6.1797032899322;
        Fri, 11 Dec 2026 15:48:19 -0800 (PST)
Received: from [127.0.0.1] (14.43.72.136.bc.googleusercontent.com. [136.72.43.14])
        by smtp.gmail.com with ESMTPSA id a1e0cc1a2514c-9a12d320770sm1436523241.11.2026.12.11.15.48.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:48:18 -0800 (PST)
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
Date: Fri, 11 Dec 2026 15:48:12 -0800
Message-Id: <DNIAZTT95UD4.1J6ULN184XUFE@gmail.com>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alan Maguire"
 <almagui@kernel.org>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>,
 "Arnd Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain"
 <mcgrof@kernel.org>, "Martin KaFai Lau" <martin.lau@linux.dev>, "Nathan
 Chancellor" <nathan@kernel.org>, "Nicolas Schier" <nsc@kernel.org>, "Omar
 Sandoval" <osandov@osandov.com>, "Petr Pavlu" <petr.pavlu@suse.com>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Song
 Liu" <song@kernel.org>, "Yonghong Song" <yonghong.song@linux.dev>
X-Mailer: aerc 0.22.0
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
In-Reply-To: <20261211184657.924216-1-stephen.s.brennan@oracle.com>

On Fri Dec 11, 2026 at 10:46 AM PST, Stephen Brennan wrote:
> The ".inline" BTF may soon contain more data than just inline function
> call sites. To reflect this, adjust the component naming to use "extra"
> rather than "inline". This means:
>
>  * The ELF section becomes .BTF.extra
>  * The kernel module name becomes btf_vmlinux_extra
>  * The sysfs file suffix becomes .extra
>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>
> In addition to these global renames, adjust local variable names and
> comments to refer to "extra" BTF rather than "inline" where appropriate.
> There are no intended changes to the BTF itself. This is just a rename.
>
> Note that the config name is changed without a transitional step to
> migrate old configurations. Users who built a config on the old
> BTF_INLINE name will need to update it.
>
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> ---
>
> Hi Alexei, Andri, Alan,
>
> Although the discussion on the BTF global variable approach [1] is
> ongoing, it seems like there is concensus that .BTF.inline should have a
> more broad name like ".BTF.extras", and that this should happen soon --
> before tools begin consuming it. This patch does that rename.
>
> It is based on Linus's master (applies on bpf tree master as well), as
> my understanding is that we'd want the rename to occur before v7.4 is
> released. It does unfortunately conflict with commit 6a82d647cfdd9
> ("resolve_btfids: Exclude the code of kernel/bpf and of the JIT")
> currently in bpf-next. Thankfully the conflict is minor, just context
> lines changing.
>
> I've compile tested y/m/n on Fedora-based configs, booted all of them,
> and am working on running BPF selftests now.
>
> [1]: https://lore.kernel.org/bpf/20261208010400.2462647-1-stephen.s.brenn=
an@oracle.com/
>
> Stephen
>
>  .gitignore                                    |   2 +-
>  Makefile                                      |   2 +-
>  include/asm-generic/vmlinux.lds.h             |  26 +--
>  include/linux/btf.h                           |   2 +-
>  include/linux/module.h                        |   6 +-
>  kernel/bpf/Makefile                           |   2 +-
>  kernel/bpf/btf.c                              | 174 +++++++++---------
>  kernel/bpf/btf_vmlinux_extra.c                |  29 +++
>  kernel/bpf/btf_vmlinux_inline.c               |  29 ---
>  kernel/module/main.c                          |  10 +-
>  lib/Kconfig.debug                             |  14 +-
>  scripts/Makefile.btf                          |  10 +-
>  scripts/gen-btf.sh                            |  36 ++--
>  scripts/link-vmlinux.sh                       |   4 +-
>  scripts/package/kernel.spec                   |   4 +-
>  tools/bpf/resolve_btfids/btf_colors.c         |  22 +--
>  tools/bpf/resolve_btfids/btf_colors.h         |   2 +-
>  tools/bpf/resolve_btfids/main.c               |  38 ++--
>  tools/testing/selftests/bpf/config            |   2 +-
>  .../selftests/bpf/prog_tests/btf_inline.c     |   2 +-
>  .../selftests/bpf/prog_tests/btf_sysfs.c      |   2 +-
>  21 files changed, 209 insertions(+), 209 deletions(-)

This is huge. All that is not necessary to do in bpf tree.

> diff --git a/.gitignore b/.gitignore
> index f3efefe2db77a..0f76aae80596e 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -73,7 +73,7 @@ modules.order
>  /vmlinux.symvers
>  /vmlinux.thinlto-index
>  /vmlinux.unstripped
> -/vmlinux.BTF.inline
> +/vmlinux.BTF.extra
>  /vmlinux-gdb.py
>  /vmlinuz
>  /System.map
> diff --git a/Makefile b/Makefile
> index f60562fdd64b3..50653a3655bd9 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
> -	       vmlinux.BTF.inline \
> +	       vmlinux.BTF.extra \

this can stay.

> -#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
> -#define BTF_INLINE							\
> +#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA

rename can be done in bpf-next.

> -	vmlinux_inline_attr =3D sysfs_btf_add("vmlinux.inline", NULL,
> -					    vmlinux_inline_link->btf_size, true,
> -					    vmlinux_inline_link->module_name);
> -	if (IS_ERR(vmlinux_inline_attr)) {
> -		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
> -			PTR_ERR(vmlinux_inline_attr));
> -		vmlinux_inline_attr =3D NULL;
> +	vmlinux_extra_attr =3D sysfs_btf_add("vmlinux.extra", NULL,

only this one is needed.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_inline.c b/tools/=
testing/selftests/bpf/prog_tests/btf_inline.c
> index e630e5f0f5fa5..aa274fe3a7dcb 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_inline.c
> @@ -6,7 +6,7 @@
>  #include <bpf/libbpf.h>
> =20
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"
> =20
>  /*
>   * For a specific inline site, verify we have the right function,
> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/t=
esting/selftests/bpf/prog_tests/btf_sysfs.c
> index 3fde8598189f4..76834fa31e188 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> @@ -11,7 +11,7 @@
>  #include <unistd.h>
> =20
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"

and selftest changes.

pw-bot: cr
