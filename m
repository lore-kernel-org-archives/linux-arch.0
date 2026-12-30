Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798646861;
	b=3tpEBb+cI+RXUgoVK7gENQrDrBZZJtZi6Mo1pGvd02FAfQ0d/6D8Ps2I7hILAxYe/M+A
	 0dCj1qB6b6MyRRMD4ERTAe7Has0R0Q1a6WLt9GB3z2A0/PE1ShhYdURkrMB4dOM0u/HYH
	 v7oiDKRlBC8YpES7muBRIUU7kPqt6l9rELp4R33kjlmaOBfv6JeXV4jpor43MIuUGWO2t
	 627M5Pu9F1S8Z0soVQKOG/X/UIOkn4dzOvH9PnsnxeYC0itqiHvkxr8H+ICcJoxWM+6aV
	 KX4R8FP8K++vvcTOSpiH1cnLqk4zAxyPxUX46vKUkg3ug61WJ+XoQoSeHG6d9Xq0Tdw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798646861;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=0+VgBL0UuC+5bo1YxT2EM5cBD+dpbRvQgpRuFMjNU2s=;
	b=a4XumnAlMbH82HRqczWGIrf18quEcuy27vH4yZwMPYhwIGCUmTH1UdQKEGsBs8Lps42+
	 o8BmEMem/wjwXQklkOoAAxxyHN37wbf12MDMcsi+YPdjmzUBtjKpD7GdtyYbXRxASwwko
	 VBx+E3EUct4GT5RRx4dYc6dDcTNccrSuPazJye+AY8jPl274PsJC0z0g6vlVHaQgN8AvB
	 cH78h5op7uYvi2JqROGBLG0pKvQQajAzuBcXbNm9O2lQx7hWF7QRVVajg2F5rBaVB22a8
	 Ebbjqz7YxKtug3ag1wTwA0LU3HgCXVCU2YJNn0b/1Y9IZqPOk/Tr1vae5wruo/eqLtQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obxScStn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8822D606A31F;
	Wed, 30 Dec 2026 16:07:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=obxScStn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 921041F000D9;
	Wed, 30 Dec 2026 16:07:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798646861;
	bh=0+VgBL0UuC+5bo1YxT2EM5cBD+dpbRvQgpRuFMjNU2s=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=obxScStnjyjsRKvmPz9xuigPIjg7VsrqolMEuCARPuj0qFIQawsaFD9Tv7kLCrld/
	 HC3VnFx7UtGpjhbqvolQuIcpi7aHPWKhUsw8174sCbJcE9HQqiWIa6WsD/ZT0LFb1z
	 E+Bz1NPY6FntI5ONxTPf7zPCeEa1zzu4ug1XINPw1QsmO5T95hPJT6U2vpwgOgkWVu
	 mSX6aHkuchaaSr9ro5S2Tzg1SfVgVz4qaCUAvI25H6RM5D9uhnUeV7RYdFc+6sL7EM
	 1dlj6lXLL76GWaN7qeBCo/vmV13e/fyVmPZN8g5gcps0HJNCrOuaN1vgRtxLDQcxQM
	 SuwysmaL3aHLg==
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
Subject: Re: [PATCH v1 4/7] mm/early_ioremap: check the mapping size before
 counting pages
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
In-Reply-To: <179861776034.2345675.9769484159773129082.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-5-tatashin@kernel.org>
 <179861776034.2345675.9769484159773129082.b4-review@b4>
Date: Wed, 30 Dec 2026 11:07:38 -0500
Message-Id: <179864685836.942462.13747376399816006890.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1272; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=zUrA6Ff6OKBBmuolWjG9iDb4OkGbF8NvlRKQPEcS0CQ=;
 b=kA0DAAoBu3coTNtzet4ByyZiAGs1LEqhsmmjDPYizhl8SFPLnahkdtQ2BOyzeexm4OHRkCk33
 okCMwQAAQoAHRYhBEExqpPstG8a8H82Yrt3KEzbc3reBQJrNSxKAAoJELt3KEzbc3reYlgP/371
 e/EhnJzp1Vwrjl/A+ep0/pz/nK7Mr8QmM0XNWbOdsRhrgfVdzIUb/iKfmOvh6VvgXvLy6XgzsXd
 2rkJCGRRv0wGVJMsRQVc8wlzuZoRMxiw3oW82XbqlAqw+GkP+iry3rwVyi4XzLVC++apgE3FWSc
 KyL9d2rl0QwVQE3xHiSLJW1DCR/Dp/HGp+TqdN542v1tZoVukLoPW9hRUKvTEb+ppPDvcuhiyEp
 i6gGz35Q+T6/38Te4TTAOtYXJt0L0QArkDkzWlo/YVUYIspsreP5QAvCHUSYjrfMGR87iETRzmS
 VTz4b6P6iLKpcmu5IWL0XSzk7ZLCoN5EcJGC5COUq7+DWLF8mI8COuPIVLWq2FQB/gOX370srRQ
 /TN4f93hBxSmoYXF8tItmMmRhjBdEba2saz7iJpWBvO1dA4dScKcTt0bCpwubdsCmC3i3GPBsd2
 V8cwE+XLjxCIn+Ck9k0QlHl7g3LRglu7KoeuNUc294hrJyQsMnQv1h28UQn5m4OdxyQFsW/NX60
 AH5Aw5dQGRmW478HhelWl/mewS9kV3xTc2HQ9e6U+wBJrsAd1xzNgRjP6JAGOXPXA1j9P4u6JhC
 3ojxfekZ5u1ZSe7JGQC8HRtdGDWaoTd9rkcpe1XBjFtm56zNJdqlrtAQ8SSVMEJS0pltheWl6Xp
 Tk+NK
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > __early_ioremap() converts the rounded mapping size to an unsigned int
> > page count before checking whether it fits in a fixmap slot. On a
> > 64-bit kernel with 4 KiB pages, a page-aligned request for 16 TiB plus
> > one page truncates to one page. The caller receives a non-NULL pointer
> > but only the first page is mapped.
> 
> How realistic it is to get an early_ioremap() request for 16 TiB plus
> one page?

It's a defensive fix, not realistic with valid data. I'll drop the
Fixes: tag and update the commit message accordingly.

> 
> > Check the original byte count against the space left in the slot after
> > accounting for the offset into the first page. This bounds both the
> > addition used to round up the mapping size and the resulting page count.
> > Reuse the same slot limit as copy_from_early_mem().
> > 
> > Fixes: 9e5c33d7aeee ("mm: create generic early_ioremap() support")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  mm/early_ioremap.c | 21 ++++++++-------------
> >  1 file changed, 8 insertions(+), 13 deletions(-)
> 
> MM material? :)

Agreed, I'll drop it from this series and send it separately to mm.

-- 
Pasha

