Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796671596;
	b=sB4V4li9RmWxJMYxAeVSvntnoeETXiFqH0gYzqG4pZkfq/7YbHdzcSsAQf0KsG50tpOW
	 mxmpEZhcnaOBDcNHAkCRxXlvMj+qezhGdtame5qGM9El45Un++QnJZY5bWsuRBOpZW1/3
	 stk/NAEXu5obNzceEBhzL27d0OdeaCbswX1vewe7U9Eyzq74z0j4bBxkoKrFEESuE+jmn
	 C9pWPmmLBuA5G0Dr31jHAzsS1oUzgrYO8eyLwl2tBryf+BSBGvbIH9RhSp4T5vIMkWa3v
	 0/S0unpEw8DconudTDLi2M+Lb2DUTXP74rZZzJaxftzjopp3ZT3rDcMIdA3Zx2dcjlQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671596;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
	b=edwJAOoaa5ambd52TBdnptW6FYgEo1icz/wvwn1DWC+gNCJ2qVit9BqXG/dCnQyFWuMO
	 nyvDei7sa3kPg2Mv6jsYNHhU0xwYOKk8i2viU7Z/cpagJzfEWr221vmPPHDGtxkyUQWL3
	 vtcXcQAMvAfTADoj+WiFbe+srES+VcPpeMa9O0RZsW+otx6xmpMllHow/nUG7bhgKq66n
	 gKyEjalNHs6+8KPt9pyFcjfIcYdXCIKrrU0je5egXWQJjajam5ZU/pIXi4pF7Rv7HMkCf
	 VOa4kdrFMD4nBRKv4p4aMeu1GqrIb/k/iL2RBV4TrSMTtqGaFPIJYdridvjY2NHKyog==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 098CC606A32F
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 19:26:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 098CC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=gYKOpguT
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-55be673e029so39701cf.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 11:26:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671595; cv=none;
        d=google.com; s=arc-20260327;
        b=EjKgBsJLxfW1xYBzijSEhe4oX/L3PPOPjNV5lYc334IRl2OlGuXbkqV2u4ayoU1jS3
         5eMHxxLelmeazFapwHIUAANGgFcZg3BMCAU39w/KeshBfuB1nnIpjKPfuM1NgPgR+tqw
         4PsbLoK7Wot4MYweeA6ML0H38HPPIUjkWiNY3cSIRRMfcQatch92xDfeVMm6XofAN2Ex
         +SGuK6Kn+odrYInX5mCcQL1wfWEKKqrwQP3LFWBbCFqC4KwY4jObH9/ijif7N2XXKzAS
         Fd7UAKFaQ+MRcGq7TBvV+jYbiUA48pTW7CbRjdBrZiqP3MlPHcZzUdviQa9iWnWnVroS
         7uLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        fh=n+QPxoaQwiQrn8fs+VUgR9nn3mWkvx63SRvchKb5sCA=;
        b=BbMlcOWzIDdoHWd/5znY7mDc23+3SiRTJM+gkFX9E/6hnF5TTjdKZXCu0jsNe1BlLn
         hN4CXWQZh3+7rMsVi/Y/kj3yKGnna7ry3hSpbZXSow6dl22NW7ppRy3RQ4EPhqslvdyL
         hSbXQ1vwvj8v96HCx2FxPB/p7tFaQOumbAt0mLkKboE2xFDSCzjVpxQ3O+6mOkFV+m7n
         dNXJ1t6rQUfWbTm072d+hMmUuf2yGkc/d5gdXn9TQB3AFjFHyt8Q5zNM7fkulAnkRZiR
         wNl5gAeMA5STyO47JZW1LSfPZyN77V9UtBHX9EZHNmCoBzGWgQqBYfysP65uTbywbFX+
         bflw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671595; x=1797276395; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=gYKOpguTZhpHlnzp51/DKhMC/mihc0elfdG1D4oIeoQdRxDoVIOrAEI9+bLCmIgAWS
         dhLGpxmO5eyP0BObYfNYCqnqevIlupl9m+1Equ1c470tV2AD5HoF1Aqz6Ts/EM06kIk9
         tBQA2KcLgfh2Yro9Z5jBtfCs/D3WUDZq48RAObDbwwIROabxBxqyeyxZ0z3zf+RXIYZ/
         QixdygSorqHvoa5tLwx5M7AScfxJcWegcb24aZdftxWBcHjvn5+0mtNOe/wccSRKMZBN
         ZQG4FOhikZgYikTsLJvulUaw66DF8+7v6OzrhkyGsu9JBAZNuPV4k7iSQ9a0YSizlo0B
         ULag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671595; x=1797276395;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=L6SwYpRIZoU5SdYmm+BDQLS4aobVIC/VUva1hEF2AkU=;
        b=jB7o4BNV+mdi1/KIADENq3NaFU/hF2MwAX25kn8+fvtx1zWCTnzk3kx0V50/6y16hw
         eT9I4Bzfp6ujWT+rLTpvobhStueE6eN+DC+2/h6We6HQ0AP7htSzVkIVZFl+DBqWrrjy
         RDM9PiRv5XeG1IlrFDOPt7pqNO5ZNKDWwuIfs9oPQXWNeLEnBu3rzf/kTTBn3mZEZiAP
         TRkAy3cNlUHx73tAYrVOHE4qCn6Tg5xEXx0w2EAX2R+Wf0BIk2i8vmHb0YGew/BlYne9
         IXXAQduCNJkD5tYgLKyrsgUP/pqw7k/NymO9wzTp8M0NDEvjH5UwVhNnQrH3OFInDlxp
         J0cg==
X-Forwarded-Encrypted: i=1; AL+hErFiq9UpqW7EcxaKg4zrl3UyAj6LBsZvFwtr27S0sWrEn2znO+jvTF4n1kJBHMHV5xdFDc98uKlY8ScY@vger.kernel.org
X-Gm-Message-State: APuU4Z+z2ac9U0LCMApFwQf6zsWy7c8g45ELQFlc8m+7mch+UZo9efPz
	+p/tiPJP3XMcOPe2T6kIpMDwTcJ8OC6ZH4wpU0McA7QN3HCDE2FBYhiuo4PgTU5OhMNUej4vhZi
	4dr9jRuuFgoomcVPaQaSiCE+BP+iLTpfB7NgTPyFM
X-Gm-Gg: AZFdTZf8cOArFaa5wFTJqxB+TZmuyuBKSUwyf7Z/H05VfE9ub6zahiV2vIOfhfTdKfS
	gH4/jfUKMm9QWBKbaY/i5XYFHUiF6Q+g8jfXJZq1bbIYviNISqldK76gnRaYm92dCfoN9RiAa0G
	1YlbPOvhx8v1ReLIUnlY4vRkrA2qwsivGSed1162CGtaINV3m26wJp/f8fYW5aurnBpr+p4JDA4
	t55yu2L1p/W8J4tK0hdfZ4U3V3/6lgPci1fmnVD88BDmkoC+FJc5bvT3t/EPbs2BKs4RGAGXJmJ
	ylfeyi2F6aJ16BNWOO71LtR05l2lU+CtVyryjuBXqAQ8pzT2vZHjW/AhVCWtNr3R+ltNgxTjyPm
	cjcBhxQjy2Gi1eFFDniZAXlYzLe9ewPAQX3VxSfA9D1Wdo6GdBJOK2Al8ePIMEccLCi8=
X-Received: by 2002:a05:622a:5e19:b0:536:97c0:dcd0 with SMTP id
 d75a77b69052e-55e6838c429mr1240021cf.4.1796671594322; Mon, 07 Dec 2026
 11:26:34 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-2-irogers@google.com>
 <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
In-Reply-To: <a98fab70-48fa-4640-88d2-a7a08f523128@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:26:21 -0800
X-Gm-Features: Aa3M54pdSn1ACXqhMPZocD5LYCVsCwdKA7URQeB_jiDwlVn9sm56fs8g-vdaeU4
Message-ID: <CAP-5=fWx_4cfutuGh9Ld0Ysz4DOjL24YG7Z7HAbcuWf1F6vF5Q@mail.gmail.com>
Subject: Re: [RFC PATCH v2 01/30] unwind: Add Minimal DWARF CFI bytecode interpreter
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

On Fri, Nov 27, 2026 at 7:37 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> Hello Ian,
>
> great work, I like it!  I am working on adding s390 support on top of
> your series.  Some early feedback.

Hi Jens,

Thanks very much for reviewing and working on s390 support! I've
incorporated all of these suggestions directly into RFC v3 so s390 can
layer cleanly on top:

> For s390 support I plan to add the following:
>
> For the implicit DW_CFA_val_offset(SP, -160) rule, as the CFA is defined
> as SP at call site + 160:
>
>  * @DWARF_CFI_RULE_VAL_OFFSET: Value is CFA + off; only used for SP.
>
> For DW_CFA_register (mostly used in lead functions to save FP and RA as
> well as SP):
>
>  * @DWARF_CFI_RULE_REG[ISTER]: Saved in another register.

Done in v3: added DWARF_CFI_RULE_VAL_OFFSET and DWARF_CFI_RULE_REGISTER
to enum dwarf_cfi_rule, implemented DW_CFA_val_offset /
DW_CFA_val_offset_sf (for sp_reg) and DW_CFA_register (for sp/fp/ra) in
kernel/unwind/dwarf_cfi.c, and added KUnit coverage for s390-style
sp_off = -160, DW_CFA_val_offset, and DW_CFA_register.

> For s390 support I plan to add:
>
>  * @sp_off: Initial SP offset from the CFA unless a CIE instruction says
>  *          otherwise, caller SP = CFA + @sp_off.
>  *          0 on most ABIs; -160 on s390, where CFA = caller SP + 160.
>
> That would be used in dwarf_cfi_parse_cie() to initialize the SP rule
> and offset.

Added s32 sp_off to struct dwarf_cfi_arch and initialized SP to
DWARF_CFI_RULE_VAL_OFFSET with arch->sp_off in dwarf_cfi_parse_cie()
when arch->sp_off != 0.

> > + * @cfa_off: Byte offset added to the CFA base register before or as the CFA.
>
> As a non-native speaker I have a hard time to understand that comment.
> Wouldn't the following suffice?
>
>  * @cfa_off: Byte offset added to the CFA base register.

Agreed, simplified to that exact wording.

> > + * @cfa_base: CFA computation mode (&enum dwarf_cfi_base).
>
> What about renaming to cfa_rule?  That would nicely align with the
> {sp|fp|ra}_rule and *_reg.

Renamed enum dwarf_cfi_base -> enum dwarf_cfi_cfa_rule and cfa_base ->
cfa_rule throughout, and added sp_reg / fp_reg / ra_reg fields to
struct dwarf_cfi_row.

Also note that following Peter's feedback on x86-64 kernel unwinding,
RFC v3 is narrowed to the user-space unwind_user series (8 patches),
with the standalone verifier split into a separate companion series.

Thanks again,
Ian
