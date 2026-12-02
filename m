Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.139
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796206488;
	b=36m09Azwfye/S0003RLlngelHHX+IKefO+DMQaiScP60suN/rK7a+ZSho0J3fiGDRHiQ
	 7MU7XU6BZJiEXQGvQmx0P2V/GfW/zeAVSEQfhxwgwZAg1r64xVfkRM0KaVJ6dK0mwYx2D
	 fQzziGoGHYhHgNzGY0jU3wI+x93fBL38KC743ZWq2vGsg1vkksTJ/2777H3Q9JlA8w7ON
	 wz57QprMUpVTbAZo76vzdPOsDQNLQ3aciU2JpMGJ+QkOS0aGqdWAXLPpsx/JA4brcpphv
	 vWP0LJgxCM0QvNxLwq1XiJh1kM9YE/LWhS3f/J2RR4xeYLz5urgIg2TD9aHZKVi5rnw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796206488;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=;
	b=lxV9EG41bz+WUk+PVeOQBglyIJLvMcrXPxkQaaSA361DcILD5fTxDxDNumIEeuIPbjna
	 WUNHgrWrDIEZPjN4ifcJ6daZleqCtOVqNCxZxRMjqxHyGg9zz8GW/K2efT+VQ9GFZ8fCu
	 pYSZ7PA9trgK0DaXy1BLpH3+M3NzAj8UmZGESIVxDRY7oln2VgYcVIh/w2seRCYFDyyd5
	 YpGjzPCsoJ2GBa8fcjwGfn0u4YrR/MHqIsmLFxoz3GuCWsmXmVdhwm7YT+O6lMX5aWGaD
	 mDm9LcKnP1WABOH+4k1hVh/BazbKlpb2cdPrSYXz/9sYuh+NN5KqdiVu2cNgHJ/wDew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=arndb.de;
	spf=pass smtp.mailfrom=arndb.de;
	dkim=pass header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=k2XFz0c0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bZgOWKPd;
	arc=none smtp.remote-ip=202.12.124.139
Received: from flow-b4-smtp.messagingengine.com (flow-b4-smtp.messagingengine.com [202.12.124.139])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF684606A322
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 10:14:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF684606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=arndb.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=arndb.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=arndb.de header.i=@arndb.de header.a=rsa-sha256 header.s=fm3 header.b=k2XFz0c0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=bZgOWKPd
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailflow.stl.internal (Postfix) with ESMTP id 34C4813002E1
	for <linux-arch@vger.kernel.org>; Wed,  2 Dec 2026 05:14:47 -0500 (EST)
Received: from ams-imap-03 ([10.64.2.23])
  by ams-compute-02.internal (MEProxy); Wed, 02 Dec 2026 05:14:47 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=arndb.de; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796206461;
	 x=1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=
	k2XFz0c0Y9yPb4Nb97PKIIUj/QJqqZb9+gtRz5ypPd9C4w6ahQpfNGKMyqJ1AcHN
	MJow+97sruxEl5h9o5VJ1Qd3ONUiQhFVLSolxcA3ZpivWVUMhcgLHzXhCouj8l7/
	OOuar4b4J9gaEOYntuVxMc5//vXtwduYCw9Vtm6IctYXTjVYVWzAIExavIEJn0rl
	O+U6LD3XQNVjWqjL8DmKooBJZTRXvY+ysjgmms/k6tH37QePMghJzWjSMf6JJ7QY
	gi5FEaTWWZFg0ZH5MbyHtFDjLnVb8u2C2sopek0EQo7cNo2KqAMrCsW8Y/26w6HK
	BySZqlUSuyzWUxk+PHVCGw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796206461; x=
	1796213661; bh=6/HZZ71ItkKa4usOtwtj0wexN2+YafoXuu+gkEeM69U=; b=b
	ZgOWKPdmEBR6FUX3s6yxiMgsCywL/vyp2VZ9ZfwME87mEgo+y5G0aVXhbp52Hfl1
	3dH8Ca21ZF10GyUqZ+iXHsbVhk13H07WUZG/CiHPV2vtP/oApaoNbrAmGXy63IQN
	uQOl/RXgSBMyigvbNHQiALbX7uu2aP1Mzj1lLLhtUIYhIDu3YT47Qvp36mMmNxTc
	i8CmQRDCKPHD5v3k4A20POFOReBlkqXFhZk9QMX6JmnsSDNdQw9B7pP9ORJX8QZB
	8pXEr2hCLqVXvpeRaKUIIWYBWl9vycdJTiJ4RS7OaoFhWL/inXXBLxqO5GjJ/zo8
	bOplNeLyXI9jknHWa7ZFg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=arndb.de a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796206461; d=arndb.de;
	mf=PGFybmRAYXJuZGIuZGU+;
	rt=PGxpbnV4LWFyY2hAdmdlci5rZXJuZWwub3JnPg==;
	s=fm3:rsa-sha256:Bhdd3p3t3CSOCwmvN9uamrOmFqTH3Cp2by8+airwcxMsWXT
	RO+vBudbTvkhPn5I1JghLWhw6PBl/adOOND5lfKckLydOnkYLKPLfgzMC3RW+CW6
	USnFlR0+XGU1cDs2e8Rf3RlWyBLSP9UyqPW37Psi+7ksdr3rnQRA2nGJG7QXmxbx
	Jok12c0K52AT1oYFjePv8qK5+fq54nE9jyVJvuIksAn9CtimXwfHFXShTTqVGQD/
	yWRSZfCPFRf8VRPhgdflmxrjFQ7HwoKIcS9FxX3FhpKxtLk2JtpQFeNGQQkIeavh
	xwXhhPa/oL1+glTMNeRvjiWCz1stbEWNCV3S6DA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4KpaSy2/iodt+y/d7EMvOEEDqySHIY+J58iMjnsg8Nc=:vS+Z7fIpqmfOj4TA66pIPFcvS1yf26/lGiDxD7RKgJ8=;
X-ME-Sender: <xms:cO8Pa_ozdqXopgN44zaUxqfOtJmBLVs_JsRJDjefuz09tcd2LidNJQ>
    <xme:cO8Pa0eRDTh_DTQXL8-MEr91zSfQBZbPkvarIi-Lw9Yx9kZ9B233WSybUI9Wejm9A
    5K3s883BozxxkR6Ep0LFlsZk3caWCRZNcRmEL7q7cHuHtKIfjNYFngM>
X-ME-Proxy-Cause: dmFkZTERGTMJQGctYk8j+JN/q13HAUX55r4Owc3e4+4QjHv44jV9X8JDSgLzRfohX/Nz4+
    dn9c+XFNjOPnFzygunxlsfAPEm8OTkRxBJAUx64WQ2rQzxG71VuWLHDpjxKXTsPOCqQ4ra
    yRbQZuafKYUu5GXB/xuz9QC77n6J/Xrm35Ut+BiyzgdW69kItJOzhRsWih7A9spVmJEVbm
    IL9OPs3qVdYUQ4eak5Gp87P7Ktp8Q9wEgLZJXjOP4Z2H8SAQ5rssnmazKTh+fhel5qCzUD
    e/I+VAw5s+qU6FKiKBR/yYkCQ9iG/1lxeIOxqbrWW7A1jTafdYXqD6J1cZVNnjpVOYVVV/
    STArJUfEg3yyw/9znAFdPYgZOPl9hU3z6rcjUhaPuob9wUqUpAk65AvalP1KSh0rGtGwfb
    HIe3uoM7nN2nmXgi6Vvv389GF/3DtPLFOylQrdOkxtc3aLvhZbI8Bt0WnHu/6Ix7ujrj6a
    3xOfQT2wmC5v8saHY6Um3UybiDzSLB/ALCEeqGOtvwhqhZ7JIPr8SB7zU8cOe2jg77aapx
    tDXtcaFqWo28j4orQOASmkxWr5dICFi6QcRQAgdkkA6AZPCCtluEf0Q3QCbLQuX56KvotO
    LA1Jcvv7muJSAX+4Z/8r9Rs45QYezCOqoW+gRRd1F2NNOnVIU2xauvRzA70g
X-ME-Proxy: <xmx:eO8Pa617vs35Lug0fYU6LItF9XOAS3tUe8gKdAVSYCC2DUKYVUmRAg>
    <xmx:eO8Pa7VGKJ47zl9dFmDBMYfdJXkWtt-99swi_RoBY1cvoxmEb7sj6A>
    <xmx:eO8Pa8CwUUpJWDg6abPmPI70fmvnF_OAl4G_fnU-W6AHTilh8VweAw>
    <xmx:eO8Pa9DrKQiBWNChWtLdN4LUXw0CXL0M-Ckg58kM2fkKmOZXOwc6Ew>
    <xmx:fe8Pa2nhW9lmTgytIhyOtTHGkWjzv_JAvyerMADVxpgvcLNfrlH4xW9p>
Feedback-ID: i56a14606:Fastmail
Received: by mailuser.ams.internal (Postfix, from userid 501)
	id B94E832A0099; Wed,  2 Dec 2026 05:14:08 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: Ar1eZHMG_OgJ
Date: Wed, 02 Dec 2026 11:13:27 +0100
From: "Arnd Bergmann" <arnd@arndb.de>
To: "James Houghton" <jthoughton@google.com>,
 "Andrew Morton" <akpm@linux-foundation.org>,
 "Alexander Viro" <viro@zeniv.linux.org.uk>
Cc: "Sean Christopherson" <seanjc@google.com>,
 "Paolo Bonzini" <pbonzini@redhat.com>, "Jim Mattson" <jmattson@google.com>,
 "Jens Axboe" <axboe@kernel.dk>,
 "David Hildenbrand (Red Hat)" <david@kernel.org>,
 "Thomas Gleixner" <tglx@kernel.org>, "Ingo Molnar" <mingo@redhat.com>,
 "Borislav Petkov" <bp@alien8.de>,
 "Dave Hansen" <dave.hansen@linux.intel.com>, x86@kernel.org,
 "Catalin Marinas" <catalin.marinas@arm.com>, "Will Deacon" <will@kernel.org>,
 "Paul Walmsley" <pjw@kernel.org>, "Palmer Dabbelt" <palmer@dabbelt.com>,
 "Albert Ou" <aou@eecs.berkeley.edu>,
 "Madhavan Srinivasan" <maddy@linux.ibm.com>,
 "Chris Zankel" <chris@zankel.net>, "Max Filippov" <jcmvbkbc@gmail.com>,
 "Dinh Nguyen" <dinguyen@kernel.org>,
 "schuster.simon@siemens-energy.com" <schuster.simon@siemens-energy.com>,
 "David Sterba" <dsterba@suse.com>, "Alexei Starovoitov" <ast@kernel.org>,
 "Daniel Borkmann" <daniel@iogearbox.net>,
 "Andrii Nakryiko" <andrii@kernel.org>,
 "Eduard Zingerman" <eddyz87@gmail.com>,
 "Kumar Kartikeya Dwivedi" <memxor@gmail.com>,
 "KP Singh" <kpsingh@kernel.org>, "Matt Bobrowski" <matt@bobrowski.net>,
 "Peter Zijlstra" <peterz@infradead.org>,
 "Arnaldo Carvalho de Melo" <acme@kernel.org>,
 "Namhyung Kim" <namhyung@kernel.org>, "Steven Rostedt" <rostedt@goodmis.org>,
 "Masami Hiramatsu" <mhiramat@kernel.org>, linux-mm@kvack.org,
 Linux-Arch <linux-arch@vger.kernel.org>, linux-fsdevel@vger.kernel.org,
 linux-block@vger.kernel.org, linux-btrfs@vger.kernel.org,
 bpf@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-perf-users@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-riscv@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-kernel@vger.kernel.org, kvm@vger.kernel.org, io-uring@vger.kernel.org
Message-Id: <9bde8682-9327-4ef4-9824-9264bdf95d9a@app.fastmail.com>
In-Reply-To: <20261202023920.595207-8-jthoughton@google.com>
References: <20261202023920.595207-1-jthoughton@google.com>
 <20261202023920.595207-8-jthoughton@google.com>
Subject: Re: [PATCH v2 07/12] tracing: Don't read user memory without an mm
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 2, 2026, at 03:39, James Houghton wrote:
> Probe events (kprobe, eprobe and fprobe events) fetching user memory,
> event filters on user space strings (filter_pred_pchar_user()) and
> synthetic events with user space string fields can fire in any context,
> including kernel threads and tasks that have already gone through
> exit_mm(). There is no user memory to access there, so these accesses
> should simply fail.
>
> They currently call the user nofault helpers regardless. Without an mm,
> those don't reliably fail: the user half of the address space belongs
> to whatever mm happens to be lazily loaded, if any, so the event may
> record another task's memory.
>
> Check for a NULL current->mm before these accesses, and fail as if the
> access had faulted.
>
> A NULL mm here isn't a kernel bug, as these events don't choose the
> context they fire in, so this also keeps them from triggering the
> warning that a later patch in this series adds to the uaccess helpers.
>
> Each of these has read user memory without checking for an mm since it
> was added: user memory fetches in probe events in commit e65f7ae7f4da
> ("tracing/probe: Support user-space dereference") and commit
> 88903c464321 ("tracing/probe: Add ustring type for user-space string"),
> user space strings in event filters in commit 77360f9bbc7e ("tracing:
> Add test for user space strings when filtering on string pointers"),
> and user space strings in synthetic events in commit 0934ae9977c2
> ("tracing: Fix reading strings from synthetic events").
>
> Fixes: e65f7ae7f4da ("tracing/probe: Support user-space dereference")
> Fixes: 88903c464321 ("tracing/probe: Add ustring type for user-space 
> string")
> Fixes: 77360f9bbc7e ("tracing: Add test for user space strings when 
> filtering on string pointers")
> Fixes: 0934ae9977c2 ("tracing: Fix reading strings from synthetic 
> events")
> Signed-off-by: James Houghton <jthoughton@google.com>

Reviewed-by: Arnd Bergmann <arnd@arndb.de>
