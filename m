Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796648547;
	b=0hr4tiI29Wh33OICbRVdowVzixdDsYNvr+7Avp7mS13Hyruyx734y6teFqJsZy0qyexd
	 rbDtN9L4vwo3tGR9wjNWwpANMm+Zj9Qg5DPkDq3hTPq0HJVr9kOKioZGm1DIoEnX55V7a
	 W+lAXFJD81VRGytnFPXP+HibXAd2KlRzKrso+o95X/KOzTq5MRPu8KRdfcwTArtd2yKOo
	 UGOLlGWSHJmyZlvo4PPvYx4dkJNNZCBreYhdq2YdM6HAGZ/aNe5cFpyeX3CmAMybVXdmq
	 fkYDnMaZigW4B7EW8n9xCqazUjR6SKGXB0gYXAP1iX51OzzemVuMNIR7I5XZdX6ctdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796648547;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	b=S5b+qhZogFW0Jm598Q50NHPQnxaT1ASkgo21lBzd67zDw4XX2mK87RYaYS2VAoMg5rd3
	 kJvOC/+cZTeucGbgf03ZMGvN3Rb9TdfPtAoKG8HOCFCqWn3MfPfGvCdYI9f4HBgniKaYX
	 0zEnpUcg7NLdoCD0zwlZyb557figkZX0HYBoyMWIvlABuz0gRS76HW7lq5QLra4BJpg18
	 slzqmBXqv4DUHj60TFQzHuqd/2O8mKfBHoZL7pdDPowUcNqSVZkV5XJWEQi/yhp5ocpBc
	 GW06fNjm117+Vl8Vy/YvcTUdwnsm8p+YX9CQwtmJiifW9r3+ID7Du1s6qlM8tKfwGyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="HK035/Jm";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68723606A330;
	Mon,  7 Dec 2026 13:02:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HK035/Jm
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6B02A1F00936;
	Mon,  7 Dec 2026 13:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796648547;
	bh=yD8++utmCY7bkuwQCF7dEDOqt+V2qeuxOuXuBQGIrhA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=HK035/Jm9kHw1uprNyr4qsUD4vfbpLUghQ4/pk1p6Kq78yZ6w8z1EUZnhJW6kLYhS
	 cb3rry2tX90m4pLV1kKVdk6U+O4rWHanb3M8BwGN38J7WcCTP4qJB1M+fyBBhAPiav
	 7gtn2kMomqx0BztlwwTjKtADEvm1J8hh1Cr1nTV8i9APaA3A6re6Knc10L10A5fROO
	 aFuw8dmP0wM7A/O18DaqRUPriH7zkYa4XQenZ6hvcEcUxkQvXmm87H6DCzQ8tz+u+M
	 pNOF3jvG1XexO93mrfSBk1LYL/TNU0JGG/qDp4XcutlAKhXydiJOGPNE+uLtwsbJfv
	 MPVpDVax2aKeA==
Date: Mon, 7 Dec 2026 15:02:13 +0200
From: Mike Rapoport <rppt@kernel.org>
To: Dave Hansen <dave.hansen@intel.com>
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
Subject: Re: [PATCH RFC v2 00/54] arch, mm: create a generic
 set_memory/change_page_attr core
Message-ID: <axauVQWMGjyCcgAb@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
 <20261203111354.77590C3c-hca@linux.ibm.com>
 <axF6cBIo90Xpdbqr@kernel.org>
 <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>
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
In-Reply-To: <803076cd-edbf-4690-bac0-8e4cf2a51ae5@intel.com>

On Thu, Dec 03, 2026 at 06:58:04AM -0800, Dave Hansen wrote:
> On 12/3/26 06:19, Mike Rapoport wrote:
> > I'm waiting to (hopefully) hear from more people, but, yeah, I'm leaning
> > towards starting with a fresh core and moving architectures to it one by
> > one. 
> 
> I know people <cough>Linus<cough> hate flag days where everything gets
> moved over at once. That's my main hesitation about doing something fresh.
> 
> But, maybe a nice set of unit tests *and* the x86 code as a reference
> implementation will make that viable.

There was a precedent with the generic entry that's based on x86
implementation but still was done from scratch, so We can try with
set_memory too :)

I'll experiment with a fresh core in the next few weeks to see if it's
cleaner/nicer than adopting x86 implementation.

-- 
Sincerely yours,
Mike.
