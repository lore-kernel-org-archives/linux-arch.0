Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.97.179.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796752880;
	b=sjqNojknOhmtIWDW79LYozg6sTUAHUHdDj67gfM8uuWFrKmtmh7sVMJoag9/jpu+SaPZ
	 GwUnJmPtxCr1TEwB6r++bBxm7ID2tHb/lqqndgaSOykZZ4rDwjyZUGmvUToQY4e59Uqme
	 1vyPQK0O8TQAo3+viZyy+B9RJ2OQBzqen9ie/QD/D4iguWEFAzFk4jMrpCfazmv6g1cI1
	 O9Z+Uv0gQJu0GQsOTABgb9z8/BnxQrTT3FaWLxE8hEuBatzsJqSttP4z5no2m9LwVCu0p
	 cn/87jMAOL9b7URKwAqck6319LXTCgtSuTHjy0F2+vK7hUoJg/16+WdEfQhjQt09mag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796752880;
	h=DMARC-Filter:DKIM-Signature:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding;
	bh=xlMPzVGzrg3ClakBaTcHnca6szH/iWGiPg6dhAdzEFs=;
	b=AGHHNLMkxkH9xJPwuwxCiBF3KsFCFEjtxJ+T+sZkWTgVVJHWsHJy22JuF0LFXbH+TMR3
	 wcNBGDbYCBJTykYjIODNcsZcPeNw+SButEXOZRbHYmgl9SiLxDqR/eYKwQa+rgTNVCh4f
	 L0iBkBAwYGvHxTMafxVkbt4s/+P6SQnCU3sQkU5nBhriOmuwZv0jSNOazOm8XOi/XBfzH
	 b6hsSeoIEf0ObxNuiXYRJs7iKb+CWRd4L6S3nyTlmcaXCLP/FfC9jlqlNoMV3UhZRqArc
	 TpQnZGCbyxg7jyI/hDHcBmmGebzQL6n44oUfISL7cX/OqykgN+MhBLODVC81Fv/p72w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=igalia.com;
	spf=pass smtp.mailfrom=igalia.com;
	dkim=pass header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gJCvJ7IZ;
	arc=none smtp.remote-ip=213.97.179.56
Received: from fanzine2.igalia.com (fanzine2.igalia.com [213.97.179.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4425A606A31D;
	Tue,  8 Dec 2026 18:01:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4425A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=igalia.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=igalia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=igalia.com header.i=@igalia.com header.a=rsa-sha256 header.s=20170329 header.b=gJCvJ7IZ
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=igalia.com;
	s=20170329; h=Content-Transfer-Encoding:Content-Type:From:Cc:To:Subject:
	MIME-Version:Date:Message-ID:From:Reply-To;
	bh=xlMPzVGzrg3ClakBaTcHnca6szH/iWGiPg6dhAdzEFs=; t=1796752878; x=2112112878; 
	b=gJCvJ7IZpsufaPAqnP4Cy7hPn+pRUqM14lSoqllkwxLTyd0xJBFS/MU1WF2MrbE96+ca2K4ivdK
	o+mIfOGhA+n3NG2ZF7kVIRV6auwUhzMV34zTNLqikAqBqFiimhGbY1HvcIIkMmnAHsuUItEvHquTj
	uKnw4BOucv3ffzD0gMFPkEG+Q9xyWVhk7bA8OPF9vHnDuxCD/kU64fdgyf5ObHEgd+ga9uarHcBeY
	uJcgdWXIBBuadb58DQKmpZhoFIk//ET2RWRCs9xWZrOhQAYLNGcoWlTtoqRWRGslRFhA0j4YKSznX
	vKAaIUBj+rGVa/EomSo1X9+xM0mJ/aYXQhGw==;
Received: from [191.19.134.178] (helo=[192.168.15.100])
	by fanzine2.igalia.com with esmtpsa 
	(Cipher TLS1.3:ECDHE_X25519__RSA_PSS_RSAE_SHA256__AES_128_GCM:128) (Exim)
	(envelope-from <andrealmeid@igalia.com>)
	id 1xazUp-00000003acC-38p6;
	Tue, 08 Dec 2026 19:00:59 +0100
Message-ID: <843170f8-0714-407c-95eb-d8aa01cad183@igalia.com>
Date: Tue, 8 Dec 2026 15:01:04 -0300
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 0/3] arm64: vdso: Implement
 __vdso_futex_robust_try_unlock()
To: Catalin Marinas <catalin.marinas@arm.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: linux-arm-kernel@lists.infradead.org,
 Peter Zijlstra <peterz@infradead.org>,
 Sebastian Andrzej Siewior <bigeasy@linutronix.de>,
 Darren Hart <dvhart@infradead.org>, Thomas Gleixner <tglx@kernel.org>,
 Uros Bizjak <ubizjak@gmail.com>, Arnd Bergmann <arnd@arndb.de>,
 Davidlohr Bueso <dave@stgolabs.net>, Ingo Molnar <mingo@kernel.org>,
 =?UTF-8?Q?Thomas_Wei=C3=9Fschuh?= <linux@weissschuh.net>,
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
 kernel-dev@igalia.com, Florian Weimer <fweimer@redhat.com>
References: <20261105-tonyk-robust_arm-v10-0-366ed4a3435b@igalia.com>
Content-Language: en-US
From: =?UTF-8?Q?Andr=C3=A9_Almeida?= <andrealmeid@igalia.com>
In-Reply-To: <20261105-tonyk-robust_arm-v10-0-366ed4a3435b@igalia.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit

Em 05/11/2026 23:23, André Almeida escreveu:
> Hi folks,
> 
> This is my take on implementing the new vDSO for unlocking a robust futex in
> arm64. If you don't know what's that, Thomas wrote a good summary,
> including the motivation for this work and the x86 implementation:
Gentle ping on this series.
