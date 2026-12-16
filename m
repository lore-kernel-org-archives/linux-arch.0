Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416398;
	b=AxpwIl6xg4cRH5OFcPBVWBhhv6Zvlb1AO+2wHHf+N69uxRsJqmnu8txoc3/6kRoY+BHM
	 eWitZvTu4R+MrsN+zVGA98dHGZ/oxERBAWSR6JppqLKAhXZf424jnNyUTDdc+clNEtzHg
	 bwnm2HV/PRux09+duJkcM3CZtMNjK+QbC6WUin2O93acj2tvoZqcHvB+KgKoS32hw/3Mf
	 Z1pQeTNwZERfuWuLqF0Bh79YqebM2O4BHVYGcdX6WlPcTiZPndL82FKkPNjB77/WfPvNA
	 1FfrAKvJfvv8F25/4/VgZIj9tN3ezR299QGnzs7kU6rgQCAFHWbHEDiQ+5KnTLBxs8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416398;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=t6cEziwAJLJcC3YsO1K3syWq2IZFDejJr5Qt14rGDIo=;
	b=SugGFqDhKLUUPqXNJpsZYXPk7/UwaJHzLM45A8OE2mBfDe3ZLuLgR0vcL0fRzufAxETM
	 Uqgpv4jNt/zHO4uoQr3c2n8xAGTgXuppfnar/dqkMXBMvCcfZGWeKE1UTQaPEv3T4h0Mh
	 mvvDrvCLbvVHSXWI8k72XProTPZvkMCfwm52Gu5FqEsHDtbe32oxUu3tcwgU1MYVEGMeC
	 iFMQA7FWwwTzjWvTN55c0kB6GkGEbwCI87koHFmie6j3dka8hJL3H6HG79WSODrk6fHy3
	 NPcvMoriswoks7NDMjxr1sUuKreGOtkhWzGm8rXJoDF1og48C/NK0DmjSNE8SXB35kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kIo2vx8O;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC415606A31F;
	Wed, 16 Dec 2026 10:19:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DC415606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=kIo2vx8O
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id D83D64E419E0;
	Wed, 16 Dec 2026 10:19:54 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 9914860887;
	Wed, 16 Dec 2026 10:19:54 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 4936C103C1DD5;
	Wed, 16 Dec 2026 11:19:45 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416393; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=t6cEziwAJLJcC3YsO1K3syWq2IZFDejJr5Qt14rGDIo=;
	b=kIo2vx8Or690TXXBO+SBMxwGRZgYuOdqu6kjK/1TIIyQGZEQTgSY12r94mlZazrEdzIXbs
	w/YMbnqatRt3xchUd8xMESE9RkWdn/L2kq9RaUbuUF1dMEyoqw2sUSdWlJdSjvzo9N+X4t
	436Flmo0505o5QeMTE6STGc7yX+kYZ+ZqAZhiKq7yBsJSE6nzBOy4x5MdbEmt+KDEifvlQ
	bORJ6JV4aTML0d3fTg3f0T9DeudrvRz1eW7W/YOEvow9tfiKbVnCg1WcAwoA5ovod8/4JW
	XazJbQYcTskGklOsnof44TjZv96/EOMH881iij6JaEjn3tbnplbI6Y2YLUz4jA==
Date: Wed, 16 Dec 2026 11:19:42 +0100
From: Herve Codina <herve.codina@bootlin.com>
To: Thomas Gleixner <tglx@kernel.org>
Cc: LKML <linux-kernel@vger.kernel.org>, Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu  Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>, Fil Dunsky
 <filipp.dunsky@gmail.com>, Ghennadi Procopciuc
 <ghennadi.procopciuc@oss.nxp.com>, Alex Elder <elder@riscstar.com>, Mark
 Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Talel
 Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>, Johan
 Hovold <johan@kernel.org>, Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org, Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: Re: [patch 2/5] genirq/irqdomain: Provide
 irq_domain_info::store_domain
Message-ID: <20261216111942.602ed2bb@bootlin.com>
In-Reply-To: <20261211163655.830278959@kernel.org>
References: <20261211162752.390735087@kernel.org>
	<20261211163655.830278959@kernel.org>
Organization: Bootlin
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Last-TLS-Session-Version: TLSv1.3

Hi Thomas,

On Fri, 11 Dec 2026 17:38:22 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> Interrupt domains must be completely set up before publishing. This creates
> a hen and egg problem if the domain requires that the domain pointer is
> stored in a domain specific data structure before publishing, so that
> e.g. interrupt chips can access the domain.
> 
> But that's impossible because the domain pointer is returned to the caller
> after the domain has been published.
> 
> To avoid that drivers have to provide a irq_domain_info::init() callback,
> allow them to provide a pointer to their data in struct irq_domain_info.
> If the pointer is set then irq_domain_instantiate() stores the domain
> pointer there before publishing the domain.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>  include/linux/irqdomain.h |    3 +++
>  kernel/irq/irqdomain.c    |    8 ++++++++
>  2 files changed, 11 insertions(+)
> 
> --- a/include/linux/irqdomain.h
> +++ b/include/linux/irqdomain.h
> @@ -334,6 +334,8 @@ struct irq_domain_chip_generic_info;
>   * @dev:		Device which creates the domain
>   * @dgc_info:		Geneneric chip information structure pointer used to
>   *			create generic chips for the domain if not NULL.
> + * @store_domain:	Optional pointer to store the domain pointer before
> + *			publishing the domain.
>   * @init:		Function called when the domain is created.
>   *			Allow to do some additional domain initialisation.
>   * @exit:		Function called when the domain is destroyed.
> @@ -360,6 +362,7 @@ struct irq_domain_info {
>  	struct irq_domain			*parent;
>  #endif
>  	struct irq_domain_chip_generic_info	*dgc_info;
> +	struct irq_domain			**store_domain;
>  	int					(*init)(struct irq_domain *d);
>  	void					(*exit)(struct irq_domain *d);
>  };
> --- a/kernel/irq/irqdomain.c
> +++ b/kernel/irq/irqdomain.c
> @@ -356,6 +356,14 @@ static struct irq_domain *__irq_domain_i
>  
>  	/* The temporary data may live on the caller's stack. */
>  	domain->init_data = NULL;
> +	/*
> +	 * If the caller provided storage for the domain pointer to ensure that
> +	 * domain->host_data contains the domain pointer before publishing,
> +	 * then store it now as the last step.
> +	 */

This assumes the storage is inside host_data, while the API is more general.

What do you think about:
    If the caller provided storage for the domain pointer in its private
    data, store it now as the last step before publishing.

> +	if (info->store_domain)
> +		*(info->store_domain) = domain;
> +
>  	__irq_domain_publish(domain);
>  
>  	if (cond_alloc_descs && info->virq_base > 0)
> 

Best regards,
Hervé
