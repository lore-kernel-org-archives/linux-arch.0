Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798647883;
	b=yhDoOWMpuM08I2xFD5dXHeibmw8fFKZ2jwF2rJCho3hYZYkl3BfH44DbKA+h3rSKEkuH
	 S9qQA8s6SpC3uIiBzHDtSAYDQLfQ3NXVDfND/ua0QbqY8TgFYk0JK8WjQkb7o4jF7RhfZ
	 lD87th0NA+Ieeqg7Z5jOqLQo2bNvmR5i1u2QW38sWJoS+zzGJClnWTlbinRTRCwfRBibR
	 TT8jHI4pXCHCjCK4m0MnLcxLrVaUBGyQoI6iKDFyJpKC7olAC3IGKa3VVjXVp/p95iFos
	 pV0jfRgfm1egGLKyaVpBUTGAJTY4mfHwocJ5hFb4r0j7r6Jel8eeATpCNw7e1WJ1h9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798647883;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0bwiNNm/7Gp0HYWwqwrYiAxkQmqiwcpeKOrv58F86ww=;
	b=sssB/yX9t7yjfndi90O+EXYA8QiqY9S1yyNbeeEyydjnUP98k2mBJ2ol96NHx8Xz+sPU
	 7PJTh753Z0mZ3APGj46S3stFGYEPk8Jfz6Or8pbJn7Qm/2iQJ/OfJU7fyosVHM/PCr+9A
	 4gEaoZIerrwrPxVYUXWWQxl+SgFG51BAf5h+ez7gQeoQTcw8ZUd/1bSw50NjpC7xmtt3o
	 nCQYtvU2sGuMU+EAMIjcWw0U8uWImaypLxXs44GEYNto9YBu8jvaHY0cXBlvQQhFCHa0K
	 zCOCjSFTT4xfRuBVaKkd/8rMI2SFjACwWzl/X5F1skdbKRvimSmuyVyfXQ2uyRVZg9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvvkUxFz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11C29606A31F;
	Wed, 30 Dec 2026 16:24:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YvvkUxFz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5E74D1F000D9;
	Wed, 30 Dec 2026 16:24:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798647882;
	bh=0bwiNNm/7Gp0HYWwqwrYiAxkQmqiwcpeKOrv58F86ww=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=YvvkUxFzgngucoasUu+K4ICtw3NjrYuxPW9IKxt7U8O5nwEVngsuaWnozmgVbAl+K
	 e6b/kGwKi5+9WEl1ZPdhTpYB+9IEAkpMiZJU+YeYDewOvnkzrRcV3QgkmU01o7nIJ5
	 YpM4nBfHe5d3l84iE/KQztAQYkUkmG9CwCHXBULsSKgsjuIasfvfy7vXz4SkuZn8IS
	 3ulC1Bkg70629hXuzY9PD8JB7TMhyvxUTpXtxubFhR/iegIQeXbJmRseplwML4NEfA
	 2Uo9TFyDfjXjC8LniwrfXlUiGjfhZVvuxb1oVlEPeCY1JIZT69FLUUx4knbAQJFRzw
	 84ljuZDtViARg==
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Subject: Re: [PATCH v1 5/7] kho: validate the bootmem array address and
 length
From: Pasha Tatashin <tatashin@kernel.org>
To: Mike Rapoport <rppt@kernel.org>
Cc: Pasha Tatashin <tatashin@kernel.org>, akpm@linux-foundation.org, 
 arnd@arndb.de, bp@alien8.de, dave.hansen@linux.intel.com, david@kernel.org, 
 mingo@redhat.com, pratyush@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <179861776034.2345675.12384196765224233417.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-6-tatashin@kernel.org>
 <179861776034.2345675.12384196765224233417.b4-review@b4>
Date: Wed, 30 Dec 2026 11:24:40 -0500
Message-Id: <179864788013.942462.9275114343775295826.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1746; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=3A9ejwJLtY89NCN2qrYxHq9JnRJ6T2zzXkViNxdGDp8=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNTBI/2BW1IdkhCwhqrB1Ds8+0kosuWBzNWWSy
 IeBtY92F2aJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUwSAAKCRC7dyhM23N6
 3sEVEADH+yZPsEo/OO6KvUMepUIxbdCNHuSXH5ucUSHr+ic2RYmvO6u8WqHMwlttcnZDe2cjbTe
 w9aZqnreStTtsz2dMaquXrGuZgte9u6M/WEgBMNWhm+YVXWLBtxNuw3f4oDS7/X+3meFWZKnq7P
 Fooy13X4uRXLv0EgcJh9eY4wpsNtHl8t8csOsB95Zd5D2KR99beW6vondDab0C8iFsu78zGfEbR
 XuJD7+zAgYVbGvAdIV46Bsi9WSlDAEieJPTYFQgx0xO6vo6a54c++dqGG71MYgUCvCVLTIBHCAS
 xnF8GTz2JNnlwxbg1Rqgr8vN3sWlQPD/6YLlxb8LX3PpYNfY4Xx288g/impM1khxfQRnKMarYDt
 mc7S5hVlVUOwWv+kLtJQdSrC1JNwNqnWp/vNA1OSSeZN1nLq7dTqOp6hKoaemE1J+s4TH+QL09M
 YMNN9tHoKkqYPQcOreBJI0L2Yj/bfGOGDYm+oHv4X5976wsFy8fEWCNaIGvvhv1db6dSro/PrYO
 SeaLtglJvRtPRieR97S1i2Rs0kDbRxny3EHQclQopyqcHl5uosJWYX6VFDeVVooSA5+wmXM1/8y
 L2rxfmuUnJslV8ZoJxKDJsJ0ixQh+kWgWbC/5K4Y5rP/AIMe03jcaWR9fJFJYNp2Q8WSkWHlW+H
 xtlFm5YrVivKJ/g==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > early_memremap() checks whether a range fits in a mapping slot, but it
> > cannot tell whether the address is aligned for struct kho_bootmem or
> > whether the length describes a whole number of entries. A partial last
> > entry would be silently ignored when computing the entry count.
> 
> What is a real world scenario when this can happen?

This is defensive hardening  (which is why I omitted Fixes:), and also
emphasized about this in the cover letter.

> 
> > Reject a zero or misaligned address, an empty or partial array, and a
> > range that wraps or exceeds one early mapping slot. Account for the
> > offset into the first page when applying the 256 KiB limit. This lets
> > kho report invalid handover data and skip revival without triggering a
> > WARN_ON() in __early_ioremap().
> > 
> > Put the checks in a shared helper so the x86 decompressor can use them
> > before choosing a physical KASLR slot. It reads the array directly,
> > before the receiving kernel calls early_memremap().
> 
> Do we really need to touch the decompressor? Isn't rejecting handover in
> kho_populate() enough?

The decompressor runs before kho_populate(), and process_kho_entries()
dereferences kho->bootmem_addr with no checks. So a bogus address/size
can hang before kho_populate() is ever reached. Also, if bootmem_size
is smaller than one entry, process_kho_entries() returns false and lets
KASLR fall back to EFI/E820 instead of keeping the loaded address. Once
kho-ro allows FDT-only records without bootmem, keeping the kernel at
its loaded address is safer than randomizing into EFI/E820 if kho=ro is
omitted or overridden.

-- 
Pasha

