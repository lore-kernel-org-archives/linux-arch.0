Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797024015;
	b=NbTnsSrVDX6nh5kzVVmlyBS95K8fRe65/qeJ8fgYqlI2QZc7cF5grJBppBS08Jewn1FJ
	 Gq0brRYFK7hsaTujGP9g6MbxitPervtsp4BzG0Bd7LJCww4rZBC1xnTyrXBrJrdxC/Qxc
	 RUanzB7kz9iD+SgPlKsrKeCDGXh9GlHzFaqaQShMMmsMSm63QZNkPh/2ymbJNfOBjXvkd
	 g1Iiu05rQYHiPJQdDx92x315wTE0900TQ963czCek/ti8uyUSctP2/vZ9CoiLI7xZsrNO
	 Zw4I83CsdqPq2qYN4BUX/nLQvuRP5RH40CJyPC50/Lo6wtR3/a8e5V/Jvgsf8MTQr3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797024015;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=GF9apQ4vmTRaq7+w/pk+Y1tKMSD52hEXVrgzsCSe0kM=;
	b=V1tvccNXkN8ljZFRP/+IN0i+vX5Iyg8/tdXhq+3DVF46edbW3LtOUQ8/fJsZE+tYkznh
	 ZD/F0B2UlpNz/XdN9byEoMj9sS3q3hFA6wwm8cjxNr1EHYNcWh3BpXQwiD7QOtIOnZdwv
	 wmw1JuHfmXgE/U7nkE+jzK+SeNkyB2uUodkrCmN5M2JvItgixJBkLdLV4DOdypnKEiORg
	 I92fn1iPkWTlooIfxbSlT6UsBn0JQHZxw+Qzhkn4qKLrH4XdKGwWfw356wuN10mT6Vvow
	 zapWwZDXJKcGA9jOvzqS5Ns5JQZRtzYKs+7HNwMWtJz9/U3G/fd8wdlQc/XP9EiXAlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfQe5fdk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6343B606A31A;
	Fri, 11 Dec 2026 21:20:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HfQe5fdk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4A9571F01562;
	Fri, 11 Dec 2026 21:20:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797024015;
	bh=GF9apQ4vmTRaq7+w/pk+Y1tKMSD52hEXVrgzsCSe0kM=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=HfQe5fdkkAQuJvM1yBIdiuf6bgXyDFKTAwfTKt3VLf4DQ/XnzvYBZd3PHBpmCLj2n
	 xuRKvdijlOc92WUNPSzHciKRSODEYKVJN3ww/CEC62VwIVPAdWhCSFZMJjfh2cmlQL
	 ynJomJtgbHOmRvFRN7psFoF/cshGW3Jpjw9NOS2QquCnMS6jgSPWAqJk580Qni5oA3
	 WT7/r8aaLkn/9KvvBcL5YAwXNALmKTc9uR3QmsKG3yqEu0WCYfyjQSOU9Fkd2BWDcO
	 aHawBBFKj156Ov4vu44xswPZ5zvehZT0QIkNp3G2BCw72iz+y5qDLh83EGi4EF0k0Y
	 D8sLlkZXwmy/A==
From: Thomas Gleixner <tglx@kernel.org>
To: Alex Elder <elder@riscstar.com>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>, Gregory Clement
 <gregory.clement@bootlin.com>, Radu Rendec <radu@rendec.net>, Alexandre
 Mergnat <amergnat@baylibre.com>, Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>, Mark Brown
 <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>, Talel
 Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>, Herve
 Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>, Jiri
 Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org, Jonathan Corbet
 <corbet@lwn.net>, linux-doc@vger.kernel.org
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
In-Reply-To: <ca526bf7-7866-4875-b471-5656da500caf@riscstar.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.960086988@kernel.org>
 <ca526bf7-7866-4875-b471-5656da500caf@riscstar.com>
Date: Fri, 11 Dec 2026 22:20:12 +0100
Message-ID: <87ld5vfrar.ffs@fw13>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

On Fri, Dec 11 2026 at 12:41, Alex Elder wrote:
> On 12/11/26 10:38 AM, Thomas Gleixner wrote:
>> +exit() ensures that the domain specific data pointer, which contains a
>> +pointer to the demultiplex domain is not longer in use and visible::
>> +
>> +  static int domain_init(struct irq_domain *domain)

oops

> s/domain_init/domain_exit/
>
>> +  {
>> +  	struct domain_data *d = domain->host_data;
>> +
>> +	free_irq(d->irq, d);
>> +  }
>> +
>> +So after that point nothing can reach the demultiplex handler anymore and
>> +the domain and it's resources can be safely torn down.
>
> Should you describe the (new in this series) ability to
> provide the address of their &domain_data->domain in the
> store_domain field of the irq_domain_chip_generic_info
> structure?
>
> (I'm leaving this comment, but I see that patch 4 adds
> a description of this.  Maybe a reference to that here
> would be helpful?)

There is a general reference further up, but I have another look to make
that easier to grok.

>> +	for_each_set_bit(bit, active, ....) {
>
> s/active/&active/

Thanks for taking a look at this!

       tglx
