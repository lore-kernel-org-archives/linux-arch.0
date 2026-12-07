Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648030;
	b=JYWR9n7TvsISMvlG2lMNLbKEwNV2lreW3TtqyeRMpIr2xQgLaeGI7AFIM3bgmOaOiq2G
	 +WslyRMl+MeUKCURyTSFIwjJZLVt76Cqvo8IwMmj/HroAjGjtb6GC3135jog7+wfc0Ie7
	 Z74D4eA7p/FT/gN0Kyo3tQM8oqaTr0H7kZ/IB4sAj8G9oZRytnSl3LfJqxDVxeIrSTC33
	 3vjUsHq5HXKLXDtEPrrTKfbVFxYfdmfnY0t376jW6Pb9OHXQ1w0oRzL7hep5FrhBQsPI/
	 vCJZQY4ssYIjDWYayKuRUYicPZShJ7Rgi7aDh46RrC3FDLaer6Y6RWJAj0+OUR3ZsMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648030;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	b=yvDfcxYoZvAeau6EKeyybnLo4i+uKiFQptKW/W6qkGNGp2cGrC0Z+I4AXuPAT32z9v/Q
	 F5HEZ7xI918GGUI7NFYLNrTlWv56AMAMR9bJTB11cwKyQorMQZDrbmvjNQl4E/+7L1ike
	 rOkkXOkdCEZ0szTkwEB5pkNXN4JyNe8IbdUKwMfocD8Oj7oQOswakWBr70lhcWWTKT4MT
	 BQqRWulh5OGYxNTSz3XgN+OAaLfjyM29rbuaY6saihJwlAWAnV0jMLqpmxvH7Ninvl7Um
	 aHnmnw+6IJQSXzB8CUQdDwl64BCx7j0kW5F2BLbgIDPSEELIfgbZ7naweuf+02rrlDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T/UXCChL";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90B29606A31D;
	Mon,  7 Dec 2026 12:53:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T/UXCChL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CB75D1F00936;
	Mon,  7 Dec 2026 12:53:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648030;
	bh=N1yvt2XwzLooWXpasoPIiBYS32Rw4BOTmln4ifftet0=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=T/UXCChL4jeahfNgAjnBZ9NMXLGAQ5rhJbD6+Dm7ysVFqnyMEGTw1do5S/8twWCgi
	 Nsb+g9Ese7ilsgcHO5vAU8JBYvtZtjtdxjkOk6QiXHW3SEmLq+YMf69iM29013uPBy
	 nKa7MoXqozFliJji2Tgtx+wpDVwAtNB/w9cs0QtDfFM/xO/l7flOrPFbwlE5Y4gTp+
	 DQlgxVPR+DTPqRBT9L/sWwkwHIet98a3dKQOndDlYkXJ+1B+UeyH1Y7QgypWuufcQk
	 AfzFB55Cq1109MjP+lKxi10sDLf0XZfs6sle3xR51Vtu+487Q9Nc9TBZz9VroqTvhN
	 nI6fKYo4ZbpFg==
Date: Mon, 7 Dec 2026 14:53:36 +0200
From: Mike Rapoport <rppt@kernel.org>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, linux-mm@kvack.org,
	Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Huacai Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>,
	Kevin Brodsky <kevin.brodsky@arm.com>,
	"Liam R. Howlett" <liam@infradead.org>,
	Lorenzo Stoakes <ljs@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michal Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>,
	Paul Walmsley <pjw@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Russell King <linux@armlinux.org.uk>,
	Suren Baghdasaryan <surenb@google.com>,
	Thomas Gleixner <tglx@kernel.org>,
	Vasily Gorbik <gor@linux.ibm.com>,
	Vlastimil Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
	linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
	linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <axasUJOknSdOWZfc@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>

On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> 
> 
> Le 03/12/2026 à 15:30, Mike Rapoport a écrit :
> > On Thu, Dec 03, 2026 at 11:49:25AM +0100, Heiko Carstens wrote:
> > > On Thu, Nov 26, 2026 at 01:14:59PM +0200, Mike Rapoport (Microsoft) wrote:
> > > > set_memory_rwnx() has no users since commit 33bd8d153c33 ("s390: Keep
> > > > inittext section writable").
> > > > 
> > > > Remove it.
> > > > 
> > > > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > > > ---
> > > >   arch/s390/include/asm/set_memory.h | 1 -
> > > >   1 file changed, 1 deletion(-)
> > > 
> > > I'd rather keep it, since it would be useful for execmem_force_rw(), which
> > > is doing set_memory_nx() + set_memory_rw(), which could be replaced with
> > > set_memory_rwnx().
> > > 
> > > set_memory*() calls are quite expensive on s390 (I guess that's true for all
> > > architectures). Collapsing calls doesn't seem to be the worst idea.
> > 
> > I agree that it makes sense. riscv also has set_memory_rwnx() and it can be
> > added on x86 and maybe others as well.
> > 
> > Since the rework is going to be slow, I can take it from here and post
> > a more general patch that updates other architectures too.
> 
> RISCV names it set_memory_rw_nx() not set_memory_rwnx().

True, but the essence is the same :)
And I like RISCV name better.
 
> > > Something like the below maybe?
> 
> Yes would be nice to just do like for set_memory_rox(), with a fallback in
> include/linux/set_memory.h

I'm rather thinking that all architectures that support set_memory should
have one-step set_memory_rox() and set_memory_rw_nx() and the stub in
include/linux/set_memory.h will be empty.
 
> Christophe

-- 
Sincerely yours,
Mike.
