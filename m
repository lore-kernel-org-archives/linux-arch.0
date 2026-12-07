Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796660407;
	b=0s/Gq1XVCmeJHDXB/bZsTBFSeSKOCqO9ORT7EkWcEj8V81ibPOw51uhQhSs2x02t4LS1
	 90SM5kcoDDzPLySU/otD4ueDlkWxAKHbDjtMrkLOrr3KLJXHY02GgbUxip2UgXomh20Fy
	 TmL7gcuQHklwxoWlYllmKnbZY2NNGfj4KtIgOqPfcDxDdWlT922jEew6RVZgCzdoOgQnl
	 7V8eVXUVIGitjCgjrutVwlWpeL6Y4wH/8P/SLDjZWxDantSRT4LXmAtRnuB081kIGdYz1
	 487mlrgatN5EOVuSrGGcVBOVCCSsHCeSZCHK3q6W356LBGRv5uZyR5MYRDXYlYiwsuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796660407;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	b=D4beYMATucVnlpvk9ozuTGw3rickE8nR6oauc2U10dddGcONv5XbkQYtGyIcLwQdkJJo
	 IU2q5fFL6pV/v/vXr3vCLw8MxWEpjGuljNKENZyRy7Iyd/fg3gSuC2B4xWLS4hxEQxuwC
	 AYSNOVfri64yBg+kZmPAn8g1cmteJZgQMPMSiZTUgc+PQX0J2K986tPkMT+W7vHrRopoO
	 Sbcfl9bXiRC4li9crexnMak/OviFTGkQkwOQWIQUnuxZYuEMssUioOiXYZPbwrEcuQRV7
	 QPmp+litIA30Bn6Qlx3kLfTKKSvqTsBl6WrcJ+P+9aGtygUUwYXMBj1amP4qWOvsADw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C4C0606A31F;
	Mon,  7 Dec 2026 16:20:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Cqdl9vbB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 68B641F00936;
	Mon,  7 Dec 2026 16:19:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796660406;
	bh=Xiv3IFU76m2g2YP311kSvAU8+JpJsTzU3zxrt3yruos=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=Cqdl9vbBzFSQxPtC35R0a5AGD0rWhNVfCkpVCb70WpwzzOMuyuolW8ifDR5cCIFjT
	 PvUqu8a+6ac4yACDz3EBUA9tapOIsDvCq6XV9LD1q2IGu3vA8hN/Tt1z1I+q37tDzE
	 OgtzdpkVxrKW5w5RkkOvtKvqccQScV2shK1w5JAlsXLbft4EmPqONDu5eV6KD7nIc7
	 9pW5zHvKYwsfJvqAl85EzMSrjv1+u9H37zQdp2e/xL1l+H6EFAkPIiVzzfNhFwDnJt
	 xt7hIp9AUM5zfzcKW9Bd9TZgv3/0jsJl8sAvhjC7ojdqpbQCcu3nhu8kINu5/AvvmS
	 2qt4HV0Avk2VA==
Date: Mon, 7 Dec 2026 18:19:50 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Heiko Carstens <hca@linux.ibm.com>
Cc: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, linux-mm@kvack.org,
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
Message-ID: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
 <20261203104925.77590A0b-hca@linux.ibm.com>
 <axF9BESVLl_aMnLm@kernel.org>
 <3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
 <axasUJOknSdOWZfc@kernel.org>
 <20261207154905.27838Ecc-hca@linux.ibm.com>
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
In-Reply-To: <20261207154905.27838Ecc-hca@linux.ibm.com>

On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:
> > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:
> > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().
> > 
> > True, but the essence is the same :)
> > And I like RISCV name better.
> 
> s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> would have been named set_memory_ro_x().

> But maybe it is only me who sees some inconsisteny here :)

It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
single syllable :) 

Do we want to vote? :)

-- 
Sincerely yours,
Mike.
