Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416429;
	b=zZgiJYtXR2oEG7JqYzLAl1aM0IxTUxZpigiiH7xFsmxOlVcW53XVgFx7J+wggRkGMnHA
	 XegJM9znk/+JHpQxqG7pLqDnqhtp+96no9CBzbzPttp58PmO//gEo00n1vL4DgjhnEu3I
	 jis85/BkvKuFzlc0URzsE4QsK1gEkdbb8xOqE1JTy43X/75NwgdqsSeenC1aYcy+LbiIc
	 Xi6ZuPnHgqZDNL5F3VAtBIq5PkW4/MKtWMLjCboDnIzDShr5RK1fkpGewL1IsB3MsvSBw
	 Y2+/jfrFlyoBtziFeByOAluWEa/yzVkS7fY6x1eJqIazUMzQGggITHY+J1j2CLhv1Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416429;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=zfwjvv2lCERfwsL0cDu+2teBxC/4T842G/Peh/Or1PY=;
	b=fmnHlklMWlYjnFcTwzX9RczLByCXrmODcbh/3Vt0ComtcXHnCd1DGNZDafI23hfNEPEg
	 onPPQH16ZjU5VtbiCdOk/BPXy/z0owdZQvXoKiE/FYVG+jAMz7bfC5onsq5JVotRU4Sdb
	 wvhVUiF3UnqS/WKjalZyVnzaqIUi52yZoEGfdvQuYQ71mUx4Cw6NRIIlbDex6/Z/ty9OE
	 Y42eTZ3GQzTVTP8QxWqvAUGohwyE5NZfhXkDGnHp/yWXH5kNs5eZE73BFvtg/m0rD38oD
	 4BAzHruQMIR52iT0SctC9zv78Pm1CPESmZTAEHmGvUl5xUnZmjC6uVfuL8CtcW5JMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CzaoCHrK;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E24B606A320
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 10:20:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5E24B606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=CzaoCHrK
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 11D554E419E0;
	Wed, 16 Dec 2026 10:20:28 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id D91BD60887;
	Wed, 16 Dec 2026 10:20:27 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1E075103C1DD5;
	Wed, 16 Dec 2026 11:20:23 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416426; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=zfwjvv2lCERfwsL0cDu+2teBxC/4T842G/Peh/Or1PY=;
	b=CzaoCHrK5lV4J+7PGggCFTdLKxJJ42pwvXMJ/BTqctZx/I3GdecfzA83i3bMOINarlrTEh
	3L/iCwoOBLgB8KA9jE+F6HviWkv0AaBiD6ScXrfINPQfvmmPLI2yLJIM8Io0T+htq4EqdH
	OkSk2O9HdjuEs5YuEAsT5PoIl03f5QthyzulGCZAFWFzsRNOgh6Buiu0YSUhpWE0bzlRN2
	VGz9M+X7cyFcHsEn+LP83epPPS76/CDQucOBubdG45E0nqMxMJqvRf0/5nqWmBDq+Toes5
	2yT4I5oSRA/uA1i9yveyJ7xqLbarnVZp/GDY2xllvfCgZKXm1/khtyLWZCk0WQ==
Date: Wed, 16 Dec 2026 11:20:23 +0100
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
Subject: Re: [patch 4/5] Documentation: irq/irq-domains: Document
 setup/teardown ordering
Message-ID: <20261216103140.7bfacf1c@bootlin.com>
In-Reply-To: <20261211163655.911058663@kernel.org>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.911058663@kernel.org>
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

On Fri, 11 Dec 2026 17:38:32 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>  Documentation/core-api/irq/irq-domain.rst |  211 +++++++++++++++++++++++++++++-
>  1 file changed, 205 insertions(+), 6 deletions(-)
> 
> --- a/Documentation/core-api/irq/irq-domain.rst
> +++ b/Documentation/core-api/irq/irq-domain.rst

...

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
> +specific data which is required to do so, is available through the domain
> +pointer in the generic chip. The init() callback is allowed to fail.
> +
> +The exit() callback can be used to reset the chip into a default state. It
> +is copied into the generic chip from gc_info. The only information
> +available in the exit() callback is domain->host_data.

I am not sure that the only infomation in the exit() is domain->host_data.

void (*exit)(struct irq_chip_generic *gc);

All the irq_chip_generic is available. The chip will be removed after the
exit() call.

Driver specific data has to be retrieved from the gc
  gc->domain->host_data
  gc->private

...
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

Yes, exit() is called first and the sequence here after is not fully
correct.

...
> +
> +The ordering on domain removal is
> +
> +1) Unpublish domain
> +2) Invoke irqdomain->exit() if not NULL

s/irqdomain/irq_domain/

> +3) Invoke irq_domain->gc->exit() if not NULL
> +4) Remove generic chip if not NULL
> +5) Free domain

"Invoke irqdomain->exit()" is performed before "Unpublish domain".

At least on v7.4-rc7:
void irq_domain_remove(struct irq_domain *domain)
{
	if (domain->exit)			
		domain->exit(domain);	<--- irqdomain->exit()
	...
	
	list_del(&domain->link);	<--- Unpublish
	...
}

...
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

__domain_init_careful() is not present in the provided example. This lack is
confusing. Is it an other function? Is it __domain_init_start()?

Best regards,
Hervé
