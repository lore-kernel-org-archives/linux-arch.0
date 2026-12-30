Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798648010;
	b=vJNHalRlUcommiIIFDGOKCx+K4J92ho+D3BZn81G8drO6yJiymI42BDsUxti/Rqwq2qx
	 Yac0jtmhuzRwYiZZ8Uh+HpKdAaIbHP6OewxGWAoxIfayCS9losYSZwdhJvLWWZFFURnl7
	 UstU/GQDep/V02J48/Vfsm1gyGvVVCVBAuPquFuA6XDP2DkjwrGiVZXdYJbnozwyJdyyj
	 4smd4pr8uXXLQu2DtihnD6sk6T9tTJDZy2X6CiRXav1p+wvBaFEBagQ0AusLwtEwTns8X
	 KTFSUWE9+9J+xa8JL2imffBvgISZm5Xs7WZ8DLcKsgFMf9li95fwtLtay8D07ICVsyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798648010;
	h=Received:DKIM-Signature:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Subject:From:To:Cc:In-Reply-To:References:
	 Date:Message-Id:X-Mailer:X-Developer-Signature:X-Developer-Key;
	bh=kdguzDwBjSqP8JUDjBlV+TWtk0NUL1QysLPZ12KtsqQ=;
	b=PTYHW0itbs2Yvn/vsZt9M3h866TqsYXFUCJBtbX7HIMCVQ0fm3yhOVI2PWT4+V6Z+guz
	 lj6frm1qeLl07sZ2gXgIRsOF4MYYbe0Db7Xr8sq/MFfbHyddiFGEW9yF4iTlVsyviKons
	 KAB4sbLtxp1Iwd3QfNnwmgIehnVeo3WUMQMJdFoo27xj/ERb0pjvRoq2UiCIvJMSJwuYu
	 STd+lN8QXeD65t/yQEuekpLVRzsvNBKrUdJf4JhgBqtxO4KxEIFluXilClO5BQ9zbhvvZ
	 Wq3N/fMqQHRwWTANnjOtBUamoosNgxyABYFoUMihernsvxyodFnUViFit2ifMj4yNvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkgC0Qwp;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F449606A31F;
	Wed, 30 Dec 2026 16:26:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WkgC0Qwp
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6C0091F000D9;
	Wed, 30 Dec 2026 16:26:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798648010;
	bh=kdguzDwBjSqP8JUDjBlV+TWtk0NUL1QysLPZ12KtsqQ=;
	h=Subject:From:To:Cc:In-Reply-To:References:Date;
	b=WkgC0QwpwyLFzve/96VarAyS664ktnwKLFcdi8+/ZWo0NTjAHKbTgfazlUU8LvoEJ
	 6GbTXUXL4MZ3DE12vsMd8M3uOIZG9BVypQ9ZCteqnYHu7Lf2i0PtZ2To6VWumTq7oG
	 fnQfaMzMowug1+wGhbsGF55OOSYNsMPIrIz8OBzARnoDNSyHih3d4Rf0m9hDsxHn5w
	 z9HNowaROZRWCHk5A2i2Di58/Ypq1NbbR8EODYI6RHwLf1iFwKfmCsH4bvkO2CGmsH
	 tpF9bVxpVMT6qw995EgXueeOvmolVgNNnLtazIkDPAYCf92uxmJJsoNpI/rwDHC1x5
	 969IGihL6+LLg==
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
Subject: Re: [PATCH v1 7/7] x86/boot: reject out-of-range memory regions
 before KASLR alignment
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
In-Reply-To: <179861776034.2345675.6504557189644033265.b4-review@b4>
References: <20261224202839.438231-1-tatashin@kernel.org>
 <20261224202839.438231-8-tatashin@kernel.org>
 <179861776034.2345675.6504557189644033265.b4-review@b4>
Date: Wed, 30 Dec 2026 11:26:47 -0500
Message-Id: <179864800720.942462.7723539023475175128.b4-reply@b4>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=1046; i=tatashin@kernel.org;
 h=from:subject:message-id; bh=HBnUB8QMHkK2KK2/VryNpWKbldUGTS+mTM3hcFVVV1o=;
 b=owEBbQKS/ZANAwAKAbt3KEzbc3reAcsmYgBrNTDH3Bn1+WJUusharuxuCDvwZBhXBjLkVBycR
 m9ghSe5RQOJAjMEAAEKAB0WIQRBMaqT7LRvGvB/NmK7dyhM23N63gUCazUwxwAKCRC7dyhM23N6
 3tHDEAC/oZLUhRFTCzT8tY52q+eLindN1m4OHdKBP90LVp7bZ3L4K+dZPliMxIKhJVubo+DU27U
 oQNp4gg2eOlBFRsp8H4zU11L44rm0f6G1jttn1ItvEW/J6SMsEI/UWGVr8pC3ZawOoAArnL0dS0
 ufqd38T0ZGrd25YzUQrgdluAjUkgRN7zGoocy6lftOAeAnBv8puleAVyxBvPxn1KrA9SbdeL85I
 R3reT5pP6hx7SSyhATKBJKg471YY2m6mfeHCNB2EoRgeQE1g6EGxX14zd4jGk/hclC91fO6RHz2
 8UN883oVtqQ1oY7a70db17GPU2cMJZTTXqc9PrB2MNs8Cgk4FD9/T+BbYNbWC6dH6dEP4dBVJ6G
 dLEXsp2xsING4vjKglRxGqt4NexhMIvIzaPwK2TABxjwIflCYKnrX8sHi/pQMDolw2piDbI3egT
 RwNVHx4LzrhSzBEZr3AdEGPRcU1JsdeAwxTmmpdilSCASH1yDkUMYqO/il10h3JNVpNfLIpL4Mp
 baBGG2/5rGFAdq3MSUAbjH/Uq+RMhcGHr6XlO7fiGp7nWzveVWkCXWLkfNA8UBQ8pLjJuFnJwUk
 0MRM1AwkBMO+vCB8wjQJ3eb7y5c9CY8kx/ddWGP/rU0jHLtzMONYofHztOcQoxvMVdD6RDgekAA
 dMDT4dy4puzKR7A==
X-Developer-Key: i=tatashin@kernel.org; a=openpgp;
 fpr=CAAAB722DD22A081F0D49F35633A6A993D43B569

On 2026-12-30 10:02:40+02:00, Mike Rapoport wrote:
> Hi Pasha,
> 
> > The x86 decompressor clips the end of each memory region to mem_limit
> > but aligns the start before checking whether the region is empty. If
> > the start is close to U64_MAX, ALIGN() can wrap it to zero. Physical
> > KASLR can then select a slot outside the supplied region and overwrite
> > memory that was never available for kernel placement.
> > 
> > Reject an empty range before rounding up the start. Check on every
> > iteration because skipping an overlap can also advance the start past
> > the clipped end. Keep the check after alignment as rounding up can
> > still move an otherwise valid start past the end.
> > 
> > Fixes: bf457be1548e ("x86/kaslr: Drop some redundant checks from __process_mem_region()")
> > Signed-off-by: Pasha Tatashin <tatashin@kernel.org>
> > ---
> >  arch/x86/boot/compressed/kaslr.c | 4 ++++
> >  1 file changed, 4 insertions(+)
> 
> This is x86 material.

I will split it into a seaprate series.

-- 
Pasha

