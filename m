Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796234125;
	b=NxFiM8KHoim8wRybNyWBskRontejxALPZZaWg2wZ99w9XyaFdrAJpVlRGRMvYbdkZ+6K
	 30mbk0ZftLy5vE2CFyob1Xw4kmQcw2ihJwRI2h2+F8FLTMQtPGCccEeSIAoKCH4z6re2T
	 7flhQQUaXkL4avUtxWY7jSgFfeSDsd9TDSarHrpl2/8HHJr5h89IU7ekztF9tGvOh65nT
	 hA92fq1bb2ufUHUwLVsAaDuzn7ZzKs7k1gVXoIBOEEawCyvwIbvd884dlRnQmC5lMI4bI
	 fozQU/1ucL+Uv3+LKsxNm50yyk82u2PR05JBQ/aYNLCzNE2N1CwqWnLIjnzFTX1Y9uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796234125;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
	b=pWG8ql4r5aBMhKB0N8fWlo8ITcb9apT6l0rd+pqD6ei9YIUexp9s8rN4+w9RzYR01NmF
	 8dIhT139V8S6lGrWaAcgL5jWE6G/VqIhvIDrqtvIeaOKYexqKvqfTHmzmbEgInOmqeQyg
	 S7YtsgQ4I7MLbA79WrCY7gse8VRtYfIYHDM4DUIL2n6GRy3oSEYnbrjGnt4r5CGstTYw1
	 R0Qa7LEfmDcdaHeqTFH919BT1LMe+8Me9xj89yp2P87CeIOBTiwNXh0KubB50Hm6O/eB5
	 H6NfeoRrqOO2N1IR1j8KhMfkxodrOaWxJg6RCf1SBMY5aNt1fb26wfnplJMQt14wqaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4985F606A33B
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 17:55:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4985F606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=G7XbM4F8
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-48e3b22e971so6908639f8f.0
        for <linux-arch@vger.kernel.org>; Wed, 02 Dec 2026 09:55:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796234124; x=1796838924; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=G7XbM4F8xKXbcBBqy/J/V3uMAjl48/fAW3swAoflcS8O55Xy8ya5eg7+fYE3m6rOd7
         4atpByzLv7DmrjhVdrmRHXaT/0eLGkdFfUqq3dK6ubkaJrqRsAWtEXi7lCZwAsYSIfcb
         x1FpQU/JqeqCYpkk8HNai3MZlgyCQLD+vBDgvvrn4HuNexD1GEu1joS3HwRoP7g7c1lW
         Mgl5Utpb3EgFLYxwZ5MXg9TI8jh2zXIqAsmPb7mCzb+5QoNKuvd01Bkhstr0LI/AOBKp
         iQ77tYUWgA0fhLgekO7zY3WMFiPRUhxVpUdpGWo08tKNWqkj4/83V26PPgH/bEkP+V6A
         mpWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796234124; x=1796838924;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=er6n8NTqcmG9S7zEzjfKVFOQqevfIQ63FthjCWjVPtM=;
        b=hItOOVFbbNukHztPLB+yTMQy5+HCNGGeXeOcp4rs1MENOgO0EuxiLZauySFMFeDyCu
         TpXddHM2v2D+DHVVnlGI3Wob3v2ipnaXRhug4oo9lt6xQfy96ui4C1nu7VF6tqhRHWP6
         G0/Mb6bzUrH7oILxaMuVRX71mW4lPaIKVXnRRtOrd1jUopPGI7kAN7U+lv2wETVexfPy
         N98RJCcw4BZquQYaGcPa4bvJjL+tWEdv5k9BroAq1R2/2PCvi7PIFWgT5eC2pfliu8FD
         NAug+FqjR3zSyFfn6u6s1KXrE1YpjHB2Z4akd8v2Y9yp3Vw056OKrfOd32sul7grQISn
         OaYw==
X-Forwarded-Encrypted: i=1; AL+hErEGosxLUKs7k6mpkA7HjWeLxLoxILl6tDQydaSw7UiuAYrwz/vMEe9WbvCEe+R8IUG1e3pIN0ttVTvD@vger.kernel.org
X-Gm-Message-State: APuU4Z+vp5xWWvr+SIGly4yPfP63ut76XkG85pNpZoaO0uwVcfkn8I52
	DovsFEScEqhMSPq81zttxo0ylsi5FbeMt9NFYg3PgnUJq8AqH8YyO0W+
X-Gm-Gg: AZFdTZe8oFacV2xo7r9Y9SFyFOqKLVg7c7vOdyZMy14Z/MK/Ci5uGZjF8tfcfj0xozy
	PPY4ZpdyrjXCs27FLDvhuc0wJi7LNB00kItMJb0M54PQ0kAVpFU9BkwCnbHehKPScWTTCkw6kvU
	rWnnMymRn+7+44h2G8vbIG5dLFInMvf2xg23AeXyXuL4ltYEDEjopfnHco4gKtOugI9RagpZGYb
	p5I5tVtgBmcR60SINQr0w64aDnERZ1hlMrhiBZaCwCP9pOVAJGn9cjh5DwDudcSfQYHeoxb2RAS
	tAk/WmIgxhWXuNeB7o1NDzKOl4mx9DXcQTdugSk6haWzBc7Bg3z18pVVL5nCSxLfbKuQ11uD+ta
	4DOf/E3JVMSyf84U/sfsCW2G5fjhihGpTIU0uLwh9PRU01/YuroQoqoyRzW7dRdAO9G0HhkASjJ
	IsPzGAvpPhyOgqwcvV2mbYu0LDX4eXErEv+FiOYh+FSrQZ1le5kJpobgjo5QhfnHvFl0yoptUWd
	Ctu7+N6u64KJICgK8SNdFE5jWTza72M1UxGnCeSYwcScUGxg+Lw/+Kg7gPFfYEyvU9vadk0Yl/S
	zPBqcrIYd0AQSIoo5BB9Q3w0yuPMfnqm6KUVRr7I+GCK4Hx+2vmVYosmXyAjF9Ni9Nm5qcE9lTC
	6+ItJlMyhuw==
X-Received: by 2002:a5d:5887:0:b0:4ac:84c:70df with SMTP id ffacd0b85a97d-4ac085bb48dmr76337620f8f.45.1796234123552;
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4cedd6e042asm137461f8f.41.2026.12.02.09.55.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 09:55:23 -0800 (PST)
Date: Wed, 2 Dec 2026 17:55:21 +0000
From: David Laight <david.laight.linux@gmail.com>
To: James Houghton <jthoughton@google.com>
Cc: Andrew Morton <akpm@linux-foundation.org>, Alexander Viro
 <viro@zeniv.linux.org.uk>, Arnd Bergmann <arnd@arndb.de>, Sean
 Christopherson <seanjc@google.com>, Paolo Bonzini <pbonzini@redhat.com>,
 Jim Mattson <jmattson@google.com>, Jens Axboe <axboe@kernel.dk>, David
 Hildenbrand <david@kernel.org>, Thomas Gleixner <tglx@kernel.org>, Ingo
 Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, Dave Hansen
 <dave.hansen@linux.intel.com>, x86@kernel.org, Catalin Marinas
 <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>, Paul Walmsley
 <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou
 <aou@eecs.berkeley.edu>, Madhavan Srinivasan <maddy@linux.ibm.com>, Chris
 Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, Dinh Nguyen
 <dinguyen@kernel.org>, Simon Schuster <schuster.simon@siemens-energy.com>,
 David Sterba <dsterba@suse.com>, Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>, Andrii Nakryiko
 <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>, Kumar Kartikeya
 Dwivedi <memxor@gmail.com>, KP Singh <kpsingh@kernel.org>, Matt Bobrowski
 <matt@bobrowski.net>, Peter Zijlstra <peterz@infradead.org>, Arnaldo
 Carvalho de Melo <acme@kernel.org>, Namhyung Kim <namhyung@kernel.org>,
 Steven Rostedt <rostedt@goodmis.org>, Masami Hiramatsu
 <mhiramat@kernel.org>, linux-mm@kvack.org, linux-arch@vger.kernel.org,
 linux-fsdevel@vger.kernel.org, linux-block@vger.kernel.org,
 linux-btrfs@vger.kernel.org, bpf@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-riscv@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-kernel@vger.kernel.org,
 kvm@vger.kernel.org, io-uring@vger.kernel.org
Subject: Re: [PATCH v2 11/12] uaccess: Refuse and warn on masked user
 accesses without an mm
Message-ID: <20261202175521.7e07b477@pumpkin>
In-Reply-To: <CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
References: <20261202023920.595207-1-jthoughton@google.com>
	<20261202023920.595207-12-jthoughton@google.com>
	<20261202123552.32c99eef@pumpkin>
	<CADrL8HV6W3Tfhd7Ghf4TtQPVioYws7zKfBBws8wQZZOZgi2Qig@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wed, 2 Dec 2026 11:53:43 -0500
James Houghton <jthoughton@google.com> wrote:

> On Wed, Dec 2, 2026 at 7:36=E2=80=AFAM David Laight
> <david.laight.linux@gmail.com> wrote:
> >
> > On Wed,  2 Dec 2026 02:39:18 +0000
> > James Houghton <jthoughton@google.com> wrote:
> > =20
> > > With masked user access (x86-64 and powerpc), mask_user_address() and
> > > masked_user_*_access_begin() take the place of access_ok(), so the
> > > NULL current->mm check that the previous patch added to access_ok()
> > > doesn't cover these paths. =20
> >
> > Ugg...
> > This adds a conditional branch to hot code paths that are pretty much
> > carefully arranged to not contain one.
> >
> > The WARN_ON_ONCE() also add inline bloat (more so on some architectures
> > than others).
> > (The same is true for the previous patch.)
> >
> > Adding tests to the unusual call paths is one thing, but not to the
> > normal paths which always run in the context of a system call for a
> > normal user process. =20
>=20
> Thanks David, yeah I think I'll put the checks back into the copying
> routines and leave them out of access_ok() and the masking routines.
> Christophe and Dave had similar concerns[1].
>=20
> The WARN_ON_ONCE() bloat is real but doesn't seem that high; I
> measured it[2]. Let me know if those results concern you.

Try one of the architectures where it ends up being a real call.
IIRC x86 manages to use an undefined instruction and then do all
the work out of line in the trap handler.
The issue with a real call is that it reduces the number of registers
the compiler has for the enclosing function.

David

=20
>=20
> Thanks for the feedback!
>=20
> [1] https://lore.kernel.org/kvm/b7a920dc-a150-468b-bee1-1c2c22dd75c5@inte=
l.com/
> [2] https://lore.kernel.org/kvm/CADrL8HWVE7Zj+kFEZbrf16nmmdOONWpobZ7L0KBi=
D4-AcysFkw@mail.gmail.com/

