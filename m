Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007106;
	b=outJDfzNGqPpmshmoCK9DmOxpuqYohsha8PnZ8yC7uheH19uUJSr4GgrN5XiRnhLEVM3
	 gBcYigkPh7+DJk9YRdMT1s2XuTsPNqdl1AbfjHLEumxapcgeThgGEHVcMSDLF5CbHGZtv
	 zYRBwYJc7r4sR0MsJ/rGtg6butdUXOOkhf6FhWMtGSwMiufEhl5HzqAiNRHKHc4zVlaoL
	 RDHfIm3LFJDjkv0bsuhp4CAlojTwutoSjBLuPQ4BUDxfEGCE/nG2BhBLKZGB2FuIEgeZw
	 0MI1f8vVbXvusl1IIC5cvnOxaGcNgmTzYfAvsOfBP1r2RaT8y96vUa4JZ65Srv68rWg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007106;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject:References:MIME-Version:Content-Type;
	bh=mOLsPjDmixB1B0rFOiF/Kcma1GYpSKz6KlUO9CjTgAQ=;
	b=HTmeGfbpvgibEubkgHkK9NftILn7Iarq6PMeGQJeWkP0YijM6Eu487seW4y/bCVrxAXQ
	 stqjbh64QAPCSYg3ogRIhn68RwvQyJ+QJNkqTmes3GZ7Dgy+V0KJhGCgz3HUszTSGbCTj
	 FqqehV14ocDTMPQGYOFFx8LWi0absag5EPpNx4T1MGfuxfCg7NVKSOC96fB3E994MARiI
	 LUZwYND99hKyBD0BdlzWot94sxfQBg1QBDrRwtPpW7jGAgQ/1KJQA4obZsx7br/dKekQ6
	 vtyQjFlUmt5FWHhSkluByzl7foGFO5UR1nPRp12Ixj18KfUQz2qBoniZsLzGuSBdAtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="DjQ8J/8Q";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67E3F606A33C;
	Fri, 11 Dec 2026 16:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=DjQ8J/8Q
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4AC341F0156C;
	Fri, 11 Dec 2026 16:38:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007106;
	bh=mOLsPjDmixB1B0rFOiF/Kcma1GYpSKz6KlUO9CjTgAQ=;
	h=Date:From:To:Cc:Subject:References;
	b=DjQ8J/8Q0B68l7rs0Ed0/Kxcr0emD1sEgsYafc2ft5q5BvepECRj0hKBUc6WcEY0D
	 X6iaSo5mH/N74iUBb6RscxZd2S+0FB0kc210XQS5IZMEaBqvnSz7WfnbQZ45yHAU6F
	 flgiw8be/+IsmUoB2+s4dgBjbqUItxw8Sg54zk+fkLtXtC6DWN5MySR2SemEf42daw
	 NQMHZg7n9NGbdUdE+W8fDpV4JcOpJ4Zqn4IvO3ctfx0cJ6qxtCXI9ygnWOCrSMyUYw
	 akczCBpFdRoYx4PDWPZoSUOwm87uDvdeEeCvY2YFGFRbi+VUeAmeuYO4I3uajtyXUj
	 o13GPyY54zZ3A==
Date: Fri, 11 Dec 2026 17:38:22 +0100
Message-ID: <20261211163655.830278959@kernel.org>
User-Agent: quilt/0.69
From: Thomas Gleixner <tglx@kernel.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Radu  Rendec <radu@rendec.net>,
 Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alex Elder <elder@riscstar.com>,
 Mark Brown <broonie@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: [patch 2/5] genirq/irqdomain: Provide irq_domain_info::store_domain
References: <20261211162752.390735087@kernel.org>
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

Interrupt domains must be completely set up before publishing. This creates
a hen and egg problem if the domain requires that the domain pointer is
stored in a domain specific data structure before publishing, so that
e.g. interrupt chips can access the domain.

But that's impossible because the domain pointer is returned to the caller
after the domain has been published.

To avoid that drivers have to provide a irq_domain_info::init() callback,
allow them to provide a pointer to their data in struct irq_domain_info.
If the pointer is set then irq_domain_instantiate() stores the domain
pointer there before publishing the domain.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
 include/linux/irqdomain.h |    3 +++
 kernel/irq/irqdomain.c    |    8 ++++++++
 2 files changed, 11 insertions(+)

--- a/include/linux/irqdomain.h
+++ b/include/linux/irqdomain.h
@@ -334,6 +334,8 @@ struct irq_domain_chip_generic_info;
  * @dev:		Device which creates the domain
  * @dgc_info:		Geneneric chip information structure pointer used to
  *			create generic chips for the domain if not NULL.
+ * @store_domain:	Optional pointer to store the domain pointer before
+ *			publishing the domain.
  * @init:		Function called when the domain is created.
  *			Allow to do some additional domain initialisation.
  * @exit:		Function called when the domain is destroyed.
@@ -360,6 +362,7 @@ struct irq_domain_info {
 	struct irq_domain			*parent;
 #endif
 	struct irq_domain_chip_generic_info	*dgc_info;
+	struct irq_domain			**store_domain;
 	int					(*init)(struct irq_domain *d);
 	void					(*exit)(struct irq_domain *d);
 };
--- a/kernel/irq/irqdomain.c
+++ b/kernel/irq/irqdomain.c
@@ -356,6 +356,14 @@ static struct irq_domain *__irq_domain_i
 
 	/* The temporary data may live on the caller's stack. */
 	domain->init_data = NULL;
+	/*
+	 * If the caller provided storage for the domain pointer to ensure that
+	 * domain->host_data contains the domain pointer before publishing,
+	 * then store it now as the last step.
+	 */
+	if (info->store_domain)
+		*(info->store_domain) = domain;
+
 	__irq_domain_publish(domain);
 
 	if (cond_alloc_descs && info->virq_base > 0)

