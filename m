Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797023867;
	b=TBEWg2WDezFFsaXRU5Prkg2HfbO9WhmG+u+2Cz9H46pub4z8Q7qp/lB2QiembwCmHlHI
	 cY7EJsM+XXdXukR552+RfLiOls1u1NuLqkS5ngemzpv/WLYJatDPPq13Zn9NeKKWZJx7W
	 LeKnITE9Krg8bjxmJOIOepTeD30VLEVkMiWsOibPprzLPanYJSJ9aE5o8G0ZGBleikuzc
	 ngtvpc/r6gJlcvwPDYj6zJTMW33NrKhUFg9qDyaxZxuWLC0CURFcnWZNRhneoNyPookTd
	 vyNWlaf+A9429HLFvURKsphxdzjxZVOQ08PutWEKrGXuDPJNiBjfN6x8Dsyh7W65jew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797023867;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=7x8InVbXvbCRXY8+DUslCX8UTb+OkB9oElTSFxDggjg=;
	b=BQeggbbtvcw+2kgOONmQ5EC7ur0njFZEahKz9sihLcNPNLdCvRMCAFiJQ/0XXIF20xom
	 Dzw8sZB2OzWJZzomi7xVRhgM3FwP8jVofpYXhUfyIPmiRJmO1m6MY6BBLHOCz/QMxOX1N
	 MIWkzmrSCVs/tl3FhItExPLarTim75y0cWwSUU6b5GlcELsMPpJoY+074DaPUatPIgb7o
	 G/CIoIQ3yW4jLbGNukk6d7AIsekIZt/RBGKhT/TmzAzAU1LKc0iVixbldwyICjG+O2SGe
	 r1DU7kqWrpDDXfGte51DIZG6rKMlO0M87k0vZHrVLpVT18IxzOjrjEISSc6LfYZOukA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiJITsbP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 622A6606A31A;
	Fri, 11 Dec 2026 21:17:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=NiJITsbP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 54CA11F01562;
	Fri, 11 Dec 2026 21:17:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797023867;
	bh=7x8InVbXvbCRXY8+DUslCX8UTb+OkB9oElTSFxDggjg=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=NiJITsbPmBVf0mPl1XxD4HRBmx9BG3+tD439jS9MtFoOb/rOPIOZufNw0uMcNvb22
	 AvGz36BpRCaAPVdR88S+x7Fx0t3VrW5fgUweg/38CUo4GbgKg8iMAdUOpwe3QtXM8C
	 +lVQEaiAxYO4BQMWpiwHmwEUeCsHW8HsTo5MIEvmIis/UUXi7w6hAmQCfw15x8ujR1
	 RBP3JiuGOp3XGyi41jkAm9EBV8/B5T7NIT1xl22/8HDa+8kz7D1Dtm5tWKBYevhefR
	 ZcdYIcEHb4cUCtH3ggOXb6oKRFTYQyxkjS6wNKcE+tqTr7PKDOl9Ho4r4f8ek3N7MM
	 Jkk5/DwNfq7OA==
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
Subject: Re: [patch 4/5] Documentation: irq/irq-domains: Document
 setup/teardown ordering
In-Reply-To: <e7525dab-d4e3-4c2f-8b60-bd4e67d7312d@riscstar.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.911058663@kernel.org>
 <e7525dab-d4e3-4c2f-8b60-bd4e67d7312d@riscstar.com>
Date: Fri, 11 Dec 2026 22:17:43 +0100
Message-ID: <87o6arfrew.ffs@fw13>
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
>> +
>> +The init() callback takes care of initializing the chip. The domain
>
> I think you should rephrase this so it's clearer that the driver
> writer must *ensure* the init callback initializes the chip
> so that everything's ready before the interrupt handler is
> invoked.

Agreed.
