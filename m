Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014487;
	b=mcJDHYrXIrA5GPOzqPvGDidEC+HVL1xsnyLfyedM3vXp0rERZCozCJG6Nf2vC/mDhneC
	 FSPN0qHM9ZDc37xK7NdYlZMdK0aw/il2g3qFj5YiO5ShlegUKKdYbN3wjc8g7qUQQJHq9
	 w/mRmpf9lejxj3ZLVLoBmFOvPtqH1Wo2NJYrw/1clg8kcOM+2fsJB2yTrne2MNP7lZ9AH
	 SZ+ig5XOmQPd8rt9bjooc2kA+H2sg/MCMmSthY/SN0a6nDjTYIj5PS2jlGRgq3l6TkCgW
	 q/OJy4GUr9a45C/r0/X11+7af15SwoIYTUpgFKxpgUVnn3XfAKd5+mcc/uSSKUMdo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014487;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
	b=PkZAeW+UuHxDcc9/H5fng2N8zA/esgho10TN6DN49tMvRu8O+1zLi0k0WOXOsc4efl6n
	 HszO6t9jEArBdqp9nPc8SG86K11CmlvvNeZ6Sfls877s+afhPm+peK+GKbksPf3GPPVr7
	 S8hoTqE6CvbnESJTHolOyWjIjPIiGODvGzOLlRZ/HPAy4UgqHSwiciStQ0lLceaZuSUjC
	 IgNvxk8AWXGlMdh7yCuvjuQFpVSBDhQjLsZ3A4l6RSMSron5cR85WpYlZOUhs9AIFSAwl
	 1x/ZFNDVtq+LhIHJe4rHOu0gXZXx+47H+UAK5Za6wt3FbtJJD5k7bVAZCSha/DolhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="qnw/IEiU";
	arc=none smtp.remote-ip=209.85.210.43
Received: from mail-ot1-f43.google.com (mail-ot1-f43.google.com [209.85.210.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1899F606A33F
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:41:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1899F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=qnw/IEiU
Received: by mail-ot1-f43.google.com with SMTP id 46e09a7af769-862b090e41eso659065a34.0
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:41:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014485; x=1797619285; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
        b=qnw/IEiUkBXZEzRUyCuIcN5lRc0puUQKNxWN/slY7XFsIckvZRrjEfH/GT9/a3/IvS
         4biyjBhwdcXOFR25/Sa2MJrduoyBn4BHHc3QQm1F5Zwo2Q4oxCFapUgxeuwv06sT9LFm
         fV3L5Nn0x0C1CzRO8iXUXUmoptwJUKCC4aJcGzV6tuQpwhvFes/uTZK269AVtQCdIe7K
         rOqWRld5ovK365YY88m+B+3LdDy1FlcvGTMtOYT/H9W29C1XYwn/qZPmqx5yoy5xoSup
         +jqt++6b+VKtTocRTR1soL6htMwLKp5LbT9KMVjUI0wzftpA/n40bU5KQr8yO3UCHI/p
         zfEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014485; x=1797619285;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=quFUWZuz9P16XzS4RCxGNzEZL9674tfdSkJuxtdguJU=;
        b=yOOb/d5XBLRC97iMsd8Asv8c9RRGerx5gwJvpUOhkCEU8tkgdSQty5UrXUMT7DW/B5
         99SY4laDRr61YmgaJDfWE1L5VDnmyW8BdkVPFfWWtT0Dz48HM/apHQc80Nyg2wY22BMj
         HhCfuN6VP0KdSNZ0pLnOa8mnOFR1/HjOnlVWCR+K8J7e2DVIPeBMbM1X82q0mipm1ZKn
         XLru3CN1DhKSiO44XH4ktu7Rrd17T1d+6gO1/eT6hGA1zxj85jkFbPXor8WWXZglHGx2
         LfogCJebyqLGMlCeufpPWUHbzDN8tDBeaBCJMSUgcMI5Ie91WJkv/IIXhTBOjAJ1zm3e
         twxw==
X-Forwarded-Encrypted: i=1; AL+hErFUS7aBysffEJlBp9SksNZgQjmrQPaD0t1eMpnMpeksozijqgox9QGuVq8prF32fTyDr15iFZ3isqJD@vger.kernel.org
X-Gm-Message-State: APuU4Z+T8jngn/U/45zIVE1ZuNKqO/MvUq4b2bYVYW+nONQp6S6IrosB
	NGx8mhJ4jjCrE2omWhT9nTYOxTgUHYYk69I/L7dwNy3aCu+/dAtTj1gFr9DIFCTLI4g=
X-Gm-Gg: AZFdTZcZPGLRccItfjb/LYJ+ysfvnoUtgkXXP8mDsqzlUb0oVBdoPeCfMiHd09IKZsg
	y2SEr45T8bzW1/eXGdYoGOxidEr+kNHgji4qfutK7zSh7Y/W8+T8eyx3FwsauTJbDLeDsqFQ27u
	5SI0uMi8tPR26Y0uw2ZXQTcpomTL45gUuTqdc0Ft8DL4VssHqb4CKRkZip9pkaeaSWXu/ReYD7d
	DBpjE+GsJP5RnIOF1ciQ4saB0uZmNzNqxH8JmsYgWj83iHfGLSu6TX8HAvl9DM7IuQFL7+ImD8r
	DTCL8G7Hfj5DvMUiGcMfquOd9u3cLogrJnPVNA/z1RgpuvdMtyptUdDC3bvUMdpN+TrcRWYucPw
	WLHLoUy+ADt2D20Wh9HiEyeqRG4iZNiceDFCtb3w7Qy7TOaFsirsAtof/QH/mOWTHIkN3F0hkVe
	ELgfNDRA90AXGfIlNwISWHfBt6Cx6iupTvP29VdQO0f8L1vRRrGrsWtt6zbZVsGaU7L2IzRko+0
	YPNriXxOIBGWvSmDfGlJPWdVBHSD9jkjV5nsWKnGNjh48Qg76u2RRUQBj6Zulm31GAaXbUshFRM
	F1SQQa8qJNzw0rZkrOXCTalC57MP2Ctp
X-Received: by 2002:a05:6830:4414:b0:862:c089:d895 with SMTP id 46e09a7af769-8645babbe60mr4233955a34.0.1797014485105;
        Fri, 11 Dec 2026 10:41:25 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.23
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:24 -0800 (PST)
Message-ID: <e7525dab-d4e3-4c2f-8b60-bd4e67d7312d@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:23 -0600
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
Subject: Re: [patch 4/5] Documentation: irq/irq-domains: Document
 setup/teardown ordering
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
 <20261211163655.911058663@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.911058663@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>

One comment below but this looks OK to me.	-Alex

> ---
>   Documentation/core-api/irq/irq-domain.rst |  211 +++++++++++++++++++++++++++++-
>   1 file changed, 205 insertions(+), 6 deletions(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst
> @@ -1,3 +1,5 @@
> +.. SPDX-License-Identifier: GPL-2.0
> +
>   ===============================================
>   The irq_domain Interrupt Number Mapping Library
>   ===============================================
> @@ -299,6 +301,209 @@ with the hardware managed by itself and
>   parent irq_chip when needed. So we could achieve a much cleaner
>   software architecture.
>   
> +Domain creation and removal ordering
> +====================================
> +
> +On domain creation all resources, which are required to publish the
> +interrupt domain must be allocated and initialized before the domain is
> +created because the domain is published immediately when the irqdomain core
> +code successfully allocated and initialized it.
> +
> +On teardown the reverse ordering of the setup has to be maintained.
> +
> +That can be easily achieved by using devm_*() functions to allocate the
> +resources before the domain is created with a `devm_` prefixed variant. Then
> +the driver and irq_domain core will take care of the ordering.
> +
> +But in some cases domain creation and teardown requires extra steps
> +specific to the domain, which can't be handled by core code. To aid with
> +that irq_domains provide init() and exit() callbacks at certain points in
> +the setup and teardown flow.
> +
> +Domains with Generic interrupt chips
> +------------------------------------
> +
> +That's in particular required when using generic interrupt chips in a
> +irq_domain as the chips need to be operational before the point where the
> +domain is published.
> +
> +So an initialization order like this::
> +
> +	struct irq_domain_chip_generic_info dgc_info = {
> +		.name		= "chip",
> +		...
> +	};
> +	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +	};
> +
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +	initialize_generic_chip_data(domain);
> +
> +is wrong because drivers can allocate an interrupt in the newly published
> +domain before the chip is initialized, which means any related chip
> +operation will access uninitialized data.
> +
> +That can be avoided by providing init() and exit() callbacks in
> +struct irq_domain_chip_generic_info::
> +
> +	struct irq_domain_chip_generic_info dgc_info = {
> +		.name		= "chip",
> +		...
> +		.init		= chip_init,
> +		.exit		= chip_exit,
> +	};
> +	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +	};
> +
> +	d_info.init_data = ...; // Optional
> +	d_info.host_data = ...;
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +
> +The init() callback takes care of initializing the chip. The domain

I think you should rephrase this so it's clearer that the driver
writer must *ensure* the init callback initializes the chip
so that everything's ready before the interrupt handler is
invoked.

> +specific data which is required to do so, is available through the domain
> +pointer in the generic chip. The init() callback is allowed to fail.
> +
> +The exit() callback can be used to reset the chip into a default state. It
> +is copied into the generic chip from gc_info. The only information
> +available in the exit() callback is domain->host_data.
> +
> +The ordering on domain creation is:
> +
> +1) Allocate domain
> +2) Allocate generic chip if irq_domain_info->dgc_info not NULL
> +3) Invoke irq_domain_info->dgc_info.init() if not NULL
> +4) Publish domain
> +
> +The ordering on domain removal is
> +
> +1) Unpublish domain
> +2) Invoke irq_domain->gc->exit() if not NULL
> +3) Remove generic chip if not NULL
> +4) Free domain
> +
> +.. _init_exit_data:
> +
> +Data for init() and exit() callbacks
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +There are two sources of information:
> +
> +1) irq_domain->host_data
> +
> +   The domain specific data, which is available throughout the life time of
> +   the domain.
> +
> +2) irq_domain->init_data
> +
> +   Init time specific data. The pointer is copied from
> +   irq_domain_info->init_data and cleared when the domain is successfully
> +   initialized. irq_domain_info->init_data can point to stack memory or
> +   other init time only memory, so the init() callback must not cache the
> +   pointer.
> +
> +
> +Domain level init() and exit() callbacks
> +----------------------------------------
> +
> +If the domain requires to initialize data or resources before publishing
> +and teardown before removal then init() and or exit() callbacks can be
> +provided in struct irq_domain_info.
> +
> +The init() callback is invoked after all previous initializations including
> +the generic chip have been successful and it is guaranteed to be the last
> +step before the domain is published and available for allocations. The
> +init() callback is allowed to fail.
> +
> +On teardown the exit() callback is invoked first. It's not allowed to
> +fail. The exit() callback pointer is copied from struct irq_domain_info
> +into the domain.
> +
> +The following example illustrates the usage::
> +
> +  	struct irq_domain_info d_info = {
> +		...
> +		.ops		= &irq_generic_chip_ops,
> +		.dgc_info	= &dgc_info,
> +		.init		= domain_init,
> +		.exit		= domain_exit,
> +	};
> +	...
> +	d_info.init_data = ...; // Optional
> +	d_info.host_data = ...;
> +
> +	domain = devm_irq_domain_instantiate(dev, &d_info);
> +
> +The ordering on domain creation is:
> +
> +1) Allocate domain
> +2) Allocate generic chip if irq_domain_info->dgc_info not NULL
> +3) Invoke irq_domain_info->dgc_info.init() if not NULL
> +4) Invoke irq_domain_info->init() if not NULL
> +5) Publish domain
> +
> +The ordering on domain removal is
> +
> +1) Unpublish domain
> +2) Invoke irqdomain->exit() if not NULL
> +3) Invoke irq_domain->gc->exit() if not NULL
> +4) Remove generic chip if not NULL
> +5) Free domain
> +
> +For information about init() and exit() data see :ref:`init_exit_data`.
> +
> +Domain pointer hen and egg problem
> +~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
> +
> +Many interrupt domain implementations require that the domain pointer is
> +available in the domain specific host_data structure, which is used in
> +interrupt chip callbacks and other places to get access to the domain
> +specific information.
> +
> +This creates a hen and egg problem because the domain pointer can only be
> +stored in the domain data after the domain was created and published. Which
> +violates the ordering and consistency requirements.
> +
> +There are two options to solve this problem:
> +
> +1) Provide a storage pointer in struct irq_domain_info::
> +
> +  	struct irq_domain_info d_info = {
> +		...
> +	};
> +	...
> +	d_info.store_domain = &domdata->domain;
> +
> +    If the pointer is not NULL irq_domain_instantiate() stores the domain
> +    pointer into it right before publishing the domain.
> +
> +2) Use the domain init() callback
> +
> +   When the domain has the requirement to have the domain pointer already
> +   stored for domain specific initialization then the init() callback then
> +   it can do that carefully::
> +
> +     static int domain_init(struct irq_domain *d)
> +     {
> +     	struct domdata *data = d->host_data;
> +
> +	int ret = __domain_init_start(data);
> +	if (ret)
> +		return ret;
> +
> +	data->domain = d;
> +	return __domain_init_final(data);
> +     }
> +
> +    The driver has to ensure that the data and the contained domain pointer
> +    are not propagated or leaked when __domain_init_careful() fails.
> +
> +
>   Debugging
>   =========
>   
> @@ -324,9 +529,3 @@ functions.
>   
>   .. kernel-doc:: kernel/irq/irqdomain.c
>      :internal:
> -
> -Related data structures
> -=======================
> -
> -.. kernel-doc:: include/linux/irqdomain.h
> -   :identifiers: irq_domain_ops

