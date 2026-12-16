Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456495;
	b=bnS0NXHS9xcIVbVB2EyT6WCWzcKF+bsRn9JC71VHX4+BvXWBG9KMaqlhdmgHqknkp12C
	 7clmFiKiiW7YejjQM+se8H0Rcv+2RnzE8qGRvztoTzxtSJMtpl2905nHuN5KbcswLz6Rp
	 T+W2Cn3RY7Ngc4F5LSw2AkEo+vuO8mih9K3wY8z+omXRHfxctenFVpFoDGNAfKomIv7O9
	 m8/gAispB0+3ghVJD3S/FA6tyDoyjBvBJ9Dspxb2/btSdFPwQKWgo2NKGRg9MztDtlAyl
	 rvi9aFVzk8iW4O7mmQgQiK1MrPqb/pKnqHknNNabMBc7b5TFXpR3NU4qlhhtXbW9v2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456495;
	h=Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type;
	bh=g5/rU/MVOnubi1im3UQZdnc9yJFCkzQ/Z+hRVwig7kY=;
	b=MF42ZxIeKyrBW3SWgL0S+s00uLiGcRd+6pkUY4y9nInyfPjyzaiAodJdqwXwwuCvYxVf
	 IzG88MmSWvQkEtZyIL3AIQcFVXz3hWfKtX9DnmGr9QBXNhWPyJtIYKUj3OQRmOa33HF4u
	 D85zTaEgs2NzxIiGZwcgDsZYUZd5cL847fimMjM2dNo8DUwoRE5w/u4fuevguzbK7DU+W
	 m9Ri0OWBtkFelJ/PCAlLfmulAxR00mZwJPMi1Zjn40PfTi19sowkJRUnayWZprjA6alnW
	 UoitiGxDzsS9udl1xtlHbLmeo0/fT8jyvmCLXKQXUZpKceZRhL78AvoB10o/VaqGVmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="PMRY/YQy";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E2BD606A338;
	Wed, 16 Dec 2026 21:28:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PMRY/YQy
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 16F641F01562;
	Wed, 16 Dec 2026 21:28:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797456494;
	bh=g5/rU/MVOnubi1im3UQZdnc9yJFCkzQ/Z+hRVwig7kY=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date;
	b=PMRY/YQynp+dyj824ENBF3XRO/MUQCO2ZzMJuvyp5ENi2vbBGupRmBYtakS7Aorjw
	 rBk3w9ZXqt0A8kZs3h/771tW6YETKG5xxVEKqdEteP80B+bypiecdIaU6rn0X3VJld
	 x5nJHZJPZMlmnGUqGnX5r98SbN4bA/SP42f0hRwfKVzXhH08pzaRRJIqCod0/8D8Af
	 AaLfAkgTeTqYMcsUteeiTZf642k+1mOlVPeCXih3yyA5w7vzUS+9ykESTuXjxnzAIy
	 hHhN3qMcaOfgg4Zr6FUFSE6C5fJSku406+EZtcNe7rNzARde8CLk4GNb5k8aBw2WJ0
	 9hb661JfQG/2Q==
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
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
In-Reply-To: <20261216112035.7c586323@bootlin.com>
References: <20261211162752.390735087@kernel.org>
 <20261211163655.960086988@kernel.org>
 <20261216112035.7c586323@bootlin.com>
Date: Wed, 16 Dec 2026 22:28:11 +0100
Message-ID: <87ik0sex04.ffs@fw13>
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
> On Fri, 11 Dec 2026 17:38:36 +0100
> Thomas Gleixner <tglx@kernel.org> wrote:
>> +As with any other interrupt domain all resources, which are required to
>> +publish the interrupt domain must be allocated and initialized before the
>> +domain is created because the domain is published immediately when the
>> +irqdomain core code successfully allocated and initialized it.
>> +
>> +See :ref:`Documentation/core-api/irq-domain.rst <domain_creation_and_removal_ordering>`
>
> Documentation/core-api/irq/irq-domain.rst (missing /irq/) ?

Oops. Did not notice because the link magically works...

Actually reducing it to plain 'irq_domain.rst' works too.


