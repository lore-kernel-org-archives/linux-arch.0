Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796914163;
	b=HfTyuvXg1fy0zgCpoHEgrpN1rByjF0JXtA1mEPObd7rVIYSt2kbEmonFI1ockv3ZBm8U
	 W6n7OVF5UAYWWdDQ7kFSUYKWuW3iKfBjuIaNN+xSwI/Wo9TafOWoSMO3y8ptiDaESGe5g
	 PLvlELNeVEkYiDtVV/ztCdmqwMUBkeHecHyxYKFTDnwZO9KlwNG07LeJqqAIO+Dxeqdo0
	 eLMtCXJ+95c46fe8z9rvmanLAQ3QAiFacCCOgkfU9P1cpXnaBxOvOCtKRPSUlEquJWjSt
	 JoYyg+2LK1qkyMrqsILhojnz3KVVw7zo6nQyFmGyHx0T2+IpxZl0vk4ZowwN8rIIpXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796914163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
	b=Xr8HY4wbhihnX19o0eEurwVYFWDiu7oG77kxlRJtQbzP79W0IuNW0WMFnt3MpZB8ZqFh
	 Ph1bvPcwit7tnteKRUzCFfb1aJzJQnZdk7v3LdvvZnj2tNbdMSVLsT2zr0XHCBvUn4D6g
	 ElciTcKZn3bU+oM+79FPSee2oVH1VgDKii6380CVEpLNvZ+1PhYYrsTy4K5W1XpMecq5L
	 dCAVJ+tNCASrPVNWz2OcP36nZZIo828iY5em4Gm0g7JM6jDTcNmj+LuFbOtrb2IfbXcH0
	 W9itkQAOsMBS5DiFOWJqg8EQ09SrnhCxciFKehS6LfYApu69/IAhFi3wH63/ijiaTFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISoumlg;
	arc=none smtp.remote-ip=209.85.216.53
Received: from mail-pj1-f53.google.com (mail-pj1-f53.google.com [209.85.216.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BF47606A336
	for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 14:49:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BF47606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IISoumlg
Received: by mail-pj1-f53.google.com with SMTP id 98e67ed59e1d1-3b567ae3d54so1293190a91.0
        for <linux-arch@vger.kernel.org>; Thu, 10 Dec 2026 06:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796914162; x=1797518962; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=IISoumlg5GsR5d19ehmERsi0+vvzyC4iWZXiWVB5PkcQJlkWtosn+CeqzOCAdqsKdE
         I4Syyd2mgZbxZZ9Gn8KBlTuGsjPHTyebqyvArMjyCyxmC6i78imb/V/GpVwEbITA/XoM
         GHsIM/2bFmjXP3zuSSKPytO0hmGfpVagDBjM9hwsXlprj3Fbtr5C06INGDdeBaK3hU0Y
         +AjQGwxX+em0IO9TlC9a/TE+Nolp4M4m2yxazkRRPcEB0gQotYbQuq+A7vLHW01SBmXN
         0SrEGvnPF9pA8O6qkzXf3QrTEggvfb418wbYqMP9YaBDZsmkbM13Ynk6xAYOMIe4kl0e
         6/Pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796914162; x=1797518962;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yT4puwbwtxcljbdb4gHo6PRZaA0hUsVQZTN1v2bGzt8=;
        b=dHh07MnTYrYjAl91caR+G6I8YS/r235nHHa1RDApKwwdMmf8x8U0/x9/sec15zaX25
         x/6W7yohZwpCEzkLVCDTl/h5DkfE83VseML6rC2KLcFzrNQmNcoXtI/q0w3Fp7ianMYd
         uww+L8ydhM4zMdXTSjOLbxYSKRUpTzyP1UVcOhDXg8wRYDNd7UUDyFkUxizRQ+D/sqhL
         wam0oKrj7tTrxkO1lxBAJXI1CvPb0IYGNuntu9ZGHhV1unS6eJNv5w/GV/yyP4wIdJ5N
         bX30LSi1SN08Utmj2MvfhSTMl2lkvBG7hT2yPmwSeHcYTLQOYw004Dl8uZRS2NEvDoXk
         rIbQ==
X-Forwarded-Encrypted: i=1; AL+hErFs+oKjvTzYKSNt8P7hC5lEtk8OG5A/lbma9cM4kSOjIUXgIFGJ1HafBmq4ewcwNdtz4fSWM+kduQWG@vger.kernel.org
X-Gm-Message-State: AB4q+uFyQCQd8tntzFQNvXtPG71bt2QZckHsWuChpITEDDf0rxjXFlPh
	9OcUZoSf+WB5EpmotugOrH9l8VBaiBQ98dXCi2rIHmIVhxdx+13erRzg
X-Gm-Gg: AZFdTZehncYQytDHPsY+ra6n0HKbee9Lf/QHATNnhmuv/RIST2wgX/qaJ48d7PJnJGv
	wTei0yHvqB0LIsAh8UztFu5aYlQsdkidoBdQWGrfdLPs7wxUNYiSqZbgOnVZ5wN9H1/At/ovbLT
	DMPHWG2a9Zq//4cMNlgQz+A3ttqCg+QKfTT25m9rK4XBHeGGSURY93XgOg3Pg6yVluKNKKPV4Vs
	5EMY79YpA6rRmxtGqzJiAz0HpRlGyWba4b28+vDaihGMrOjsTHjb2AwQEeA5dBVNVyFt5CLl6Bz
	iBTrLSuI5Q4YdCrHrm7RJlve0uHn5R70eJS9pM0np8C3MjAqpuAB8gJebgaCEl97ItSGi6OiaPC
	s/VihUKzl6xgl7el6VPbqz6v67ogPJzELoM6R6EIbLym3/6c/9HkfLKKfHXBdrNS+76/DxuOZ96
	1VojXzy43GTxDGyfATK8sdK5skYdGsKB5jo2/w/fOIa/x3mrKg3XN02PlcAodlBqq7E0mjmiWXi
	B+ilqe+wAmSOon+5u8Xq4HT4V/CR9KftoE+AOG0lAa2DMaCOVbzfFat9c3rEw2g32bR735xsubP
	lLdFDa2dDR8ajWqfUCLnxOSl5dJlcFnGYg8F2DUATsMD3O41Jvpai2KThNcxqD0sxtOjUSLuvvC
	AVV9thA6xnyg7oopXxzr27JRHDoqcqFsfZ0CnUklqcA==
X-Received: by 2002:a17:90b:270e:b0:3a4:945e:bc33 with SMTP id 98e67ed59e1d1-3b86f34ad0dmr6478989a91.47.1796914161836;
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Received: from cchengyang.duckdns.org (36-226-209-114.dynamic-ip.hinet.net. [36.226.209.114])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8a12fc514sm3653520a91.17.2026.12.10.06.49.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 06:49:21 -0800 (PST)
Date: Thu, 10 Dec 2026 22:49:13 +0800
From: Cheng-Yang Chou <yphbchou0911@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Mike Rapoport <rppt@kernel.org>, 
	Andrew Morton <akpm@linux-foundation.org>, linux-mm@kvack.org, Dave Hansen <dave.hansen@linux.intel.com>, 
	Andy Lutomirski <luto@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
	Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	"H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, 
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org, 
	Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, chengyang.chou@mediatek.com, 
	Tejun Heo <tj@kernel.org>
Subject: Re: [PATCH v3 mm] mm/fake-numa: map each CPU only to its own node
Message-ID: <20261210224349.G1402@cchengyang.duckdns.org>
References: <20261209153749.15475-1-yphbchou0911@gmail.com>
 <20261209154039.GV2883950@noisy.programming.kicks-ass.net>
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
In-Reply-To: <20261209154039.GV2883950@noisy.programming.kicks-ass.net>

Hi Peter,

On Wed, Dec 09, 2026 at 04:40:39PM +0100, Peter Zijlstra wrote:
[...]

> ISTR suggesting deprecating/removing fake numa support for x86 due to
> qemu and friends allowing spoofing all sorts of numa topologies in a
> more consistent manner.

As Mike suggested, I replied in the v2 thread [1] and asked about this
there. PTAL, thanks.

[1]: https://lore.kernel.org/all/20261210212707.G974e@cchengyang.duckdns.org/

-- 
Cheers,
Cheng-Yang
