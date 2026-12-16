Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797416444;
	b=3XV3hvaXli/3TCjOClaA+mX/Gt3ehjIsPXZFAhJCHEk8yxfyMJHXHTOYLjDeJ0skIRsW
	 LYVGhsxvULb0vjFp7pwfsGFIxgY0/adGAn2xj3u0r76zQ0OEWvpM2zqrzIQb5fdZUvHMO
	 5KP3iVPa04ozmPJ1Emz2R5LmzU8LABCwBXbPps3F5nTvUI+KaOHV9N3K/36cwtfonIz+I
	 sQ83ge3jy6DO+AppLlY1tlSYrtw+7894Pr+qwRtOUN4Hy4SgoeKiKlhzOuuUgZl7Jdb4w
	 zdPTGRjytzKs00/pm5el/ERFzzyA4Q6cxvt4JMiZVpJePjm6//KRM4viCsOae0H/AAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797416444;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=KgOlNBwVdWKalBsoJFvNuTMd3d+aprJI1ruRFPADayA=;
	b=c+jDp0ezRhImRbTBCvdidh5dtx0dv0OXzYJc/8HGOifyGT8cpXKsBXVjuEZH2cy1kxKK
	 XQkQA21/iJjo8+Vnco+9+9F3u08ALxRmDAjzOlVMmjHe/MMZIIa5ejT/bqpvMRzOq8rPW
	 Mbn5JhEucbTLf1Kj3u7peWB1bkOUjL7/R7tqoVfrS5OLhA6DQerW75IW93QkQ8LerosEg
	 S0Y2jFaWQ5/BDyC+xdzsCSPc6UhxjvhsY+sWyAVlaEvfY0tS7dx3Q3eycK9etiX0/gaBY
	 ae0LGP3DH0Nx3W//C2W5VIXLJp6hJHakhPsNxq0Qc4HcrDlXRVxU2Usxgeh2Udalrsw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=igGmmfOM;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E77FD606A320;
	Wed, 16 Dec 2026 10:20:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E77FD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=igGmmfOM
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 9EB4C4E419E0;
	Wed, 16 Dec 2026 10:20:42 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6CCE060887;
	Wed, 16 Dec 2026 10:20:42 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 13810103C1DEB;
	Wed, 16 Dec 2026 11:20:35 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797416441; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=KgOlNBwVdWKalBsoJFvNuTMd3d+aprJI1ruRFPADayA=;
	b=igGmmfOMJkhSRQngqVsH2p7SldqRhbjHbfYd0cZozNaCy/Tr0U5gN7rhkCAU/g7n1x2NYN
	CNZLFBiYm4dOEQXiCTV0QJIaxX4toPmGUyUPH7JZmetTYUCB/nqjCT80kiyR+D7AE7++M3
	IAnx2ajetO1S1ET0+h7+ZWhd6l3ATKlo3C/a14XRYQB7s/UhedT0imC76fcK5pGkhLIIkv
	IgT5ZYQEW+dEh+3nKauUiq4ZpiKl+1/WG5aOcuctV/AUXryHRWa0jkOVMm+D2r2P1rMqLe
	Z9C+nw6kA3lpCwQvXk6CimC0SHeEz5zM/uTGT4LCfafI6pYOx9jkdUf2UGwlwQ==
Date: Wed, 16 Dec 2026 11:20:35 +0100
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
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
Message-ID: <20261216112035.7c586323@bootlin.com>
In-Reply-To: <20261211163655.960086988@kernel.org>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.960086988@kernel.org>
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

On Fri, 11 Dec 2026 17:38:36 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> Demultiplexing interrupt domains are common and come with a boatload of
> pitfalls. Debating those during review over and over is cumbersome and
> tiring.
> 
> Add documentation, which describes the driver requirements and related
> issues.
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> Cc: Jonathan Corbet <corbet@lwn.net>
> Cc: linux-doc@vger.kernel.org
> ---
>  Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++++
>  Documentation/core-api/irq/index.rst          |    1 
>  Documentation/core-api/irq/irq-domain.rst     |    2 
>  3 files changed, 370 insertions(+)

...

> +General initialization ordering
> +-------------------------------
> +
> +As with any other interrupt domain all resources, which are required to
> +publish the interrupt domain must be allocated and initialized before the
> +domain is created because the domain is published immediately when the
> +irqdomain core code successfully allocated and initialized it.
> +
> +See :ref:`Documentation/core-api/irq-domain.rst <domain_creation_and_removal_ordering>`

Documentation/core-api/irq/irq-domain.rst (missing /irq/) ?


...
> +This can be manually solved to some extent by requesting the interrupt with
> +the IRQF_NOAUTOEN flag, but that does not work for chained handlers and it
> +also requires to have a proper shutdown mechanism before the domain is
> +removed. See also :ref:`demultiplex_handler_selection`.
> +
> +The ordering issues can be solved with init() and exit)() callbacks in

s/exit)()/exit()/


...
> +2) If request_irq() fails, the interrupt handler has not been installed
> +   so the domain specific data is nowhere used and visible.
> +
> +   As a consequence the domain will not be published so no drivers can
> +   allocate interrupts from it.
> +
> +exit() ensures that the domain specific data pointer, which contains a
> +pointer to the demultiplex domain is not longer in use and visible::

s/not longer/no longer/

> +
> +  static int domain_init(struct irq_domain *domain)
> +  {
> +  	struct domain_data *d = domain->host_data;
> +
> +	free_irq(d->irq, d);
> +  }

domain_exit(), already caught by Alex.

> +
> +So after that point nothing can reach the demultiplex handler anymore and
> +the domain and it's resources can be safely torn down.

s/it's/its/

> +
> +
> +Interrupt demultiplex handler variants
> +======================================
> +
> +There are two mechanism available to set up a demultiplex handler with the

s/mecanism/mecanisms/

> +above described ordering requirements:
> +
...
> +4) There is no interrupt storm protection. This has led to hard to diagnose
> +   failures in the past.
> +
> +5) No visibility in the proc filesytem

s/filesytem/filesystem/

...
...
> +Spurious interrupts are a reality. Firmware and especially virtualization
> +are very helpful to introduce large enough delays at the right place to
> +make it happen. It's just a matter of propability, which means at scale

s/propability/probability/

> +it's guaranteed to cause failures which are impossible to debug.
> +
> +.. _demultiplex_handler_selection:
> +
> +Demultiplex handler selection
> +-----------------------------
> +
> +Chained handlers had been introduced to handle non-removable demultiplex
> +chips with a mimimal overhead by avoiding locking, state tracking and

s/mimimal/minimal/

...
...
> +Since Linux 7.0 the kernel provides a mechanism to redirect demultiplex
> +handlers through irq_work if their affinity mask does not contain the CPU
> +on which the demultiplex handler runs.
> +
> +That has a few implications how interrupts which feed into into the

s/into into/into/

...
> +demux_redirect_remote(desc) has the following flow::
> +
> +  	lock(desc);
> +	if (chip->irq_pre_redirect)
> +		chip->irq_pre_redirect(...)
> +	if (this_cpu_in_affinity(desc))
> +		return false;
> +	irq_queue_work_on(..., target_cpu(desc));

irq_work_queue_on() instead of irq_queue_work_on() ?

> +
> +The important part here is the irq_chip::irq_pre_redirect() callback:
> +
> +1) For level type interrupts it has to ensure that the source interrupt is
> +   not retriggering the demultiplexing interrupt before the handler
> +   completed. That is achieved by masking the source interrupt immediately
> +   so that it not longer triggers the demultiplex interrupt.

s/not longer/no longer/

> +
> +   That's not different from running the handler locally. It masks the
> +   interrupt before processing and unmasks it after completion. Just that
> +   with redirected ones the masking happens on the CPU which runs the
> +   demultiplex handler and the unmasking on the CPU which runs the actual
> +   handler after it completed.
> +
> +   The mask() operation in the irq_pre_redirect() callback must either use
> +   irq_mask() or irq_mask_ack() depending on the requirements of the
> +   underlying multiplexer chip.

There is no irq_mask() nor irq_mask_ack() global function. Those functions
are irq_chip callbacks().

To avoid any confusion, chip->irq_mask(), chip->irq_mask_ack().

> +
> +2) For edge type interrupts it has to ensure that the interrupt does not
> +   become stale in the multiplexer chip so it has to be acknowledged right
> +   there.
> +
> +   That's not different from running the handler locally. It acks the
> +   interrupt before processing to ensure that another edge which arrives
> +   while processing is not lost.
> +
> +   As a consequence the irq_chip::irq_ack() callback() can be made a NOOP

s/callback()/callback/

> +   because the interrupt is already acknowledged, but there is no harm
> +   resulting from a redundant ACK in this case.


Best regards,
Hervé
