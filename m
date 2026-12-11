Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014481;
	b=xeG5SLO//g5vgZVb3FLIYM8ona3D8M4LXVhNSOy+kcVOzwL/jFnRx2LcadIFO6qmCz9s
	 6I8geUWoJ++jKbf26N+1qQ6ZhLOTl0GEHy4PxpFUnMIEf0/c+8eJOXZ1Sg7j2V8jZtNnB
	 b3FLR/GuKUkelw2n6/890nOh3kYEbBJGMgsor0JRMpmlebnNhchnTjFzDn9vk3cge74jU
	 i1YZsFtzqteVALSznVKFhg/YefJ5nIuD/2rDOC1Wxj3djOvGBIsD/hGf5thDWueep8xaS
	 OUDSTXPw9orE4tBfPYV8CERLkTN1LJchzpt5ft4Jy8blNt3MONOkQ2K6xhl8g4En7wA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014481;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
	b=YqnbaiGwL9H0iG//przbvbTNOFIDtcCesjdZxUGGOCdyWQAiwqTJw6NZww03SkggA5gG
	 QFcnaxuKVXkU5mI2tcOTlQ4/OHNBqUMDrXZ6j6jhKmJy9TRqhh4yY7GAT7vbvpz0tf7Cy
	 NYzAOJK0ys33kvUNBuexO+baCbl3v1KJhsoOGHhtrmQMvjPDuBZzAuA5SULzTk77BX7kR
	 CCZ1sZ77NtiICgeO2lJfUJydudUvHC53Ao0CBWtY4wt6LbHVRyLaxN3fJL/eagrX9lNdi
	 WHplky5LtOXSlc0ZtSi3csRs4iYy3d0NZlctumqRM2EF7kKwz5/qeOvexH0xPGcCwoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh;
	arc=none smtp.remote-ip=209.85.210.42
Received: from mail-ot1-f42.google.com (mail-ot1-f42.google.com [209.85.210.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3FAC606A685
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:41:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3FAC606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=DqW8IwTh
Received: by mail-ot1-f42.google.com with SMTP id 46e09a7af769-862b090e41eso659020a34.0
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:41:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014480; x=1797619280; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=DqW8IwTh4pv89g3fqQj1qOV2qTL8o4nrBVrDsGseqUuYSE6uqDPPM3R0usuKqvvVc1
         +IIfdHOpog+UVRd3AK113+lXQDPqbq0AwSIvldNAXYaW/MGC/ksoIH9wF24oYhSUBxYK
         DbAbqVW+Qsn1vha4xNHKrFgLWbcF651luNUVuUrFgnKPwGSNOVIZAWyghzA08x7K2m/o
         AmCI5IkuyifkirNdnWYvxv8w7UR+mKYQ2k0uAUK03tj+JLeIRzjUyMLOm2Hjy/yugbrX
         9vAGP0lry/jcrDlWZrc1/zfshUu+uP17ui5Un/3aMSZXCLneI/Hq7tf/no46NBvZvW+p
         LtDQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014480; x=1797619280;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xOucZuGYpy8OYOMovg45CEwrLSUahQUNdNAq1Zm++MI=;
        b=1ubvue2t1eLgAwFLLWbRJQidjVQfOCzLPuoncYNzdop1yWcRHGxLc4+PP9ahLUbvfO
         /f3zqb6zea5/a3/XHhhogMQsqg1cSVjurWWhofzuB+J6Il94th0yd8Wgw5Ta4XQuYZlB
         UfiWk0Gka2H8OLmgQt1LSwSRnIvL4UbduBl6Sv8QlwZE+liM/NaTTXjxlzXAeWvWzg+F
         KDh4NByKwDMBSQnfz3hWU5ZS+Lmvw4XSOS4sBOCbrMCQrEYotcKBnD6BclwLHq/3A7WQ
         IJZv9xn+jKE6waOquLa6b1pEJuQN7vnT2UxT9JibikkYRaVVVRXo+4XNpQq9t9lbBo1L
         zXEQ==
X-Forwarded-Encrypted: i=1; AL+hErGMT6317qEW+/xy2xMbROSpGKjIEIujjjGv3C9ZeigyfNeKbHJEf9mSaZpXqXGhWv/pCJLx9JZhqVQj@vger.kernel.org
X-Gm-Message-State: APuU4Z+B2Xz3Pqd5oEH3N6E6dI1A44FdYlywqGePp2kLNsQxsbEWgSug
	ExKk4Nco9ld1hXVkoZnJVO+FXHt2/K1DUq6x2F8/5L5FzvXzXLUoKlynFBfb3pbEzY8=
X-Gm-Gg: AZFdTZfYqaWAuDwsqUuwueIGZkuZ4wVWyylqc7Guw15o/uPvEe768WQGFF5vHQ1BEzA
	rLOnRkwB+yjG6TWrSdacblWDS1qChfFMmTiogQ2rjS57VmWS4kxJ0e/45P/4kax/T9Z0h2ZSNNE
	jkt/VoA1lI79bsaE+Q2ln/JXyUdnVHkpFly/QH8AQiREZVQMSJ1l5fsvxv4HIQhvxffLOi4h5LW
	dZRcfp4qYdTyQaU8zAwqv6GMA63IsnfZk55tKfHjL0NJcibVX0pjmZcPadzNdugX0OVG2YRsNHU
	QZP4BikrO+aKou9GBerfmbC1W102WOFo6aPQQnWDcJcVZ2nuXKqif+0fSLZ4xE77v49bqnSqSTy
	T9gK+kQ02AHgT16bcBLck4qfsUACbnyZrPc3bjcGH+YmcKYWP4NEnR5zZV5w9T4uxX6INcQZHff
	rfquHPQ28tljZR7Uf8ku+MDX3kE9dUIDxXioUSZrWLAOgLoZB4KEIspRbJBy6emiUjXVKD7kWF9
	ol+pw+cIJrMEdGNAyxGM9fNjfRwlTokyYNOTjtnbfv93xO/ebwZutU/dE8iswh6Scltbq7Zl52+
	POjvJXVpJT0s89wwqc54W2HYaByrClaa
X-Received: by 2002:a05:6830:411e:b0:862:bb04:b557 with SMTP id 46e09a7af769-8645bf02cf9mr3934136a34.8.1797014479804;
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.18
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:19 -0800 (PST)
Message-ID: <7f623110-6f8b-4387-8edd-9a92f52f0892@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:18 -0600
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
Subject: Re: [patch 2/5] genirq/irqdomain: Provide
 irq_domain_info::store_domain
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.830278959@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.830278959@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Interrupt domains must be completely set up before publishing. This creates
> a hen and egg problem if the domain requires that the domain pointer is
> stored in a domain specific data structure before publishing, so that
> e.g. interrupt chips can access the domain.
> 
> But that's impossible because the domain pointer is returned to the caller
> after the domain has been published.
> 
> To avoid that drivers have to provide a irq_domain_info::init() callback,

This is confusing.  I'd end the above line with a period, and then
start below text differently; something more like:

   Instead, allow them to provide the address of a pointer within
   their domain-specific data structure, which will be filled with
   the domain pointer by irq_domain_instantiate() before publishing
   the domain.

> allow them to provide a pointer to their data in struct irq_domain_info.
> If the pointer is set then irq_domain_instantiate() stores the domain
> pointer there before publishing the domain.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   include/linux/irqdomain.h |    3 +++
>   kernel/irq/irqdomain.c    |    8 ++++++++
>   2 files changed, 11 insertions(+)
> 
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -334,6 +334,8 @@ struct irq_domain_chip_generic_info;
>    * @dev:		Device which creates the domain
>    * @dgc_info:		Geneneric chip information structure pointer used to
>    *			create generic chips for the domain if not NULL.
> + * @store_domain:	Optional pointer to store the domain pointer before
> + *			publishing the domain.
>    * @init:		Function called when the domain is created.
>    *			Allow to do some additional domain initialisation.
>    * @exit:		Function called when the domain is destroyed.
> @@ -360,6 +362,7 @@ struct irq_domain_info {
>   	struct irq_domain			*parent;
>   #endif
>   	struct irq_domain_chip_generic_info	*dgc_info;
> +	struct irq_domain			**store_domain;
>   	int					(*init)(struct irq_domain *d);
>   	void					(*exit)(struct irq_domain *d);
>   };
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -356,6 +356,14 @@ static struct irq_domain *__irq_domain_i
>   
>   	/* The temporary data may live on the caller's stack. */
>   	domain->init_data = NULL;
> +	/*
> +	 * If the caller provided storage for the domain pointer to ensure that
> +	 * domain->host_data contains the domain pointer before publishing,
> +	 * then store it now as the last step.
> +	 */
> +	if (info->store_domain)
> +		*(info->store_domain) = domain;

Parentheses not technically needed here.

					-Alex

> +
>   	__irq_domain_publish(domain);
>   
>   	if (cond_alloc_descs && info->virq_base > 0)

