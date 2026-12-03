Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796307583;
	b=KHyFn0QACWEF/z+OxsbGtkIQBdyoa7kouZSuvfcm1ZE7fPkvmPXBaoZ6iZw4WOQJl/2+
	 bhnCczPwTo2OR6YvHeeChOf+jmcYyPypgl1szYrxL1CjroOmuaMu1HgIbk37xYnK9lDu8
	 KuT6g/vgrMiJHlby8JepGxlewauPgATqJIAM8UTBLcJ6cRsi7N+Fu6ze4wHKyCVJk/wv1
	 YHwDh6wZxK5nVv9E+XXOr40Y5Fqy8f/Pm4pzzU2dLSnDHeVZ5NqhCWW4mdhTjSS4RzXV0
	 EjCK+HlSRsB6QhbDIv0A05954uyqMh3Wv3XxBndh8WLh7C5JtMbUQKZ4D5M8Z1rtJRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796307583;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	b=J1nyn1ys5JjCjIyovblWVxS+pEHl+PtWapAz7/iO1z6CGWxVgzA5h5of9QngxTlq/+fq
	 e87zisRoSZ+2RMFkP9+yRurJ484LnHS2714t4upxQZyJLu9LLTMVnFj50TdfmgZ4FasAy
	 T7fjBxslkT814V91KJ7K93k4AwtTISxZLkXRXMd7HLLXkO59CzAqZvU+wT22sibRNO3lN
	 O5VIWZ+LnkYKxseG2tc/gu1lB9+h7ks6xbDUaZ8/744RcynKAXxsmOcgg6Vx8TFUQFjdO
	 ul0L3Zyhx52stmFtw9XD/3xuU+QkxvhkOOZS7uMzIvzOezOtuUg7rMJVK1+NL5jge0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1A71606A322;
	Thu,  3 Dec 2026 14:19:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BjFcDTgU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2FEFA1F00893;
	Thu,  3 Dec 2026 14:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796307583;
	bh=WCOowS1wmFKSbLweqq2fO+drGE0kByxdV5srNLAUDwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=BjFcDTgUiNvIVX0YfR3WSQfPyO6CnDEchUdhYBW9I3zxWRqpViSv6DX6BEYY4569M
	 kaBp7wQKtTCfSSDWI3C96r1OyFecyYD3hNkPPU3fN5+lqCrv7WGN+OnvFuG3oD5OhL
	 X1gWrl9w1fIZpvVufW9vrvK6qt0NRJD7O6xEY2co5+ZMlTW0FKIIzQ+giOu7lnASwv
	 pv9NJoDPJMCPLfTrjj6jt+ALR9YgVn+3gu6L6Hl+XagS/YwzitkDZ3yF5SoCSTcAhP
	 sPQ7/YYGocUBQ8aO9rs9JdT35gW7jrmckVgrpmt5k2gzPklsiMf8kfYI98kh1fLvF7
	 qVPj6p8+JtSiQ==
Date: Thu, 3 Dec 2026 16:19:28 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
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
Message-ID: <axF6cBIo90Xpdbqr@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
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
In-Reply-To: <20261203111354.77590C3c-hca@linux.ibm.com>

On Thu, Dec 03, 2026 at 12:13:54PM +0100, Heiko Carstens wrote:
> On Thu, Nov 26, 2026 at 01:14:13PM +0200, Mike Rapoport (Microsoft) wrote:
> > With the generic CPA core in place it would be possible to:
> > 
> ...
> > - enable collapse of large mappings on arm64 with BBML3 and on s390 and let
> >   them use EXECMEM_ROX_CACHE
> ...
> 
> I just sent a series, which (hopefully) adds all the missing bits and
> pieces so s390 can use EXECMEM_ROX_CACHE, and enabled that too.
> 
> As I understand it you will start (more or less) from scratch?

I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
towards starting with a fresh core and moving architectures to it one by
one. 
 
> In any case I would pick up the s390 related patches from your series:
> 3, 4, 5, and 45.

Yeah, they are independent and 3-5 actualy fix some corner cases :)

> Depending on your feedback with respect to set_memory_rwnx() maybe 46
> too.

Let's keep set_memory_rwnx() for now. 

-- 
Sincerely yours,
Mike.
