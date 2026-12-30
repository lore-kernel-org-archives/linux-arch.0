Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798645917;
	b=PSrrHYe5VBEu52DslfM4D5GjHro9wM3w9I8YzJ4RT1VxwguZshIJCG6q1FMZMx7POJwQ
	 Fstl31gleRho6S4r2HgwVVGpgl6EaR9b7QEbdF1VrAE/Ho8g1/txK3NYas63uLlb/FYJ+
	 2DQnxQrPjQegur49Lzlyxi6C/v7pzcMOSMnfczdPo/DP866tHIH1tI85UVKwrpGdU7qtR
	 s35Ndu1daul98AdRDegxvYQ8c/ciGKkWGSozHFIdr4FVSSk0sEHVOEUw5eu8rhQx0w8Zf
	 aPaCSgMtI0Lp6spAhPtXB4d5PIZC2EJQ61vtwJudhkAdi9Kn4hT7Wdt5PXoRTrGVHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798645917;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=gJBa0BDmAwGkHoVU7MxDxqiKRa6bguM0KG6hXvCGbxc=;
	b=ijgLE3PLlawWn6oM7OCJ4YwdQHLegE08l24XTTbiiIeORKE9mtSdEd2gDsTvcGVDLuK+
	 SOLJB9qIE+zv7zOu6UORJPqEAcRYlOy/4ZlHBHxpIG7Zcl0RCZpg2+nmAPMmOCwQiZtic
	 3veQD9WL4WEBm/x/o9dpij6JBi9T9TNNSQ5l+bq/Irl2g8FpydyCPylQ+q14vpjAhZG6n
	 jU6VU3lC8SVJk8bvKEKNxUgEyczJKmSaZAmNkpPvV5QUNlC3lDa/BP5gLDOl5i7XlGxLq
	 5QfKbsRXfh+ercfmZrkUxCoKVixTrzuuVn6hqusQIXKL5eqYNwVeMkIEH04Q36JTlVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5dKYnzO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 669BC606A31F;
	Wed, 30 Dec 2026 15:51:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=U5dKYnzO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7450F1F000D9;
	Wed, 30 Dec 2026 15:51:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798645917;
	bh=gJBa0BDmAwGkHoVU7MxDxqiKRa6bguM0KG6hXvCGbxc=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=U5dKYnzOuFZj5VpWUGtUV82GlHXGq1eQdorTW+AfgiRWJIQTitGDBtrr6DKvOLEmz
	 6dsIzMSEQSJNjs9Aga8Fm9Z8zi312Yi2xV2GVLknFmTNk8rf3Ucf32W5AZJ3j3fvFm
	 /LE7JG/2czDMNl7l8nutRmB7idOxnd1XeNNqYUI9KnJjAtJ2YxBLrOgFB8VVRClza+
	 iE3VPnLFln4GrhmR0LUvWo4RLaQS+hhdU81mXymeO1/8t+kX70USwUSuqOKVBrYjp0
	 /IboYwdeG34BNcKjJttQPkHTabJHqkEmTG+qL/2X0BqaN80GyC0LBeDnc0cwizYi5X
	 MMTbExS8uHLUQ==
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
Subject: Re: [PATCH v1 3/7] x86/boot: skip huge page arguments without a
 value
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
In-Reply-To: <179861776034.2345675.15821874751270080741.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-4-tatashin@kernel.org>
 <179861776034.2345675.15821874751270080741.b4-review@b4>
Date: Wed, 30 Dec 2026 10:51:54 -0500
Message-Id: <179864591419.942462.11589336095605352372.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1062; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=4VOac0RX3jorRdbWQNZVN4Dp3hHzyzBFke39nMFDV9g=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNSiawO3ADrW7/hJLs70NaX4eEGP9xAfk6uUeH
 10Jr8gfcfiJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUomgAKCRC7dyhM23N6
 3vZ6EACDVWi9mSSeNQPoXTug0MoVSPaenMuRIWjNK2oshEF0rDY6PbzSkBkpfApu6IzvF7jccJ7
 SFunXqFI2vcUB2MkSGeLhVGOUxNZuqdQMMKRNq6K7AlZPPZZNaqRBsOss+cRAc9o3gZ86elc9Zs
 C8UB5G79YUra2q2r7CPTBKjz7DIZcxxPVIeeFqd1GtzTmt5FQVV3j9LjSc6VY0PhrnFY8q3m0OC
 ZdmtbBj17jw4m5BE7exDabeBryZGF9zHxIz2F4if4BKddS+3MQd0Qa+uPct4kxt4cEWRRNSH6jC
 V7UMtTQoHJe5DUJ0+5PhWnMRRdGb0hEVtTO93CHjmKgupPgt/X6WsgD0qgmsoTMagwSLLQRvf+L
 qFpKAP94+QEbj6uklksg0vK8/TKkisjZ/s22Bmb+XKsUgorJs2OU8xHSFLkQSoSkaDuPJKt9Oz+
 IXuQdxlEboxSzQvh68jUPORDRvoMKuklTuOBB9acLPQIsembrC+KzBVKn3rwYuIEhK4ivUV7MUT
 mdfoZbiyPvXjeLiBcqL9kbcWk30RyBU222q57wCG8GXznYja+dRDEZaSdxQ+ZkyrLBF7IA1S2pB
 xlSSDkg4fKi//p4oA0kTeJGbfeDthto9gInxzR3cportplqCSntbPXjq5yci9C1Iwa9y1SVtfUe
 t/bj+FHzY33VQ2Q==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > A bare hugepagesz or a bare hugepages after hugepagesz=1G causes a
> > NULL pointer dereference in the x86-64 decompressor when KASLR is enabled.
> > 
> > Without an '=' sign, next_arg() sets val to NULL. parse_gb_huge_pages()
> > passes it to memparse() or boot_kstrtoul(). Since the decompressor can
> > identity-map address zero, the parser may read unrelated memory as the
> > option value instead of faulting.
> > 
> > Skip these options as the kernel does and continue scanning for memory
> > limits.
> > 
> > Fixes: 747ff6265db4 ("x86/boot/KASLR: Skip specified number of 1GB huge pages when doing physical randomization (KASLR)")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  arch/x86/boot/compressed/kaslr.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> I believe this should go via the tip tree, it has nothing to do with
> KHO/liveupdate.

Agreed, I will drop it from this series and send it separately

-- 
Pasha

