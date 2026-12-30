Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617791;
	b=ZifDEbDLWGiWmBDHZcEkD96mkJyya7AU9M7BT10jCCXNaTh4PsQEjFetBCE1fWMMIVHe
	 nisBG78Ichf/T3AvGqIOaRjxli0eXgTYC+pZkaVgvW4WOVllIhqifJws8x7PTg6Km/lzH
	 hBMRjA7+Mw3vYuJ6x3Wby5m+yz1giBDjEmTYPCmaz72Rn0UWaecyeb/hmAykNPn6bGg+J
	 05BxU8Sz3BzYuI2C4M4ZfTDQNQpIYebtfo9SMhroZ7U/8lNdNTphJdaYBEaZg5IynGwum
	 hMskfJgnlV8jEJTVpr2G91dMvubA0lZZc8X4X8pNXqtcbp42btpiU6SONGNy1M8mGlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617791;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer;
	bh=3fCxZENAiO4nVcEi9Bc5w+FutDurtrMJW33DlXHPUVQ=;
	b=H5hCkKONzHbgHsQfaxHy6wZGupNF6pc1IQTAOParBtdt1JyGSuL3ejHspDWJ8iEp3MNs
	 2ScVJNV9BP1yhAs4kojROAKbgQvVG3GpE+1gdOKBLveObnUf0/fETTwV4cpIo/qWYks/R
	 H1cFsQp5KFqy3eyD+xNt7+GYukjfDydHS5XtNXRAuO7BGUdjZqYxbRQMqNrcknazYDdbg
	 b+bYPYIyxqckaf6T4AJpTDcebxl+CFZwSDIib1Pnhn3sSZ3rpn8nDEatARHhrzi37EQ0I
	 n+8T4X5VPvqg3ba46Ozf+VQ52rsh6sj+TzZw6WrInL/eeEjMFvDoTchwdVf5tsTrTmQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLQWoP1l;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BC5D606A335;
	Wed, 30 Dec 2026 08:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bLQWoP1l
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 21FAC1F000DB;
	Wed, 30 Dec 2026 08:03:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617791;
	bh=3fCxZENAiO4nVcEi9Bc5w+FutDurtrMJW33DlXHPUVQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=bLQWoP1l6U634UXQ/OUxfRDb/Vq6pnO2IKIE4EyF6ByBiTxgQz6WUQBLnlxZIDvoj
	 GhHAWKjMkRURpEoDa3ROgGoVr5vExisaCxBfBoPEnCjdTr94XlwsLL9Wx4QEUo283l
	 hC7MlE/Xr2Jkzx4l56EGArcScBG9/F/yqCO4dtHK5AtweXnyK2Xfyy1pGOcNeoK2k1
	 oitxxgZhYaR2pfkqyWTTunV9bFtJcV2hn2WjZ59UMqaIQG4FGlEEnb+eUKiszFCfmc
	 8HvRbSAQ3hcZf+7m9TqiWJwvB0/ksCi9yEcJvq6X06qAdMRD0qCSdRv232dM1qauxo
	 Nnoh0rttKyyhQ==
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
From: Mike Rapoport <rppt@kernel.org>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de, 
 dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com, 
 pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org, x86@kernel.org, 
 baoquan.he@linux.dev, catalin.marinas@arm.com, graf@amazon.com, 
 hpa@zytor.com, liam@infradead.org, linux-arch@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-mm@kvack.org, 
 liveupdate@lists.linux.dev, mhocko@suse.com, msalter@redhat.com, 
 nivedita@alum.mit.edu, vbabka@kernel.org
In-Reply-To: <20261224202839.438231-6-tatashin@kernel.org>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-6-tatashin@kernel.org>
Date: Wed, 30 Dec 2026 10:02:40 +0200
Message-Id: <179861776034.2345675.12384196765224233417.b4-review@b4>
X-Mailer: b4 0.16.1-dev

Hi Pasha,

> early_memremap() checks whether a range fits in a mapping slot, but it
> cannot tell whether the address is aligned for struct kho_bootmem or
> whether the length describes a whole number of entries. A partial last
> entry would be silently ignored when computing the entry count.

What is a real world scenario when this can happen?

> Reject a zero or misaligned address, an empty or partial array, and a
> range that wraps or exceeds one early mapping slot. Account for the
> offset into the first page when applying the 256 KiB limit. This lets
> kho report invalid handover data and skip revival without triggering a
> WARN_ON() in __early_ioremap().
> 
> Put the checks in a shared helper so the x86 decompressor can use them
> before choosing a physical KASLR slot. It reads the array directly,
> before the receiving kernel calls early_memremap().

Do we really need to touch the decompressor? Isn't rejecting handover in
kho_populate() enough?

-- 
Sincerely yours,
Mike.

