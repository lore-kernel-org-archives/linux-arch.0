Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648765;
	b=qpb8eJmid0iX9DDUA+ONuoaKQHILsuh+DxuN0tog6wJOYJHyNzswraqug1PDwPNvDbDF
	 nAClO5SQsZTGe7VYrfYm7wPr6dvsposGnRumpgbn0GmnXSWte4u02BSuO/sCUWeutEx5n
	 yD9Nc+ouiJMqh7i7RctT5EwSWo8AkN8LRph2+tFA3NDrVG9jx2HFdBRrXmkQoHg5gJwZO
	 QQm//GhFGNUxltO/A41aAdQjghDRTfgDBObcL68t4O9Jt7XvG33sFE0tVCNeDOhQOPS7S
	 EOPyj/qIVgdPGZEoVM3A7oKvOz2y6VpOlUJ6Mwf7uDUpvF3ou0irQkpIdmZMA3qxeaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648765;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	b=pR4YUIPeb1BYbZAkwv2ridFLlJloMSw0aJSFSrVgcN2od4rSLHJ/awcmjOZnpo+xIlNd
	 9RNvU2Y4ZV20LJ09CozhCJ/fcuLgDgE2s5eNdprupAj4queZKlXpe3mDuOZn2tgWTIYlu
	 8qjoLF2Sz2e24sS47AtQi+BVfIwoP4SS4vaIFPoBFBIRGdt6haRFqBU+jU1W4+NmDctV1
	 OLt9ARBqLpNVYln0v/fCAxHk5sl3mdRqFzZfc+JxMasv7ffnM09JmtT00qzQ9bmhqP6AT
	 VmgnFanggV+T+NK9n5OaVeBcy702rkZvEaSQSBXG+byOIRfgr2r38cXXNDO1mou4Y6Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 848EA606A31D;
	Mon,  7 Dec 2026 13:06:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Xr06h3p+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2200C1F00936;
	Mon,  7 Dec 2026 13:05:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648765;
	bh=jQ6tbfPTViDtqnb/fSQfktQMepggWJPxKfncFroc+3M=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Xr06h3p+IUaqeEgKfHvgZOzLg5N0g0552IRIzBL1UrOjt3o7btqSLsO10nVdrG+MW
	 rzut/fnwHmFYUoOiGr9/4eqrbGNxCRuRsOmoPrTjY9lTyqf2ZB/Xk2+vpAM2QOdmHS
	 ZfurNVe0hm5dIK9vpBiC2ll44CaLLjhDuPFAXKkr4GlOWRPUYVUZl76AO9ERZUhPdV
	 matZnpReHVtmWypua3U31bzYqpbRazBoqP5+h3USErS5YlPdeO33b+nMgk2X6F9cQ/
	 7RtGsgAVIR7NahzrPuLs87tI1IN8CGllQHul7UQxNLrmwJooQbswHjSVY0ovJh2J2U
	 H0IKWuLljKWrw==
Date: Mon, 7 Dec 2026 15:05:51 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
Cc: linux-mm@kvack.org, Adrian =?utf-8?Q?Barna=C5=9B?= <abarnas@google.com>,
	Alexander Gordeev <agordeev@linux.ibm.com>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andy Lutomirski <luto@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Borislav Petkov <bp@alien8.de>,
	Brendan Jackman <brendan.jackman@linux.dev>,
	Catalin Marinas <catalin.marinas@arm.com>,
	Dave Hansen <dave.hansen@linux.intel.com>,
	David Hildenbrand <david@kernel.org>,
	Gerald Schaefer <gerald.schaefer@linux.ibm.com>,
	Heiko Carstens <hca@linux.ibm.com>,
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axavL84eu2wEA5t1@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4304e697-55f4-4676-aeb4-4c3cd742972b@intel.com>

On Tue, Dec 01, 2026 at 04:09:55PM -0800, Dave Hansen wrote:
> On 11/26/26 03:14, Mike Rapoport (Microsoft) wrote:
> > x86's implementation is the most versatile and most battle tested and as
> > such it is the best base for the generic implementation: it preserves large
> > mappings when it can, it splits when it must, it handles the direct map
> > alias, it serializes against itself and it sanity checks the result. The
> > others are catching up one bug at a time 😉
> 
> This is so sad. It's such a mess. :)
> 
> To be honest, I wonder if we should just start fresh. Use the x86
> implementation to build a nice set of comprehensive tests and then try
> to build a new, generic set_memory from scratch.

Regardless of how we do the generic core, the cleanups set I sent earlier

https://lore.kernel.org/lkml/20261112-fixes-x86-v1-0-791adb8d6670@kernel.org/

and patches 6-14 in this set have value on their own. 

-- 
Sincerely yours,
Mike.
