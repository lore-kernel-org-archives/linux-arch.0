Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796230463;
	b=A9f4cpnxopIiKZm8W4jBsfYrUGgLDriZ+DH/1AElr6J3UjUtH0MmJ2b0bLIG54kwP8a5
	 JagDGvnRPShyArq9A10mEKJThE9n2YPhTlQv+Q1qdvIB/4h174mBhVcCKetK/D4VB8y3N
	 Mfu/FYjpxKhwAgRAV4m0DznOhcWUETKr0G8G9tWo6v7Dn2XN4HqGnLgjh4k8hV3/D6VW2
	 zb7FWOQmXGGzGx1Igz22Ie5nLGoX8sn9oBHqGKBkXRNs0Hx+lO5vDYaK3Uk5s0NAwzgbd
	 JaAz/tsVJLokz41H0dxudAl92Fokj962saofLWwKlyuhSs7RCsHcZExjTsaG67xHK9Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796230463;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
	b=RFXAEyX6dtfN0SIsNMLBbskYpIh++EBF+62S0fI2unIutndC7SKgbhgSCSggyFkk488I
	 SD0WpoStPBpod9GexBePQgXXs3dn4kOCFQIMrCLkm1MD48oMwtOt1x1685UV3/C9bzn9p
	 6jyLzdgvExFj7Xaw2i8XYFEMH9XOTo0ikmqxyTf7EEr1HQlkSjg/NiNzxKMzOzPT6Z1rH
	 mvyEZzzRc0cDnKl2FnqEh7Mag0mFggiD/CY9J2D7fXj3OEdeEuO+uylXsf2PFQuEO+gGo
	 sIfmZM0bepA/xtCQNMhcVPoteGpj5taZaGCfG7psP2BRqgFJ1d8v4EXJy1eVULwA9IQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D21CE606A325
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 16:54:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D21CE606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Fh9PnY1a
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c4d2b741ed9so2125358666b.2
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 08:54:22 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796230461; cv=none;
        d=google.com; s=arc-20260327;
        b=nee/AFilZ2mIzYB5A4IgEpSnJdAI2QP4U0qdlnof56EF+rhOTOgoKNEfeaOwIeZ3eL
         3YZCLzrd/fnc8HKA+9/DwM6/H4nEcwlv+zd+epY9LQzS59KG7Hjo8H5e/5bqt8Q5dgwg
         /cJWosS2dUNAgYo5J2e+vDlU3C0wvECgm6LRlb1MMRuNC3NPkCrgPkfy1dRHl0CXqii2
         8eK/mEDiyjx+zyCE2RZM2Ve8Qp0s12kLdQu00GUzetp6r4i0uEulPZdrCetYgaBx0wnc
         VStbvMtIlX7qZWzkNpeZ63gkBmpzzdewwWNVyjC2CoMmvBKY6npIih0ME73654evy1lm
         +s3g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        fh=gTjC9rY5qut0jN7meLeCnQOLTpWTDIS4XRMR36rRgw8=;
        b=iaOLtn+H1rokX987xFAX0FuWiQf8NKSoBzQItGY78aWXJFCAhFidL8lRkCtJO+k+4S
         6rkB0puRpu9D2rpLR82SJWm1qdzUj3w66Vh3Wh5QOM6XxES6MXJ/Ha05/AthnzLtZAV2
         ZXu9HxNqa3PF9IbsmymDILocetp3zTwjaHG2ZyqZfx36CDPof0G0A7z28ik4Fr1ZBVMf
         9Iaq2lHWA4EWXizF8d9uacKIMzcE1jODZlRX+A9skMJ06o/SutDU7r00pk4HJph42G6E
         RSRrNmO4pPMUcUv6ybhjls4xLTxADTFCMAuh2H1iL170Oxc0VoavRi/f1uX8RQrkeB3x
         6bhQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796230461; x=1796835261; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=Fh9PnY1agGqTe7MCnQ2gLpY2lsXyBlmDbX8iZ5xiWhzD2YxpHQ+Gr1TWCjI18zUgcL
         ZiqhGqJn3U80lDl4S/3oz+3b1BvN3CoXGUlxYBG3qqSyhCC2l2biI5TuGCel5Dkcg+v2
         q6NKzFT9CzU3T7ytD64nKJh1HBY5d9tieb7Chn7uZDkItO2DByc5gDnrW5KkoQtVPTj4
         sc1kpk/0Hurn16cGjebmp1PpbIYuqZaYK2vJ7Lbedaaqk6ye8ToOAn2jlpRmuTigyQIE
         5UZcp5HXmmVNhmacMBHOE41BpEZCsLETFBexx28FmOgFmA45+jw7SU7RuTHO2T+TL1vx
         cllA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796230461; x=1796835261;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cBx3pVpWcr75/akZcf/siPAgYHBkVy1Ko/PPaFGxKsw=;
        b=btSSPjlh0xbwgqiTtEgmh/j/3w/d2c11bj//OIpzB0qnN/43dGKR4nuoR0id1/Zxmq
         RuNFoIET8HOwkXYXhFk4+zhl+Adq1HRlp+j9QkpM1fWRxZ0taHZ9BRxxkz6LZCXNt+hp
         BchilztGhhWJViCWEd0Zo4P6BWdjm9b31glmVWF5C75KuQ7BlU4UJPfLsFl6Hgfw5eZ9
         2FXUXtMLDGO8dJtiuxwyExJ+odwxdzPfKx6DNIwd3oFFvV/CFTc/cHECcXeIbVTFfuFg
         WuOJVtwXTXvxr8IxH64lZ9sB8PZswzRAz4e8C+pW1v1EUsFbU8M4nO6Yq6AQQ4gsrDwF
         FA+w==
X-Forwarded-Encrypted: i=1; AL+hErHJoo60C4QlGqEixgjKzO2Z7zaCM2pr+MSN44iK3o5/HUEuS4pyACr7w/rcIZFISq6HGcvrC7UFYPwh@vger.kernel.org
X-Gm-Message-State: APuU4Z+QYF7dYRGUdW/AuaBvUYPzFhL78bHQ6kq5zMAdoc/KYobviI7m
	yOsgeM+OGfC7C3Raf9CCTCRVNGpG4rMusVGVPeqER2679wiRL2FjhGs5Mhzs/XRKf5JUiiOVv18
	RYXZJ27x8zNt4D/rT4kaWD6DZq8Nl1i0hmN9KK53o
X-Gm-Gg: AZFdTZf+yM6qwhUKwuXqsCm3yFgmLFjmgHHKHeaNZVp0ixUbiPggb4HdM/aIQwL/HVg
	zGJDKYOV5JJKnFWmaZryNQsHzjGeCZ6rD2U0ZlaT7Tl7SRpMHm3mYhv691jEsFiryeDRvE2XDQV
	vtxmNC2hoxGuhetqodYHcoFHocdLOnVG4upk8QWP3B7bTxmlHe2DUqAa/5vCCEpPjS4qCMRYTCS
	+8YTVErwU/h+P8rmuaz+6d8slygqiS5ZoMCPVlSA8K/Kbt1xQ88TFYCYx86lxalK/MsH2kyPRuf
	PX1aNwtAulLDL/BltE0ocPL7A9dKCT0O/zVxXSuU2DjsbJmnZyOZQOvht+nxYrzMd4wiLPMSVjU
	6YC8NK9PruV35qQjEt20ONzPt53Qx0voe9r99VffOhNBJRn5laMQ8JEAKO3jmMBBxXHEAcQQpHR
	DCIPzQyXeKufWZLjMS3FsgUTTadf2Uyes/bEsYe0OIVLLF4gAseph+x9gyEtV5MA8J0SIr/15MS
	LoPr6IL
X-Received: by 2002:a17:907:1c9d:b0:c37:8c7c:a840 with SMTP id
 a640c23a62f3a-c513a80fcb0mr3314090266b.18.1796230460752; Wed, 02 Dec 2026
 08:54:20 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-12-jthoughton@google.com> <20261202123552.32c99eef@pumpkin>
In-Reply-To: <20261202123552.32c99eef@pumpkin>
From: James Houghton <jthoughton@google.com>
Date: Wed, 2 Dec 2026 11:53:43 -0500
X-Gm-Features: Aa3M54oaSUdvU3ORwDXYhZM02sfNqOfdf7zkNs5FPIhx_h14qA-r7HN_U7R9g0g
Message-ID: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user accesses
 without an mm
To: David Laight <david.laight.linux@gmail.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Arnd Bergmann <arnd@arndb.de>, Sean Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>, 
	Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, 
	David Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, 
	Borislav Petkov <bp@alien8.de>, Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
	Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, 
	Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen <dinguyen@kernel.org>, 
	Simon Schuster <schuster.simon@siemens-energy.com>, David Sterba <dsterba@suse.com>, 
	Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, 
	Kumar Kartikeya Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, 
	Matt Bobrowski <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, 
	Arnaldo Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>, 
	Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu <mhiramat@kernel.org>, linux-mm@kvack.org, 
	linux-arch@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org, bpf@vger.kernel.org, 
	linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org, 
	linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org, 
	kvm@vger.kernel.org, io-uring@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
<david.laight.linux@gmail.com> wrote:
>
> On Wed,  2 Dec 2026 02:39:18 +0000
> James Houghton <jthoughton@google.com> wrote:
>
> > With masked user access (x86-64 and powerpc), mask_user_address() and
> > masked_user_*_access_begin() take the place of access_ok(), so the
> > NULL current->mm check that the previous patch added to access_ok()
> > doesn't cover these paths.
>
> Ugg...
> This adds a conditional branch to hot code paths that are pretty much
> carefully arranged to not contain one.
>
> The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> than others).
> (The same is true for the previous patch.)
>
> Adding tests to the unusual call paths is one thing, but not to the
> normal paths which always run in the context of a system call for a
> normal user process.

Thanks David, yeah I think I'll put the checks back into the copying
routines and leave them out of access_ok() and the masking routines.
Christophe and Dave had similar concerns[1].

The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
measured it[2]. Let me know if those results concern you.

Thanks for the feedback!

[1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@intel.=
com/
[2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBiD4=
-AcysFkw@mail.gmail.com/
