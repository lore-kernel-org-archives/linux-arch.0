Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671871;
	b=v18ZQUtFplfv/kOXkLhIe38VHKjKp+sDqGYqknLiU6gJTvyCIa0fff5TVz3RHYPvFt/O
	 SbKrd9Bv9W9edun25STfEQ6fG2gzhVM9eBlDQyfmJaE7UZVy4Zl85yfuFDkQTThPaPPvD
	 VIgpN6Aqm+VjAVndxIgO84wLwUgxGvDt7r9d8MLaxbiVS1DT7YLCivcwZUdZy7e3Q229d
	 a9cSdJVcUZ0UGyPiKIl/WdqtYiQqUfS+yA+UMz+GuOGl3c/sp1FaSBpD3rwpQ+20InwpK
	 pbRzbzjOQQzXuws77RBdHBCmFgTw3W9LNGmj5B68d4PAcwu/x7DN4pOlv41IdL4EKvA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671871;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
	b=FvMqmZOl67ZPmgf72rKFcAdr37qayBcoOgXGdNo+vYQhNyG+1eJ7+HAfThpSBXObKDTv
	 GZjffSyJ5dioxV/2UXvTSr+xls8L4sgVMfjfjGoHvupSKRRWNuj13BfNjEyp49aOs8zgz
	 ycEZkv0ZdwWVuR+wXZW5clm+E8F7zyOG2lGj5smKfaWK5DsZFbgkCRxX3Aw586py8oxUn
	 51xQccaVhPjLHQKhsXNimdj6DxpOqVHttQX6zKn59MWK+yCT0okkDN+XN5pR2TTZ3+SYG
	 3GNZLjz/yHs1WqOqMQmUTGaWado7u7qKS8AFXek12A/1uM8vUOb8lC/cVoitjWdpGbQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DECF5606A31C
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 19:31:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DECF5606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=ONomxHEW
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-55be673e029so41961cf.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 11:31:10 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671870; cv=none;
        d=google.com; s=arc-20260327;
        b=i3YXTMlJiBVmMqPsRB3gNpL6JlxTOCUQ6eQWLXBe4M0ArS2TT+PXKj6/L63jqA5keF
         7Lu0Dh45tqjhzodmSi6Ww5yN/rHMNVSbHMHUF+58vs9Nfjg4DGbFd+XObvmQWLGG9at9
         FFdw+cdFmlFjLW1WmGu1u5/Swy5IO7x4nuC/HWi6mKdzTjCZC2Fphf9i49BOMpfRkjWr
         1O6CtHc68gnMrVEQDLhuGqSSdTH6KIdqg07UO12n9297PgC7O4Ulx//+rPYzyfAwu69A
         lbsuh5/gjVvempziA1TnsyIj+VjXZsFCtStpKwkPEvrLUxlBoJAdw71W6YrwDce+N33u
         7gsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        fh=pBVL0TMtBjCq/tzjmZg0PT5ju1J3Lw/ellAk1t2w0hA=;
        b=shflfAcNurq/7BgloL3AOaYm8ciVPL02xqJVlI1LnFskJ8+C7g9FBzBz5DyZqy3XyC
         dgLHp8Ft2JxBLFhysHMPtamA5JfZmZrbqpNt7ekgbfYyxTmXyDCV3JiRrRamlo3mQ6xK
         kXYLtlmryPJCcQOKcd6uIW3n1PdCD1qlGRLuJoaFwVO6Ht6yrLyDGW/pwA7Fc9gyYUFV
         ST/8wUCcE830DofC/CwP5OLIS5UwfWyjLo0bBb9fb2hjLASbYpEfFm2v7oepxUBxC+sp
         MIgPziY0v8ue50VKGkue3yrBKA2Y5FO95xmwxvgNnpjpHcW5YsHPjQ7DlGsHpEcWWH4X
         bKfA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671870; x=1797276670; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=ONomxHEWgBbbP96n5WIbrwDVEY2pRmkoiupVrqvyALuQKL+AHTsuu/7HVJZK6Zvf1D
         ZBCCl2Mns/2ES9MYm0rCyXet+SeaIYLdq+Zdn/jlTK0bL2NYig2G5Lvobyj/9hG7uQcC
         XXL3/GrLYOF/45EJXzLYHOnugxKzNb7bPSENtBkTEHQt86xamBptRSB6ACRQ3Y2lDrDj
         HKRgVdAH9zYE8xWzjMf/FesJoJW4eiaLAzqm5gwHhKbxM56y3j5ZK5W9kAwxouBh8se2
         x4Z+DbmeKe4uTqkYLaJMO6BxiidtSw3MeVlrKWuW+JnoWG8nFfXU4TQom+ZHa+x9pzd6
         09yQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671870; x=1797276670;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3uDTysefO4FZdttGRcQGNKrxAKaP39FW2ypLbafXFRQ=;
        b=zrpENJUgEO/0iyreQ76LCFBHYapkqdERDn1fNskWVRW7EmcbxW6dbV224GkuBo7yHo
         yVBtqU5PkAVUxuwKwqbSygJbTI2JWYcqmLwlk7O4RhOXQcyiqInxnVpnDSNrqKYB6jcG
         SRfoXt7xOQ+KcvVILGyeUgihof+Bly7UX1r71XFpEpVNqIc3jfNU3/we3F2PeVOVPSHP
         f1c1NMkIMkmJQwam0kOmYGfSw1Cu2ARel1718GDKTwOczz7RPedtyOuyg2tcQeTPD+SN
         lOwVyZXuwZH9goz1hpRHpCGPdRapGzAyagVXlxRYw2nAOoKUCiIuVMB/Pc6pNXjLcTIK
         5wDg==
X-Forwarded-Encrypted: i=1; AL+hErEj7KfYysR0gzWaKPX4WhtmcXXvW+wsbWdFst3/he/BJ1f6mz0qswRHSHnrh5SmTuLpbxvyuFTNsn3C@vger.kernel.org
X-Gm-Message-State: APuU4Z/GxeNqmXvj6sIhj0Pfq9q/3cNUpJLD6gMolm6p4t5fa8FBa/50
	f014Ma8FuqmDJo3kKK/5XbB4Sqca/ACPm8vuzjhk6mxbKg5GbTSGJRa2GYrS9G87II2tGrf6mui
	+QzHo9V5mYeofDHy4F2Z1SbpgTIY6uVvQrKiYxlIO
X-Gm-Gg: AZFdTZc9BO83qm+5KezFhF3dA8wcPgTluu5othhrTJjOLKbYY210WwDdYTeEf1mMUD1
	pQcOaB2JhDzZUPzY4CcddcAnsY40tSPUdZcnNF006BXHVus8QH6uKNZA4yh0p9Ai2XobtbQ5Pf8
	1aun4ZFjcwQFYMChsm+KiQzpNaUbFSDhV1CprAr6QTGjZuvZKDN9p/RbLmSOdSh1pMG8UZ2V9St
	FP2mZY/fVtENrddStAXBD2CekW5wBGQA6jYJSB5DYyazMa/o3gYmCr2rdp3s2lKBcYZZqFadCek
	dPe6KpI8KjX0VJ21jP8/FUvUCvMeoneBJp7usAksmaXijB8gMUAJU9oiN0u8TOg034wvIC3Q0pd
	TsjWjW5TJCIs8WKbZ25W4ETDEKC8+B/qzVCnJd1ovIQUAtxl0K6UWbsJ12Yc6+p3dn7I=
X-Received: by 2002:a05:622a:228a:b0:55e:36e8:b804 with SMTP id
 d75a77b69052e-55e684967e3mr972951cf.21.1796671869369; Mon, 07 Dec 2026
 11:31:09 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-13-irogers@google.com>
 <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
In-Reply-To: <a07554af-f6df-4a7f-a656-d01b8bc6ab6a@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:30:56 -0800
X-Gm-Features: Aa3M54oiid4ObWsFgWQoeJVMnFdShuU3NwdSZHiJrJXvzTFxbw2Re707CP1dkAo
Message-ID: <CAP-5=fX7JTcMOo2pxVzdzQvj9SDoRdmnCkn1=8QO4GLCGL0R-w@mail.gmail.com>
Subject: Re: [RFC PATCH v2 12/30] x86/unwind: Add Minimal DWARF CFI kernel unwinder
To: Jens Remus <jremus@linux.ibm.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, jpoimboe@kernel.org, rostedt@goodmis.org, 
	peterz@infradead.org, mingo@redhat.com, tglx@kernel.org, bp@alien8.de, 
	dave.hansen@linux.intel.com, x86@kernel.org, catalin.marinas@arm.com, 
	will@kernel.org, mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, 
	pjw@kernel.org, palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, acme@kernel.org, namhyung@kernel.org, 
	linux-perf-users@vger.kernel.org, mhiramat@kernel.org, ast@kernel.org, 
	daniel@iogearbox.net, andrii@kernel.org, bpf@vger.kernel.org, 
	nathan@kernel.org, llvm@lists.linux.dev, nsc@kernel.org, 
	linux-kbuild@vger.kernel.org, ojeda@kernel.org, 
	rust-for-linux@vger.kernel.org, ardb@kernel.org, linux-efi@vger.kernel.org, 
	maz@kernel.org, oupton@kernel.org, kvmarm@lists.linux.dev, shuah@kernel.org, 
	linux-kselftest@vger.kernel.org, indu.bhagat@oracle.com, wnliu@google.com, 
	dylanbhatch@google.com
Content-Type: text/plain; charset="UTF-8"

On Fri, Nov 27, 2026 at 7:43 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > +   if (row.ra_rule == DWARF_CFI_RULE_UNDEFINED)
> > +           goto the_end;
> > +
> > +   if (row.ra_rule != DWARF_CFI_RULE_OFFSET)
> > +           goto err;
>
> Good: For RA rule only OFFSET is supported.  SP and FP rules may need
> checking (see below).
> ...
> > +   if (row.fp_rule == DWARF_CFI_RULE_OFFSET) {
> > +           if (!deref_stack_reg(state, cfa + row.fp_off, &state->bp))
> > +                   goto err;
> > +   } else if (row.fp_rule == DWARF_CFI_RULE_FP_OFFSET) {
> > +           if (!deref_stack_reg(state, state->bp + row.fp_off, &state->bp))
> > +                   goto err;
> > +   }
>
> IIUC any other FP rule falls through and is implicitly handled as SAME.
> Furthermore row.sp_rule is not checked anywhere, so that any SP rule is
> explicitly handled as SP = CFA.  The implementations for the other archs
> are similar.  Maybe I am missing something.

Good catch -- you're right, implicitly falling through on unhandled
sp_rule / fp_rule values (especially once VAL_OFFSET and REGISTER are
supported) would silently mis-unwind instead of returning an error.

Following Peter's feedback on x86-64 kernel CFI unwinding, the kernel
unwinder patches are deferred from RFC v3 (keeping v3 focused on
user-space unwind_user). In the user-space unwinder
(kernel/unwind/user.c and user_cfi.c), all CFA, SP, FP, and RA rules are
now handled via explicit switch statements with default error returns
and a clear comment for DWARF_CFI_RULE_UNDEFINED terminating the walk.

Thanks,
Ian
