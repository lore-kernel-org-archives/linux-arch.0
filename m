Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=209.85.160.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1796671706;
	b=rb/nI98l/d7yeM/+NLUCfRlUnjQnkNOUcouFEa8w7py3v2GkclhijA+yP9JLOJvrRBxZ
	 X1ptDlW01E+uGpImAY7VUiwVp/1s8L7WFibGYuzqYOrzSNtybaEDO5tcWgKlSrOAm3vIM
	 7t7hvX2SSbIiawCkQ25Xx56whBezWDZ3zJ+NmBa5JkQ+2+t80gyO0kTyp6KNZ4l6kZHvK
	 K+jzn9w6hntETgQ76v5X10Y+9qHiW9HqDPT6nC0BbPH7nAdLRAo3rxbo8NaidwZAyz7Eg
	 d6s7ou5J5layshS2r3ZP2ybW1cwPzpdPnk8CmJJo5uE75w/gP93KacSLU03yk8gWRaw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796671706;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
	b=4BvF4mBYH/Ls20qALhUBRNBq1LWVbLOSGAqE9Fx1MUcsLETGl25EymACaW2m+fHpYo0d
	 Gr7Hk0XNxCQ2Op4k/rt97ba2ymfPb+n1waguWGGQtXYyLVus91IBdOOodgnwNgm8zs67Q
	 Ro8E7lYnptpzaN23TP3pOlqVs2rNWk6z5Uuaoc8XC8zgrVPc+zUPqVfijg3WFeHw5+z0K
	 D4zYDAvgH/2FST0w8HydfRn8YqZDB3Mg82oORTKQ69pOuFREskOqNPSuZIJJTDcqeQjK5
	 XPRMj+c46M9QmrMhjzXwYSnAMHAlJDlguuUqqPgOp17ukJ4jeoPyg7DTS40xqArSCcg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="m5vdB/BS";
	arc=fail smtp.remote-ip=209.85.160.170
Received: from mail-qt1-f170.google.com (mail-qt1-f170.google.com [209.85.160.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 449F2606A31D
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 19:28:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 449F2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=m5vdB/BS
Received: by mail-qt1-f170.google.com with SMTP id d75a77b69052e-54492d8a988so40491cf.0
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 11:28:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796671705; cv=none;
        d=google.com; s=arc-20260327;
        b=HUeMfxSWa+/lzdxQh5ehxA7AbDbv08P7EJoAYVcVatrsK8INWkcuI21qr1rEEmXRj+
         +DLRnRdutZEkfRD43fND/4hRAPCA+FuRHBeMohF6Pw+ecHRXOEsFs99tpu5Dvqks1dqv
         1zomjT7VcfXm8C5Uud0n5fQKYJR2lPhVzKP5R5S5HztbKjcBdK3Zavn5U3CakapkoEOY
         b/AyPrWCt4XwmCu5NbIEXUAhvQWYWJzDzaD1WMhXlgfV8uqVgYC/fLCfwRy2tBYRlHbr
         /f5YAQmsPANeFaApQPKehpqUZXoeN69r+17tajKcK1Jzb+hza0YJt2r5cAivOH135tF2
         oAVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        fh=1bcM5ygB2DsWbXntarCx9ET9k4kgNw/JVaN6wt71Acc=;
        b=PiaGp4JG7EkLuy3yqkNnL373hU+URuxahKoX4F1PG1BkhbfW1j5p09q4GYzED3tV2I
         abKer7xDTjB3DQ5f5R8WIVMeg5eHRj/PLSiXtiUjj1KsWVqDV0T8f/TS8ApF8xF54+h5
         JKA0O1SddkKaPu1vdCZ+6nIAI5PHzT76zCM3AwKXNM5y6TbAUqPFyeyVa1eRMEp+Vdsq
         aqrrceiJUpfGWet1oPhzAsto1dTjTQ5bMgtwHsPFuFxbJRaQxQs5M91FjZDbLNeUZnmR
         RP67fGMnz78RTu6Osa1+tn7TfFwXeiuxNvOvF8qkZ6giS1GJE/ZVRBzOb4juJ4c5PuJX
         GJlg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796671705; x=1797276505; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=m5vdB/BS2S/K0FWEK+PxIOfllhFDHrgJ+uPQ/kzOUB499QZXzFfm2dlHfRTOto9JP0
         f4KWTZn5eo+4saogjBkBDrBB+39pQ/KX4wfUUp0d537yXQVgCQDtyiJ02BLUR9dhYGTI
         Yn8CNZ7Ye7oTTRxS6Ppz6cfSRWJgqZ9PIq8oTGtL/qtfqFLAapIeVeH0qJ+6Pw/j6PC6
         jYbxHOrKgMfXY6NJsqS9zLi/jzVzMvFnypvlt2W+4fxIYVSIAYWghS39ZjJpUrP0Pzii
         sSAfHw9NsYOIFvuBjJ6KQm6ACjeXdLed2QYqbOEEy1JNYi+Lqusb/hp/BVkdgK8tPtZD
         pJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796671705; x=1797276505;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=reCm4BbcpAsjjVgBUeiHAdk1tj3+cnkp0I9XXhwRcgk=;
        b=mSdg0wcuyg9DSm+OqQHc94YD0NoK55TnAGF0QYoIt0Rrn2nKRzfPBqw1Ol/XKuh+Xp
         Wob1AcccmsfKFC7aJOAMbTGWCCOOKTp9KgxWyQ9n7eXyxp5bEvK7cmXJ7CEEG1GB2xoI
         T9pbuvwuxDm9vBYwHk2eP10mUsy6OZnNE3v9rnCWIpiThpq9ktcvUn3DPgOIR6T0wuKL
         kNmvyqM+C/pQurnrLJ8qFd/+oEGYY1dKLaiANmES6yx8hnuKd/MwK+n2PRNgeP1QPPKl
         gcIzC2UD+WGSa5GpmR+2ta3Q7ig95PdogGRD4KwveiFVB54Yo2yVfeqIeTz93XflFtVn
         AmLg==
X-Forwarded-Encrypted: i=1; AL+hErH0aQgAnbjIC/n83PAOk7H15AYZSu8GDjLxRDOSt2Yf34cCZq+8eKsbX9J7fefIn8bd6BU8j/gscCzZ@vger.kernel.org
X-Gm-Message-State: APuU4Z/hdbvLlPo2fLML4uuNb+ZPSJUnZ0SGajRqYzjaMVdCzl0iv2lF
	pVaCblFBypxve/ygF5oqgZkREtw9t3cemT5GNSAbjuPA0VRzjD2pkUJVcEi7fF+6EMwAV6BIqO7
	scyB/vlMY0KxWiiB+HynPaexPxlIWbFVUSUzmUbwe
X-Gm-Gg: AZFdTZc5FN+E68KsJQ9Td75KOkxEVfp7Gvj+GmFZFvR3HoOuibg1zlbvst6VgANH3It
	7jiZXpZUlSViXOvJYwpXVX9O1Z2/hb6WG92cI06gY+wsL/pzhAYzhUZWUitGCftWeDt9LD2q+Al
	3FMDm0iJGYsWoJOfkgdgFN1T9Cocbt7zKReHr+fsAefBOE7s10aJjPvhQZ3aCDqgFeS+U6Jzbfc
	uwFf/Yby/RYmaAAQjJ31vUUTuXGlhNLKjK7IL5LlCjSc83m8QJOk0Q/4xFZWshHztizTbA28993
	dipdgHA9t79BS3II0Kj1nZflCbz5dOP1RdAmdEpIiW4hPrg7G7sh+rK8AUiGdK/fmx1Lg9QncLb
	kmnz1VQdl6iriDzYrh7sF73xx+B8Aiw6XAM/vmd7ZPgnXHRdIo7Nqg05wKvksMPxmpfI=
X-Received: by 2002:a05:622a:2296:b0:55e:36d6:d6b9 with SMTP id
 d75a77b69052e-55e68483cd7mr1143231cf.19.1796671704616; Mon, 07 Dec 2026
 11:28:24 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261125061523.1540234-1-irogers@google.com> <20261125061523.1540234-4-irogers@google.com>
 <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
In-Reply-To: <b3e99b3a-7dd6-4e3a-97a8-3011a5f52569@linux.ibm.com>
From: Ian Rogers <irogers@google.com>
Date: Mon, 7 Dec 2026 11:28:13 -0800
X-Gm-Features: Aa3M54qddSI3Xt718PDgz5ff_qhDTmeIoBJFm-jUIim0sqbhphadTqwTe37zHEo
Message-ID: <CAP-5=fW=j3dchKMc3bC80FzKseLsLsTWKVJNXP3WkeXHdySyKg@mail.gmail.com>
Subject: Re: [RFC PATCH v2 03/30] unwind_user: Support Minimal DWARF CFI
 user-space unwinding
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

On Fri, Nov 27, 2026 at 7:45 AM Jens Remus <jremus@linux.ibm.com> wrote:
>
> > + * @use_fp: True if the CFA base register is FP rather than SP.
> > + * @cfa_indirect: True if the computed CFA address must be dereferenced once in
> > + *                user memory (DRAP or signal trampoline frame).
> > + * @sp_from_cfa: True if saved SP is located at *(cfa + @sp_off) (e.g. vdso32
> > + *               sigreturn frame where CFA points at sigcontext).
> > + * @fp_from_fp: True if saved FP is located at *(state->fp + @fp_off).
> > + * @fp_from_sp: True if saved FP is located at *(old_sp + @fp_off).
> > + * @ra_from_sp: True if saved RA is located at *(old_sp + @ra_off).
> > + * @ra_from_reg: True if RA is still in @state->ra rather than on the stack.
>
> This flag soup is confusing.  For s390 support I would need to add the
> following to support DW_CFA_register, which would make it even worse:
>
>  * @sp_reg: DWARF register number containing the saved SP when if @sp_from_reg
>             is true.
>  * @fp_reg: DWARF register number containing the saved FP when if @fp_from_reg
>             is true.
>  * @ra_reg: DWARF register number containing the saved RA when if @ra_from_reg
>             is true.
>  * @sp_from_reg: True if saved SP is located in @sp_reg.
>  * @fp_from_reg: True if saved FP is located in @fp_reg.
>  * @ra_from_reg: True if saved RA is located in @ra_reg.
>
> Wouldn't it be preferable to use something more similar to struct
> dwarf_cfi_row?
>
>   cfa_rule: UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER
>   cfa_reg
>   cfa_off
>
>   {sp|fp|ra}_rule: SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
>                    REGISTER, UNDEFINED
>   {sp|fp|ra}_reg
>   {sp|fp|ra}_off

Completely agreed -- replacing the boolean flags with explicit rule
enums made both struct unwind_user_frame and kernel/unwind/user.c much
cleaner and easier to follow.

In RFC v3, struct unwind_user_frame now uses enum unwind_user_cfa_rule
(UNDEFINED, SP, FP, SP_INDIRECT, FP_INDIRECT, REGISTER) and enum
unwind_user_reg_rule (SAME, OFFSET, SP_OFFSET, FP_OFFSET, VAL_OFFSET,
REGISTER, UNDEFINED) with {cfa,sp,fp,ra}_reg and {cfa,sp,fp,ra}_off,
directly mirroring struct dwarf_cfi_row. I also updated the
ARCH_INIT_USER_FP_FRAME() definitions across x86, arm64, and riscv, and
updated the @cfa_off kernel-doc comment as you suggested.

Thanks,
Ian
