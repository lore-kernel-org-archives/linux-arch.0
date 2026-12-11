Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023629;
	b=bKiZXLcmbY2/x4wNIBPl9b018DAFDjNFGeHuFu3zeothB+T14N0BGj4dnoKQ/cDWhHp9
	 E2j8ZDqszvMh96shojHLK0ah9VMNY8zOk6r5q0UBYkrir6zm75Jyud3iD1BwKKpHdibMZ
	 n9VidBhiOVT24kcg9jNALmR/WuD02omIeqLnIMPnSfAkVACc5hdMatA9iQQidNc9sNR8z
	 1w9JxSp1hftPDZmQMkNAhlFFjKHZ9kH/evL4u8M7VmoiLiHGTsjhnHTPFWSq52ZPA24un
	 15m8R5ziRAgR22XJo/a+gEDVMC+JY7X2h9FlfCkJswZOKwzDPDgZDzcgryh/A7LcFEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023629;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=gnn4UKxvJGszgoPZmCsomIyug8xKHVyekddcsaUhhXU=;
	b=Y+NFslYsUiJHasp8CesePz0hVeFfe2akqMe5eIihhdnCbfNJFHMCGyCEe/19xq6pSkjy
	 ffwYo6l/vwpuTiFscHJdz2EQtjOR+H/ymjGHB3w4I7DWPZpWXc5FZ1+e80GnVj9rHrC3+
	 PyDHTWDFe185KqN2QLGLPC63Wj/dyur7gY+Ej9db6Ut9+zJIg8aYirfOlQA1LzVp3Iy0u
	 SQWrhtmQcK2Lrtp3lEbYr3XeTMGWFEFaIZeIDQ0IFrspTSKlYRvq3yCDgt3glgZmvWpys
	 oSF/AAEaTts8QMtqSW7SA3i/JGwI1uLJaTCGAM+msUR8SCW83cjVFqNBndgKNrpOWVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsQXJiaX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3C54606A31A;
	Fri, 11 Dec 2026 21:13:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jsQXJiaX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 57CB51F01562;
	Fri, 11 Dec 2026 21:13:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023629;
	bh=gnn4UKxvJGszgoPZmCsomIyug8xKHVyekddcsaUhhXU=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=jsQXJiaX5xQQXcy1ViAh+BL/LpEs1whvw9DqjCl6wfzXoKQXLfUD6PjzqWBeFnEPC
	 xedvDsbch5oyRPINw7l/xt3Q72dok3aawa6eduVesHOTZ+PO7GlW8wI8a14+yo1PeN
	 /rfLgjSyZrJFx3Kny3PnRVo4S1eqxXd+zQLJdD69a+ODwqtnIJQxctGfdTm5fPOSW/
	 OrT5iRo2VU9EDACcaytIB18tbFhg4CbNu5VLSFYGMfh07O6Slqvld/3D1fWxfAtR7R
	 6LM3v3SDHODJIlZlRqxzfflIwXWjhGOLqNnzO3ZIcHlPyncgvCcfVDJEFRl8S2KTW4
	 wm2lI+idR444Q==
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
Subject: Re: [patch 2/5] genirq/irqdomain: Provide
 irq_domain_info::store_domain
In-Reply-To: <7f623110-6f8b-4387-8edd-9a92f52f0892@riscstar.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.830278959@kernel.org>
 <7f623110-6f8b-4387-8edd-9a92f52f0892@riscstar.com>
Date: Fri, 11 Dec 2026 22:13:45 +0100
Message-ID: <87v74zfrli.ffs@fw13>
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
>> Interrupt domains must be completely set up before publishing. This creates
>> a hen and egg problem if the domain requires that the domain pointer is
>> stored in a domain specific data structure before publishing, so that
>> e.g. interrupt chips can access the domain.
>> 
>> But that's impossible because the domain pointer is returned to the caller
>> after the domain has been published.
>> 
>> To avoid that drivers have to provide a irq_domain_info::init() callback,
>
> This is confusing.  I'd end the above line with a period, and then
> start below text differently; something more like:
>
>    Instead, allow them to provide the address of a pointer within
>    their domain-specific data structure, which will be filled with
>    the domain pointer by irq_domain_instantiate() before publishing
>    the domain.

Makes sense.

>> +	/*
>> +	 * If the caller provided storage for the domain pointer to ensure that
>> +	 * domain->host_data contains the domain pointer before publishing,
>> +	 * then store it now as the last step.
>> +	 */
>> +	if (info->store_domain)
>> +		*(info->store_domain) = domain;
>
> Parentheses not technically needed here.

Habit. Pointers hate me so I treat them with gloves :)

