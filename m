Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.85.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797507700;
	b=UhGH/A2BO4uv1p8oJ61IRHJxCJsttW2/tcjmsidO/Sk2ib+meAO9M6rffo3MFwQ59i6c
	 5ziwdK2r97WwJAfKdy4uDfcq0MNOLZIDatIqro+VAczMjVQWGydURxiStRN8wkdi7xWn0
	 wPFIF4DCkz6qJxHI6fAos+OclydScoB87PDHO5LrQ068/i2AO3MWjrKLUIx4QsqegNOI3
	 n88KLvF1D1eGSfjUHgyHOrHFJp3BrNOz/Q9L3RFRwck3qJ2zaS1+aO6BfM4+aNpPet+XP
	 TE9lNEHok7GxnvbIUGQoKoZKsnFbCOFLj6Bzdv2pBb7PUCY2VfZ3NY1jgt20co1qW0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797507700;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Date:From:To:
	 Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=6Ihno+mN0hB76eNLgQSTYiaqOXFtj6tEEiUjVmFj3dI=;
	b=fAELwe5vHJdLfVm88yfXvtJWZfYzftQcHEDPq1pfPkwNyc0R7jr7XYOCiHjivNEz8e0p
	 qzLEDsgNu2kLZVh8kXoiP2Dwxn0BK/8JeS0ZhxZp7caB+VtzD2B66ltkQNFBSboNMENLG
	 5YSJZKoQOwSpbWF7WnSljIA4wOQm3g25q08meNPQ+4NWlAn9inHAcgsRK7A683EPvFZbU
	 SzuYi8k3GHO5oVgmuxGoLUNBI2RPI4JjByMseoAKo96amtRVZgo3r8ZimTJqBGZ0/v/ky
	 T3xepQ3nas69qKGjQ0NyRujM4xcPrzvOueCxZTb6AnnNuBAoTLEbyk/C2kFc/ivXnWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvH9QSJQ;
	arc=none smtp.remote-ip=185.246.85.4
Received: from smtpout-03.galae.net (smtpout-03.galae.net [185.246.85.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8B3606A31D
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 11:41:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8B3606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dvH9QSJQ
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-03.galae.net (Postfix) with ESMTPS id 03B874E419F6;
	Thu, 17 Dec 2026 11:41:38 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id BB1BD604ED;
	Thu, 17 Dec 2026 11:41:37 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id B7B74103C1A0C;
	Thu, 17 Dec 2026 12:41:26 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797507692; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=6Ihno+mN0hB76eNLgQSTYiaqOXFtj6tEEiUjVmFj3dI=;
	b=dvH9QSJQW/GnKjfDIb0LewclWot5JI/a+TxZeOf3hrE3uW+K0zFh++OqjW3iuu10RnXHcA
	XHvsiu0+xDzerCTbPfBDcpsF1pd2KnbLBlKsiekIbIVTZIeBQsfKKmBEY4pCI0k4XaXuOn
	qleNxns/QqRJrT1GK/ByLARKyql9qeNlCcS68qHTCKuY18Ikk/tqI/JQX50WNEnzb8Sev3
	mMUoCcZIbPk7MeUXRxOlvoNS4p7Z10ZhNA2W+/9USsxTvcBJbm3lF19aTLYxboiMz4Ga+K
	NqRdKsShqG6/wYhSSGRer8NeTWsqhu9hI+wQCVEEPv+D2baJaqYT+bq0lqeZzA==
Date: Thu, 17 Dec 2026 12:41:25 +0100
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
Message-ID: <20261217124125.345a8438@bootlin.com>
In-Reply-To: <87mrq5dms5.ffs@fw13>
References: <20261211162752.390735087@kernel.org>
	<20261211163655.911058663@kernel.org>
	<20261216103140.7bfacf1c@bootlin.com>
	<87mrq5dms5.ffs@fw13>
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

On Wed, 16 Dec 2026 20:54:18 +0100
Thomas Gleixner <tglx@kernel.org> wrote:

> On Wed, Dec 16 2026 at 11:20, Herve Codina wrote:
> > On Fri, 11 Dec 2026 17:38:32 +0100
> > Thomas Gleixner <tglx@kernel.org> wrote:  
> >> +The exit() callback can be used to reset the chip into a default state. It
> >> +is copied into the generic chip from gc_info. The only information
> >> +available in the exit() callback is domain->host_data.  
> >
> > I am not sure that the only infomation in the exit() is domain->host_data.
> >
> > void (*exit)(struct irq_chip_generic *gc);
> >
> > All the irq_chip_generic is available. The chip will be removed after the
> > exit() call.
> >
> > Driver specific data has to be retrieved from the gc
> >   gc->domain->host_data
> >   gc->private  
> 
> Right.
> 
> >> +On teardown the exit() callback is invoked first. It's not allowed to
> >> +fail. The exit() callback pointer is copied from struct irq_domain_info
> >> +into the domain.  
> >
> > Yes, exit() is called first and the sequence here after is not fully
> > correct.  
> 
> You are right...
> 
> > ...  
> >> +
> >> +The ordering on domain removal is
> >> +
> >> +1) Unpublish domain
> >> +2) Invoke irqdomain->exit() if not NULL  
> 
> .. but this would be the correct ordering. Let me have a look.

Yes, I agree, unpublish should be done before exit() call.

Looking again at the code, I think the irqdomain->exit() call can be done
after the mutex locked block in irq_domain_remove() without any issue and
so fix the "unpublish / call exit()" ordering issue.

I let you double-check on your side.

Best regards,
Hervé
