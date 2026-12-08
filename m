Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796747925;
	b=12h90OAWSJJOK73lOOMDiuod5zqgAsCiNE59BGeBUVQNnPsjJ27F/yYx4DpNWsTp/WsC
	 Jm1JxYhie4FujaTPcmUZUngipBmhtBs13bAONe5/KK2KQ7B01LEy1OSiWTZvubB5JGHig
	 wTYqJgL0Dz/DTRnDRNrRT4OZLfrUJ92R1VEMpm2kb7rZtOhBRK3ZEQ4qFaFV+PrY0iHuU
	 WzMwIejYkwNtXMGY/NbrDzJgvmt/CbOxiJHrK0+8WtukAq0VHQbLGxUekUJ0SAlNUIYEX
	 8qsdi97LNWtrVM8zNGs9dNkz4TjWugEI4xZNmrhSdxjSasjqrWqNwrWQuoSukYcPlSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796747925;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	b=jtPgURyQQzhGzCchNLmYiBsk9c0d7t7uxNdsFBuYsfNiLHB/gLiSgkf2Zy5Iu7t9X5+Y
	 seaAGW0+tkKZ3+pMTVK6G8V3yG0QeXthIiIYePV8OCjW7GHutpb3xvknshQ0OQ/Fnm2iy
	 i6sRCYY6/6tK82EQ8qKevG1QpGJb1Zt9MIcIU9JUveYkAUENmk8BiGMUGRfngvsGq3jHA
	 cQaoZ333YCJXHNvpdcROuGgpyWA1KJQkP4y9WU6ant+yM7rvvJY/lVjmtWfoovtvLssvK
	 mqCx042j6abw6qWZjaS8hB9wOq6EjCaHFe58L6qV/odtpP8zEyE59uRFdDrB7WVvdDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="D7Rs1/+f";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0A99606A31D;
	Tue,  8 Dec 2026 16:38:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=D7Rs1/+f
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 327301F00A10;
	Tue,  8 Dec 2026 16:38:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796747925;
	bh=aJyQtWNYRGHGZUjUHNS2O4aMtqFCVPYHVp4HXBeDnw4=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=D7Rs1/+f670T5v1mDUJ1DibkJXj8lk3AdYOjeMd00TrHF/q1c89W4CiLv559srAPi
	 RjbQXZE1bqbpa5F1DJx+orCIEpDVgBiJN07JL+R8AfS33wzdkimb9bbXc1YvPmI7cp
	 KaqlbsVkK1A5pP+JZuh0Urqq748qlNuGS9ajJFx1dCvT86r+1Jj5OSqlQGu0CShsyv
	 Ihyt04a81A7BA+wvQ+F5fhw41jtLNdTkRQ/J/cfHKKlm7NM4QVxiCVOzXg3LjRXZMF
	 AY8J6xvf7jQyoz/uG2eDzJO/7VCwOInZnakJPEbkx8SWZ96/WVsaFkuHpF6ejVV5uW
	 3t2LmEf1jMgIg==
Date: Tue, 8 Dec 2026 18:38:33 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Rik van Riel <riel@surriel.com>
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
Subject: Re: [PATCH RFC v2 09/54] x86/mm/pat: separate CPA request flags from
 internal state
Message-ID: <axgyiR2L3NJMBd_K@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-9-723f1e33c3d8@kernel.org>
 <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>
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
In-Reply-To: <39fe0404c231f984a87af2608183bb2be53afdcc.camel@surriel.com>

On Thu, Dec 03, 2026 at 02:21:53PM -0500, Rik van Riel wrote:
> On Thu, 2026-11-26 at 13:14 +0200, Mike Rapoport (Microsoft) wrote:
> > struct cpa_data has a mixture of flags stored in the flags field and
> > in
> > several bitfields, such as .force_split and .force_flush_all.
> > 
> > The use of plain flags and bitfields for caller-requested behaviour
> > and
> > internal state management is inconsistent: .force_split is a caller
> > request, while the other bitfields are managed internally by CPA
> > functions.
> > 
> > The same is true for CPA_ flags: CPA_FLUSHTLB is set internally when
> > a TLB
> > flush is required, while the other flags express the desired
> > behaviour.
> > 
> > Keep caller requests in cpa_data.flags and move internal bookkeeping
> > to
> > cpa_data.state. Replace the bitfields with CPA_ flags.
> > 
> They could probably be a smaller data type and get

I keep the two unsigned ints :)

> packed into the same unsigned long, but for cpa_data

I kept two members so that request and state bits would be separate without
the need for accessors.

> it really doesn't matter, so ...
> 
> > No functional change intended.
> > 
> > Signed-off-by: Mike Rapoport (Microsoft) <rppt@kernel.org>
> > 
> Reviewed-by: Rik van Riel <riel@surriel.com>

Thanks!

-- 
Sincerely yours,
Mike.
