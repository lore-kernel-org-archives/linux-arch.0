Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797450862;
	b=GtR+IhwanaFZX6sS2iBAPMvbpkXs43GAnyhFRPgnaklIT7HUr3IanklXT6Ht2dS0Sl7A
	 S91urfZFI+nq8r6jL/Sxarh3nvfBGyRLlpM2r0DkrENnLQxPivUZyygLCoDLJBHTfIx8A
	 RhfkEGlbjaxDhkFr4Bteg518jnaqHHJGQ5BeMwWJnTii49SOJDT2zCasls8bTiYmB7AfQ
	 Kjt65xvnvI/Ppt3HqSXk32WFADzHGZhH0M1WO6Mm/mS51vnJn6pl0gk9LPbLjvu0vdC8C
	 sqNuKEUnVvSwJDr/qXgCi/HMwS925IEenxTWjrXGOk0M3AZ95vL90YPnd/LXQ/+Dh8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797450862;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=RQnqUEvRcTf14sRr/hCub5xW3XpKCaQzRC47aVWwLBk=;
	b=LCmW77GpDxBiUCm972b+Y/NSbsDERR9FokDtrEicfopq+i4d0zUVNKAZ8IUNAlZayTxd
	 dF2Cw3b7EUeLUQczhViAwlg3Lu/H/o1MCsh6k/Z5BUWsZKUh+flfbtWLB1tiSOgAP3B0g
	 ibKn9SJzLcyuS7HZHl+fNzc8nB81l84ou3+X1jzQ+92ijZ8L1mFhVkQZyIzIvC7/jJIWj
	 suGikwxsZQ+yjo32qJ55fE0+0/zjucFeTgO07YR3GBc1r2o9LeI8jC3zrcSVrl0VCllCb
	 xmn7Xh1+4RsFTw9up04Jj6BcWBgINM+gIMeVlBI1/R32bShchMdhnBJUytQ6Nsowh6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SznmrBN+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6570B606A31D;
	Wed, 16 Dec 2026 19:54:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SznmrBN+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 6F5601F00936;
	Wed, 16 Dec 2026 19:54:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797450862;
	bh=RQnqUEvRcTf14sRr/hCub5xW3XpKCaQzRC47aVWwLBk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=SznmrBN+3IAFHVHp6mKmPGHHwETPhME2Mi4UlxRiQlzl7PZesHnFMkpeFoInxmM5a
	 QUGyM8BNpiEFXu1moHp3lJVGFBTKr6v5wbW0JRdFq5xPL2AZnXbHkRVzUrKC0cYkb/
	 lkrTA+burIEsWei/n+yCvojESnBcNshZFTqTdFOkN3CphiZrYJUbyA5QHHkqWr+Ugh
	 qiBM67lFtjLBm8w0wILp1uZFPtaySotBXQySv/dkWtWB3bVsOAy/9coFAAa6kE471c
	 yG9th1imBIulHlsX2vC+Ox16JHVtQ3zqJDepOx0ifsPFO8PA/bCus5Ngh9OCBOOw2g
	 /iUi/r6wuLq0A==
From: Thomas Gleixner <tglx@kernel.org>
To: Herve Codina <herve.codina@bootlin.com>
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
In-Reply-To: <20261216103140.7bfacf1c@bootlin.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.911058663@kernel.org>
 <20261216103140.7bfacf1c@bootlin.com>
Date: Wed, 16 Dec 2026 20:54:18 +0100
Message-ID: <87mrq5dms5.ffs@fw13>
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

On Wed, Dec 16 2026 at 11:20, Herve Codina wrote:
> On Fri, 11 Dec 2026 17:38:32 +0100
> Thomas Gleixner <tglx@kernel.org> wrote:
>> +The exit() callback can be used to reset the chip into a default state. It
>> +is copied into the generic chip from gc_info. The only information
>> +available in the exit() callback is domain->host_data.
>
> I am not sure that the only infomation in the exit() is domain->host_data.
>
> void (*exit)(struct irq_chip_generic *gc);
>
> All the irq_chip_generic is available. The chip will be removed after the
> exit() call.
>
> Driver specific data has to be retrieved from the gc
>   gc->domain->host_data
>   gc->private

Right.

>> +On teardown the exit() callback is invoked first. It's not allowed to
>> +fail. The exit() callback pointer is copied from struct irq_domain_info
>> +into the domain.
>
> Yes, exit() is called first and the sequence here after is not fully
> correct.

You are right...

> ...
>> +
>> +The ordering on domain removal is
>> +
>> +1) Unpublish domain
>> +2) Invoke irqdomain->exit() if not NULL

.. but this would be the correct ordering. Let me have a look.

>> +
>> +     static int domain_init(struct irq_domain *d)
>> +     {
>> +     	struct domdata *data = d->host_data;
>> +
>> +	int ret = __domain_init_start(data);
>> +	if (ret)
>> +		return ret;
>> +
>> +	data->domain = d;
>> +	return __domain_init_final(data);
>> +     }
>> +
>> +    The driver has to ensure that the data and the contained domain pointer
>> +    are not propagated or leaked when __domain_init_careful() fails.

> __domain_init_careful() is not present in the provided example. This lack is
> confusing. Is it an other function? Is it __domain_init_start()?

Bah.
