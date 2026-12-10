Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796910143;
	b=gQEyeLNgUlBPeKweal+Q7i0xz5XVX28hd9xQJPP25ld2K8WmqDvhGUbcA0gFrfKXde3B
	 RpcLyevKQ71y285fL7FeSl8ZMY6anxoxV6CuCiQz9W5sk+9PSzCAvOsPMFg8eJZej3kCJ
	 Cxv/vMqfjqP4xalN9thYmzB6cCUD4u6n/QC4JdZsIrG1mqiY3uW9kikRZ0HALgSeZeios
	 4IQxcgaIIYWINQ79RIYrJD2WGjX6R6t1ltMxG78z2u64Xc8nKGmJb+pxGnQFq0tnyYzr7
	 ewJJ8+qLFJYHhhuLMFm3LQWwYbE1239CderETYOUKs61AZb5CIRLr7taGWXzsAmfdnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796910143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
	b=MhJaDoNod09J/9vOy9rou4qlFkJFP8cTkI4SfdHDLUvaJNy5dh/9eL3gU/GQ1Hq5cQgu
	 X4ar2yOBG5WStDwh2bX6ksvyYN8mulvzOJ/6pew/i6hbUltRpsdfkSj/ZiN+VvYRliTDw
	 NV8fasez6XdcHZYpWfmGTcxYwSW5QjKbwxOa8TKrOjzakZET/0LWDlxUxYE5CaKFCATyh
	 +mtgYp8UetLBlzJVCSl0mPkl7BTO8JUcwjHhZL3iQqaxpMf9DGPDFjln5+IXAb02ZxKCX
	 VSsjew9vbC/9O2x5E3uN0b0kVIqt9Vi+apkXOyhTQbNGQh0HPfHEVBg1y8qJk9vSJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3tETKak;
	arc=none smtp.remote-ip=209.85.215.173
Received: from mail-pg1-f173.google.com (mail-pg1-f173.google.com [209.85.215.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E516D606A31D
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 13:42:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E516D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A3tETKak
Received: by mail-pg1-f173.google.com with SMTP id 41be03b00d2f7-ce12ecc2af9so544168a12.1
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 05:42:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796910142; x=1797514942; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=A3tETKak6MBkebZ1AZ43oYoHYD4lrT1wXkvnpjls9VtgP8whJki54KscIKu4TNHtzT
         ssKBvgHFWIsutjbLI9+K3nYMJlSjvjbtvtm0M1ayeV5kqqXjdlUbKhhuGUuohvJ+H8bH
         NS29/0knGUWjqDIoo8GGJ4gr/ejHhgWKRctpFDBB+aF1/lFjlht/m6hV91j2qcEOOB4M
         kwrJYffaeIr1LDPNS76bqfMlZiNxxf2uJ3Hgyg7szJZgW1uFWdm4EYwOTPWy2t/5TV3U
         1ai3qCwSIj3/L+LImsq5vBcYZ6w0zcqA4gwjBclKFrfjvkyw4NLC8AcY8NBtlHITh2Ao
         QcIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796910142; x=1797514942;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HBZWRWjZU9K0O2JK0IkWmsVnVbDYD+VuWLJcvbTJ5bg=;
        b=gCnIEPLySL+r2YnvT4NRlQTgcHVskmqlTBjZ2H2L885B73yF79lpz+R6Uy5LnGPGrL
         yhaYvzCmBFj/YGQIIUA+s49l540DY67jceiu2VcYzx2RxKVxSX/T+skn9ZwRiWOPEIs7
         qoVqGVqwIHpseLqGc1nwI2rOdty28zAlBFLqJ4eKygO05/YPwqGpEEN/1/8VNmx7vNu2
         IC32k4U0dW6wDpL31pq+bbyxD7SFQyogOmsiFiaU6O1Vl3Uj7qT6m8gA4EggKqvd872l
         +hefq2tjNo//0t2XUYT2w8YL8rfJXoQwQQHnubYcm1LSi1bbiI8Rae1goqefVvoH+cuR
         NoBw==
X-Forwarded-Encrypted: i=1; AL+hErHP6aGUcyAU3eoQlmRo8ONS3D+25sPzgoCPLpgRx6LOwvB3IqwrdtLe4fUzVUBtE01LvPOrmpOBVP2/@vger.kernel.org
X-Gm-Message-State: AB4q+uGuF8vu6Ue2KWzA/lfx5eurTttXdL4g2ro5u+Jc0oU5XTRXUHxO
	t2fBiWK5lp25lR2kSnUa0BBczSyyBlB9Y9E1N//AoqIQVhtUXSPzmkw1
X-Gm-Gg: AZFdTZd526YhlYVFLhAo9i1EKLVP0w1uRBHIzHzMUzjjn/CEITepE8mpTcFsH7iVW+A
	dOA5bTO1k7RYJtGXNLrrfDcJiX41723cSCoIBD75fMLlhphYA8PvBZgizIxxlbfrT0GzrARsgyw
	+v0EaT5waN2tgx7VN06aGJnKYsna8ayM6EZELb3HPXPWaQKCrmq1951uEBe55UvdlBEKFwHI4uQ
	J4Dqh8zsnCq71PhlndgyGMMkBGHMkGByZyPAD+jBeI3jA72GDWpl96+fqjPfBPaVjHsYXJQarOs
	qZOj16dwTqEiCWM18gLfNkmJxbI0+D3cOIdaA/uaLIn+f420zjl9iGAr7zKkCbNR3Vz1vhGso59
	kY4ct0xP/ISgZq8EISv/rC6szIVuVIX0gE4xCljW1LQETa+iHG4BX8kVVd3hNFU0/ZE1IbcMp1L
	JVMULlYV9aHSS66YsSyKlP9iAh63JFCwt6nJPaZbOKpo8Wa80nH2FErXr8QNg6tYYe+8SzjYp7a
	bRYM6av3NsjO0aMJbGTLDRlZWOnUUNdiRSadoimhkfukrMPe46vF8MjloJQAH/HKxJq3e68zmxs
	Bkakgqt/is5geZjvsGNhbUkiLxZrUDn9RdX8rfGJHmU0qTqi1QrLMVjfOV4m/4WsUpQfctwHJr9
	uIqxNqm1xtbacBzQcQsZpCrHnTJkMPd1qp/jN0W99iQ==
X-Received: by 2002:a17:902:e944:b0:2ef:db5d:59a6 with SMTP id d9443c01a7336-2f45734f355mr21798305ad.23.1796910142030;
        Thu, 10 Dec 2026 05:42:22 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c331b65sm41304745ad.8.2026.12.10.05.42.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 05:42:21 -0800 (PST)
Date: Thu, 10 Dec 2026 21:42:12 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Andrea Righi <arighi@nvidia.com>
Cc: Mike Rapoport <rppt@kernel.org>, sched-ext@lists.linux.dev, 
	Tejun Heo <tj@kernel.org>, David Vernet <void@manifault.com>, 
	Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, 
	Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, 
	Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 1/2] mm/fake-numa: map each
 CPU only to its own node
Message-ID: <20261210212707.G974e@cchengyang.duckdns.org>
References: <20261201091829.16311-1-yphbchou0911@gmail.com>
 <20261201091829.16311-2-yphbchou0911@gmail.com>
 <s4z5aq7jm7j5r4k3tkinfcp2le3yhqtefzdibwmfz6e6fkpyjm@vijelydgggio>
 <axkk5aaTW5ciFR15@kernel.org>
 <20261209223202.G67ae@cchengyang.duckdns.org>
 <axl4ShrTL0u6GhJg@gpd4>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axl4ShrTL0u6GhJg@gpd4>

Hi Andrea,

On Wed, Dec 09, 2026 at 04:48:26PM +0100, Andrea Righi wrote:
[...]
> > > > Hi Andrea and Mike, any thoughs on this patch?

Oops, I meant "Andrew" here. Sorry for the confusion, and thanks for
the review!

> > > > I do think it's a real problem and can easily reproduce it on an RPi 5.
> > > 
> > > fake-numa is a debug feature. Could be that the real problem is actually
> > > Raspberry Pi 5 firmware adding numa=fake=8 to the kernel command line? ;-)
> > >
> > 
> > I found this patch [0], which explains it right at the beginning:
> > 
> >   "Obvious question is why? Short answer - it can bring a significant
> >   performance uplift on Raspberry Pi 5."
> > 
> > So numa=fake=8 alone isn't enough, it also needs numa_policy=interleave,
> > which the firmware passes as well.
> > 
> > [0] https://lore.kernel.org/all/20240625125803.38038-1-tursulin@igalia.com/
> 
> Honestly, I'd drop this patch. The fake-node CPU masks expose the CPUs
> local to each node's backing memory. With 1/2, node 1's CPU mask would
> be empty on the Pi, so numactl --cpunodebind=1 would fail with EINVAL.
> 

Yes, I also noted this in the v3 changelog [1]: binding tasks with
"numactl --cpunodebind=N" no longer works.

I see your point, but I still don't understand why the emulated nodes
should list those CPUs at all. For example, on the RPi 5 all eight
nodes list CPUs 0-3, but cpu_to_node() returns 0 for every CPU. Doesn't
that look strange?

This was added on purpose in commit c1c3443c9c5e ("x86, numa: Fake
node-to-cpumask for NUMA emulation"), but the changelog only says it
is necessary, not why.

Or, Peter suggested removing fake NUMA on x86 [2], since QEMU can fake
NUMA topologies in a more consistent way. Could we do the same on other
architectures too? The RPi 5 does seem to need it, though. I'm fine with
dropping this patch, I'm just confused.

[1] https://lore.kernel.org/all/20261209153749.15475-1-yphbchou0911@gmail.com/
[2] https://lore.kernel.org/all/20261209154039.GV2883950@noisy.programming.kicks-ass.net/

> Let's also keep in mind that per-node idle masks are opt-in. If the
> extra scan matters for a scheduler on the Pi, I'd handle it in its BPF
> policy or userspace loader. Leaving SCX_OPS_BUILTIN_IDLE_PER_NODE unset
> uses the global idle mask, which already gave 135 ns per selection on
> the unpatched Pi.
> 
> Thanks,
> -Andrea
> 

Got it, that makes sense. Thanks!

-- 
Cheers,
Cheng-Yang
