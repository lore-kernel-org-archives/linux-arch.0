Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014484;
	b=J9QHcxJTy4+fukAFpq2KWEliL+mPrRRtt0quFYveOE61pIThbs9XxlxIzYa9yqcq9D1j
	 yByOoOuwmMQZMGvOSPVuwOeKejGG/av0BKPYcIel1pz5yscAyafSrDL9032KSy3GkYWOi
	 SU04YOFxqB7yam2Bl4M6P2B9Mqma018reedQYLGyR6WobFbLcN8f01NYD4Z6b/qfNwEAG
	 fe4yzVt7zOOF5HV24rqBj7hnZSLWi3p5dYVAmaBCLfrwD+wem/DnDRF/Bn4EPcs0W/y1i
	 jFpl8E5Ri45FvSvNdm+STgX9Mm8ljkjEbKBrEump+RRsZZmP3vOFQ7PuzKY+nCx7HHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014484;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
	b=MpbpIlHogzY+Hwh2KSmPvdH4xzSuacGXtk5KfE/4cYfM/AJ2T5tArzj+CSDKkeZTYx8K
	 p1eVFqkjvwrTnTK/qQJg5W37QdTmhbahPGCla4Sn0RFEy9rspiQWy0UO0xwHFfhuM29St
	 d74Xc794FUUbm0mgUcovDK/CrZbRU4s/heaHSbH6SoLprJUuPrqF22TC3wtBD+uSY4UoF
	 8Ghhu2/uXoSJi5xeEKqu7wQH6h59Mapu3wOG+bPfEXYMPpzLaEev4HJRrOKNwKnN/vq0k
	 UFdXNAXOPS/Id8wYpr4eIWHxANpEyzwO7B+f6xwHZp0IL9HNCifZsGronQRB2Yh8cYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LhKbh6MD;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCBE3606A33E
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:41:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCBE3606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=LhKbh6MD
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-6b8e2d8df4fso950056eaf.1
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:41:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014483; x=1797619283; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
        b=LhKbh6MDxa1722Y6QwEU2ZD4jQI+xYa9QkLk5z8hqNn0oUrHzbQxIurj8BufWG8KfY
         hI5328DqLM/XKEJ3ctjtVM4N7nMzU/g/pAMMNsWLqW8egkxhXM5sb/z+K9hALeMXP23K
         pFPj64mYTWj8vjbZVJWbmDgKDye7RG9HQkAlUBr6InqSkGgqIe/kqg3TJKd18Wr0YEtQ
         RglCZ0fXlfXO33QaWyJdE/66W3Y868DAyRlKZAvet547QqYsPAkOYnqKoRScYwjfy9BN
         C2Hrr7K1jKjN94sgVH/SsL6KMjrOc43n2+QheaMW72StrlMMmipv5l7ZsMUJYUZZJSqh
         XJ+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014483; x=1797619283;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nfzYA/+xdMhoMhSvB8DzWRm+By/DLG3g8zEAeHLkjzA=;
        b=KChQq9aeJeytWvq8oADtIlo6n5alZdYoD9CFNVNpUph8nhItdFGJCAoiRjUpUJZMF+
         c3xd9pp4NdiWygXeY/n24ba/paGn0R0kOMKSLF/MIB7KB0bac/Mp1+U7CHknUcd0lgQi
         EBn+3xZjo7e5D0QI9ZngdvbchBMzE6lU9fqmX96MB+/6AU7G0R39vLIYNtN/3xZFOwz5
         fmjTdmCZNIQB+8qiw1gOp0FK6zOzV1qR+UxvX1bf97k2fYZrbI4dIzuCrleCGm3hTi9g
         SzGdKPNHWmA0aE16wWYhVfVccO2wVzr5DIuAkfnBVIbyklpYJmr/CXOslIEyQEMuxylW
         gA7w==
X-Forwarded-Encrypted: i=1; AL+hErFR18+0lPx8Rq6J1u7sUwC2DBaPsoLLBOkJM5SKZHVVhy3gSewqPh+n1WFATlhnv9KFuW/vnWbEI2yD@vger.kernel.org
X-Gm-Message-State: APuU4Z+Mo6DalKwiQA7vM0H88oik/v+ECv43/SBDn1GpTqCZq7HzdtkZ
	8I5dUHcGsJiC7GuS+i62THaNaKKtP/TlfjBCN9Kc8Tsuj4Gowyqlp97ymOy+NDLmee0=
X-Gm-Gg: AZFdTZeD1fpupGCJiEL+deWSb3ZgU45IH0gNIQ3pwZqHOuNXRYJmlDk0AS+JtTh7DJc
	IfO13GQ8bgTkCmVUYNvFxZ13xONnofd4S68EiQOOiaXWkyRDZVf/lYQrFiwoGVEryD1yZkeFtWj
	PAhbyDkP0frYtuuAUALX7pkZHDq14k7tmo4q2+vUoQ6HTSWcqUR0PRr/VtCIKaUW3iUoUTwQvjh
	MZKTrZJT1ap9z+RMAvfpNkN0Q+DJV1BogiAhrvR7z7RXlcvStjoplf7+upArWmm1kDH7n59snf/
	pLIB43rHWfusOJo3XfDw7D4ZEBmreT8/ooFgf8RRtu/cOCP0U+WiGh9GH3GHLi7th0NYw+72OOj
	0tb/dMumK7lKpbct+vtUyYpTvu6KkOzjs/scnjUqUE1jpjOmyphuu+MzICSE65a58IB03VKdNjo
	IUje331Oa4Ii9kataOeA0+8AdIFQEE8/QiU3cXzFHXQTB320JfDbFTg40/ZrmXfO+7lkGSf2xkk
	tHcOACOJT14xhSNVPPKWdUNDmt8RKF0cV9oo05SNfbNYQIBhYr/gRQlQ8MXtgEroFIBsHDMfQgL
	L3bxYzWjvpCTH/1QimHbcxGi+kKU6bH/dEHlSwPlJc5tt+6F0V9bSKc=
X-Received: by 2002:a05:6820:1693:b0:715:10ef:5792 with SMTP id 006d021491bc7-71c4cf1bd93mr2910929eaf.14.1797014482721;
        Fri, 11 Dec 2026 10:41:22 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.21
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:22 -0800 (PST)
Message-ID: <0bff7b97-27fb-468c-8940-1d5e47316394@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:21 -0600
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
Subject: Re: [patch 3/5] genirq/irqdomain: Document serialization of
 map(),unmap(),alloc() and free() callbacks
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
 <20261211163655.872885687@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.872885687@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Quite some drivers have internal locks to protect domain local data,
> e.g. allocation bitmaps. That's not required because the core code provides
> the required serialization as it holds domain::root::mutex across those
> calls. domain::root::mutex locks the full hierarchy to which a domain is
> connected. So all these operations are safe throughout the hierarchy walk.
> 
> Document this in the kernel doc of struct irq_domain_ops and the irqdomain
> documentation.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>

I comment below that I'm not sure what this is based on.
Otherwise, I don't have anything to offer here.

					-Alex

> ---
>   Documentation/core-api/irq/irq-domain.rst |   12 ++++++++++++
>   include/linux/irqdomain.h                 |    8 +++++++-
>   2 files changed, 19 insertions(+), 1 deletion(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst
> @@ -277,6 +277,12 @@ For an interrupt controller driver to su
>   4) There is no need to implement irq_domain_ops.map() and
>      irq_domain_ops.unmap(). They are unused with hierarchy irq_domain.
>   
> +The irq_domain_ops.alloc() and irq_domain_ops.free() callbacks are fully
> +serialized in the core code. The core code acquires the mutex of the root
> +domain for such operations so that the hierarchy walk is fully protected.
> +Drivers can rely on that serialization when accessing domain local data,
> +e.g. allocation bitmaps.
> +
>   Note the hierarchy irq_domain is in no way x86-specific, and is
>   heavily used to support other architectures, such as ARM, ARM64 etc.
>   
> @@ -318,3 +324,9 @@ functions.
>   
>   .. kernel-doc:: kernel/irq/irqdomain.c
>      :internal:

I see ":export:" for the line above, so it seems I don't know
what this based on.  (That's not a surprise, I don't typically
work on the latest IRQ code.)

> +
> +Related data structures
> +=======================
> +
> +.. kernel-doc:: include/linux/irqdomain.h
> +   :identifiers: irq_domain_ops
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -94,7 +94,13 @@ void of_phandle_args_to_fwspec(struct de
>    * Functions below are provided by the driver and called whenever a new mapping
>    * is created or an old mapping is disposed. The driver can then proceed to
>    * whatever internal data structures management is required. It also needs
> - * to setup the irq_desc when returning from map().
> + * to setup the interrupt_descriptor before returning from map().
> + *
> + * The callbacks @map(), @unmap(), @alloc() and @free() callbacks are fully
> + * serialized against concurrent allocations from a domain. That's even true for
> + * hierarchical interrupt domains because the root of the hierarchy is locked
> + * for them. So drivers can rely on that serialization when accessing driver
> + * local data, e.g. allocation bitmaps.
>    */
>   struct irq_domain_ops {
>   	int	(*match)(struct irq_domain *d, struct device_node *node,

