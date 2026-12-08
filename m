Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796703471;
	b=s0Ku1JOd4f/vCbIbJUkK1GuLmwAqaQTjCwbT5MT2OJBpunB3yzDVVLdi5SQbMCYVvIQP
	 BTs2tXX8309rk/f79kgt4uiWx23B4wD3wCAjFaO0upuYr4cDJZhc4eIAawazGan2k6X/H
	 3BDWg2JqG9YR6BJrPn31DqxhA2La1vfxKDKmGt/0DXwu9BOETzx98YC1lZFsisT+EoNid
	 SCG0xLzJMiG5j1bS5eMAJvTuyE/Tfp3KIwe7VXBFjN6RV9hOn5K7PfcCJcrU6PPsBiy1I
	 +PgrvNfEwjiiBdzRbs7pNZymcfMNeXiY35juaKh+b4iUylm41u2j6x2+t9ABAz1+49w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796703471;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Content-Type:Date:Message-Id:Cc:Subject:From:To:In-Reply-To:
	 References:Content-Transfer-Encoding:MIME-Version;
	bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
	b=c1kCVfVZ0EkfJAdTywIn4nHQO1TAdPkCPJPv8lVkkDKeVRejuMRAO4ezMqLpW9bUveWI
	 5xDJYJyYPy1KSaEaZHfuqX42PaT3g4kwtBtif+2mjFMmtqFV873VTJbiFiCk7O2DrkQXZ
	 e+UVawF9nlzpWaMPMmTKPFFIvv8nZbl1/ZhwiR4zL6eD2qE0j7u9kL+uzXz/doh+rVi0s
	 DLpaQXBWRXKap8/0MZdcOoVQ89A2ffTjWL5m7sJeJvGN5p1DMfdKrCiRvEmMzFzi8RLdh
	 A/KI+fHsrP4V3hFX6cBGJinvmktWf/uw+uIwfXTnp1+noNZNt9900Jk3rLLd4I+bYrw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C36606A330
	for <linux-arch@vger.kernel.org>; Tue,  8 Dec 2026 04:17:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3C36606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=r90Kchaa
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8e1cd45e26dso1226585b3a.0
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 20:17:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796703470; x=1797308270; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=r90Kchaa6ZoiH2DQnR6ePd0UfxQcvruKAHdB0ddctPWKHaVtLOy5PFb+oMlOBPTGEN
         xoxIRlr5Aqq5eULMT33do8ch8Dl2gojjYn0O8ctBwamRjSnnlDZXWW8GBL26dQGMcyqA
         wr/D6x6hjJVx5gGVpgYospyxInHW1vl6doVawdRokHGAHjR+cRK1uw+yBFLMZpw+UDrl
         fQfQg1nnm1eNsHgJiHVE5IR6oK3F+zlsiyJl4xkJim8ekmk0r2GH35w438XB66tv0T5B
         05YATOXCmQhh5nBEynN1JN3r1pQalkWaJn/rkz43QMMxGOxzK6qKcyTrS2q5gnIaoYsI
         nG3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796703470; x=1797308270;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VcylO7H+t4X3Ihs3I5paKTflitzr0P03Nj6ScyjgpDQ=;
        b=ZEEazILCHC2uF32UBXRXBK3F/sQxELA9ARjTSWiX9MmcL+PZOVfY9zt95KKLlAKJh9
         3rkH7efWLGUTg9RMneWAeFRtAuEIBuiZfqYzU89lZ/lMXZBcz5dbV3YwTc3Fhxs+FYZ9
         oyszTH5TdZ429h+/s+aiTM0OxECwltNefmrU8m/JfRjXJNHMbtRhXIfHEzwQ8B3Y1vlV
         dawK/EBzBB9xef5fNjqD1u3GbSvwS1Z3GIEK1xtBxd5wFCQ+LP4Y18Jlge/dzQ7BOt4w
         LhakZRyRGgC6HwDaqI8s1iAjpNebRHXd6Y9bF+Ew5h83pL8pk7mZwmZ5pVBfA8Fu9Hwr
         PFPw==
X-Forwarded-Encrypted: i=1; AL+hErFBIeUb0ejXXnx3Vk5L8DHLcvWEwiWWodO0k5C6qyFGnJ/UN6xMGfg19qsRHLxWCm2L63UUbhD0XPDA@vger.kernel.org
X-Gm-Message-State: APuU4Z92H32PIww1wjFKdUawWMnu0fYm9TLK/16evaSQ7t49DMgGomWF
	TAE+2xe9FBLCNgMBZKVpsf/5lmLMpquIWjw8wv++1auyrDaC/207qOMe
X-Gm-Gg: AZFdTZdaPxd+uiEVItroJMgVgEyg+G5lx/CicbPXY4zpxzAqZumBZ6ylvs/8ZLnt0Pp
	assRm1pOvk9vyJZfgWNV9EJwAadCRW5Sw24xo7deybDey1QwcRfkVWXM1wk2lC+eFBBtINvBnR4
	3BZV1GKJ41mkpyLR/iBdrm7Z8o8eHI7vRJUiYLFKxxzOUQYqqPM9HM0aODo30n0x0hprx63nBxQ
	shX7wuf1Qyu5I+bdcxKkiFmO17YNLgmseoWGtELpbdm75gED7dG3mZvAl9nLlaO6mQfqiHX+vfc
	XLL+Rm8QrHS9nDlPcgMIlFkhA2bEedFSGoMx3sgw0L3y9npsAXZ4TFHc5+YC2d7dygdUffc9dov
	iHDvazNpafBCyn63zF7PXAH3wOIrDERasR/7dibMJ5b0us64E1liXkc0Tq24KF5oW477EPKydDw
	40eRZ46R2OA9Srvrr5AI0GdjN2xp4D3OOt5NmUaG+A+rbzETdOCQF3OkZ7z+miOiCbMW5sWHuPN
	8PP1kEW0qmueW4NjPmuPfR6JBRIu9ikVDHILGk/iVVz+yCwfLRpEKsDI7WdurYEhJP3T0oS8BnX
	Hk/eh2eSipPj5ORtqkyMR6nQor3dJTIDj+0Ez7PhXgVLDojET+0Zb+c4dJ+/t17g+jr55SBnAUd
	9iCR3nxi4svlkoMHvGmLOzXe8YdD0UNoQ63s=
X-Received: by 2002:a05:6a00:2d87:b0:8e2:80ca:5330 with SMTP id d2e1a72fcca58-8e280ca5516mr3811675b3a.5.1796703469809;
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Received: from localhost ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8e1c8744120sm2672773b3a.28.2026.12.07.20.17.48
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 20:17:49 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Tue, 08 Dec 2026 04:17:48 +0000
Message-Id: <DNF282SFLR8W.3LOU8D4BED8TG@gmail.com>
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Andrew Morton"
 <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>,
 "Daniel Gomez" <da.gomez@kernel.org>, "Eduard Zingerman"
 <eddyz87@gmail.com>, "Emil Tsalapatis" <emil@etsalapatis.com>, "Ihor
 Solodrai" <ihor.solodrai@linux.dev>, "Jiri Olsa" <jolsa@kernel.org>,
 "Jonathan Corbet" <corbet@lwn.net>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin KaFai
 Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>,
 "Nicolas Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>,
 "Randy Dunlap" <rdunlap@infradead.org>, "Sami Tolvanen"
 <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah Khan"
 <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong Song"
 <yonghong.song@linux.dev>
Subject: Re: [PATCH bpf-next 0/6] Include all global vars in vmlinux &
 module BTF
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, <bpf@vger.kernel.org>,
 <linux-arch@vger.kernel.org>, <linux-debuggers@vger.kernel.org>,
 <linux-doc@vger.kernel.org>, <linux-kbuild@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <linux-kselftest@vger.kernel.org>,
 <linux-modules@vger.kernel.org>
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Mon, Dec 07, 2026 at 05:03 PM Stephen Brennan <stephen.s.brennan@oracle.com> wrote:
> Since this extra BTF data is not expected to be frequently used, we need
> a way to have it enabled without costing much system memory. We use the
> same tristate approach as was introduced for BTF inline call site info:
> a new "vmlinux.global" sysfs file is created. The data itself can be
> built-in, or built as a module which is loaded on demand.

Let's put the VARs into .BTF.inline instead.
vmlinux.inline is loaded on demand already.
Then no need for the 2nd tristate, ko, ELF section and sysfs file.
The kernel code doesn't change, and the next kind of debug info can go
there too.

Also drop DATASECs. kallsyms has the addresses.
Without the offsets there is nothing to dedup, nothing overlaps, and
kallsyms can stay where it is.

The cost: a debugger that needs only the VARs loads 11.6 MiB more.
The name .inline doesn't fit then. It's new in 7.4, so it can still be
renamed. The diff doesn't do that.

It replaces the whole series:

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index 1d35a99..caad9e7 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -430,7 +430,7 @@ config DEBUG_INFO_BTF_MODULES
 	  Generate compact split BTF type information for kernel modules.
 
 config DEBUG_INFO_BTF_INLINE
-	tristate "Provide information about inline sites in BTF"
+	tristate "Provide information about inline sites and variables in BTF"
 	default n
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
@@ -439,7 +439,7 @@ config DEBUG_INFO_BTF_INLINE
 	  These sections contain split BTF relative to the kernel or module BTF
 	  and are made available in /sys/kernel/btf with a ".inline" suffix.
 	  The information describes inline locations and how to retrieve their
-	  associated parameters.
+	  associated parameters. It also has the types of global variables.
 
 config MODULE_ALLOW_BTF_MISMATCH
 	bool "Allow loading modules with non-matching BTF type info"
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 8cd8c88..7c2513a 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -24,7 +24,7 @@ pahole-flags-y						+= --lang_exclude=rust
 
 btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
 ifneq ($(btf-inline),)
-btf-inline-feat := inline
+btf-inline-feat := inline,global_var
 pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
 endif
 
diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d7..5f61d27 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -126,6 +126,9 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	for (i = start_id; i < type_cnt; i++) {
 		if (colors[i] != BTF_COLOR_LOC)
 			continue;
+		/* VARs are enough, kallsyms has the addresses */
+		if (btf_is_datasec(btf__type_by_id(src, i)))
+			continue;
 		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
 			goto out;
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301..1ea5671 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -1787,7 +1787,12 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
 	case BTF_KIND_LOC_PARAM:
 	case BTF_KIND_LOC_PROTO:
 	case BTF_KIND_LOCSEC:
+	case BTF_KIND_VAR:
 		return false;
+	case BTF_KIND_DATASEC:
+		/* The verifier needs percpu variables only */
+		name = btf__name_by_offset(obj->btf, t->name_off);
+		return !strcmp(name, ".data..percpu");
 	default:
 		/*
 		 * Ordinary types stay in base btf even if only inline records use them.
@@ -1809,11 +1814,12 @@ static int color_btf(struct object *obj, __u8 *colors)
 	worklist = malloc((type_cnt - start_id ?: 1) * sizeof(*worklist));
 	if (!worklist)
 		return -ENOMEM;
-	/* First, mark all types reachable from LOC BTF entries. */
+	/* First, mark all types reachable from LOC BTF entries and variables. */
 	for (i = start_id; i < type_cnt; i++) {
 		const struct btf_type *t = btf__type_by_id(btf, i);
 
-		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t))
+		if (!btf_is_locsec(t) && !btf_is_loc_proto(t) && !btf_is_loc_param(t) &&
+		    !btf_is_var(t) && !btf_is_datasec(t))
 			continue;
 		btf_mark_reachable(btf, i, BTF_COLOR_LOC, colors, worklist);
 	}

pw-bot: cr
