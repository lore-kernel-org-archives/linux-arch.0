Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007101;
	b=0MNBmal2Iljmb2/NH1JS48D2NQA+EvgfVzVnSvMb2mIH4Uy4nYGzC4BedM3rVz/Wvkf+
	 4/rF/cuWapPZXdNbQwez5P0rbtJQvr/2E7+lLl8QV3KhReEHI8sRzTsOrPqIfVi243GR7
	 kFs+tqXQhZNyqXG1wK2h1aKYBeNnYFInokIsDw/6XUfgmpiY33XjWf0PMwbn1S80mhWYb
	 NksXoX58qelUuc79hBXHEmdCjAEenP9k7YPaVK7F1jpFQHV6H7xm4XgarZfHm5d1WfZzY
	 +fQn7JtE0ou34VOBp5HADfh8Pz+eButVhnfXJJDdSSS24r8PR+z0hOcsi+IftGBNJ1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007101;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject:References:MIME-Version:Content-Type;
	bh=2cbDtSzgU4YYwpgL0aExGoukrw45GK+HlEZNTm3+Kmg=;
	b=Ky4NzcPjq0yWQxumVAFt/iA2a1LiZC4p3MeVXVavVxglh+xpFYIguO2ntdEYHlhMkcGJ
	 v6WIj0L4pEL01FJc7DyVEFZSSGq4ltmsdWca9V082PDmIHvCKoLaJwdedUt8ke2rRBkbk
	 vkz8wVjCDwcVdjQQ22HyDA/mC9d2nYnNM+18TD6L1M4pF86Ks+sY6YJEMMquH2QS3Epop
	 6Mp4I8dSIpwJeVDfOg0M5KrL6TOWhEgaoIGeL1w2sNoa7Ct6rhWJk+52O+kMYDFi4ZYDR
	 cY4JhfgYJ0rqc4XQHnvY4YrsmMe5A3cSaA8rpe/M8+ngOdUTMuDil/aSQNc+0Jna2OQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juaVRWdV;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A45A3606A32D;
	Fri, 11 Dec 2026 16:38:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=juaVRWdV
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83ED71F01566;
	Fri, 11 Dec 2026 16:38:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007101;
	bh=2cbDtSzgU4YYwpgL0aExGoukrw45GK+HlEZNTm3+Kmg=;
	h=Date:From:To:Cc:Subject:References;
	b=juaVRWdVWrDNT6TCSlBKqOprI0W35edax/OJZdyCEXZFQHg6zMriBy5XFh+Ff0CPV
	 gKVd1isHtEOgQbFn7gLA6M38ogXY8CaP5ldgeb9qMRApS1z32QduJI+fXzu/87cr08
	 qhHQsnbEO8Jmp9z27gOupF32afznGuaUx5z1G2xsjjwospmAydGkGQQQuI+kTQWcwC
	 b2n5XK+JiYxmf8aC3RYHpL3o9XYUo5GImbh6GlkQ4HRIJzYT4/+MTl/l1SfwHH+TCf
	 QQGhWS3Ps4xOINsMUidlKMZ8qsqsya+RE9TgMCi9iEjFJh0Qb6JfH48SSYbCG+tXr8
	 Jwkae09XWOpDg==
Date: Fri, 11 Dec 2026 17:38:17 +0100
Message-ID: <20261211163655.790324886@kernel.org>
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
Subject: [patch 1/5] genirq: Prevent chained handler installation on redirect
 interrupts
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

Demultiplexed interrupts with affinity (redirect) support are executed
asynchronously and therefore can run into a situation where the first event
executes the handler on CPU A and in case of a new event (edge allows that)
a second instance is redirected to CPU B due to an affinity change. That
causes concurrent execution because chained handler lack re-entrancy
protection.

Regular interrupts do not have that issue because the flow handlers are
re-entrancy protected.

Signed-off-by: Thomas Gleixner <tglx@kernel.org>
---
 kernel/irq/chip.c |   74 +++++++++++++++++++++++++++++-------------------------
 1 file changed, 41 insertions(+), 33 deletions(-)

--- a/kernel/irq/chip.c
+++ b/kernel/irq/chip.c
@@ -943,39 +943,47 @@ void handle_percpu_devid_irq(struct irq_
 		chip->irq_eoi(&desc->irq_data);
 }
 
-static void
-__irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
-		     int is_chained, const char *name)
+/*
+ * Validate that there is a valid interrupt chip installed.
+ *
+ * Chained handlers require that the outermost chip is set up when the handler
+ * is installed because the interrupt is immediately started up.
+ *
+ * This is critical for hierarchical domains because the outermost chip is the
+ * last to be installed. This catches the case where a domain in the inner
+ * hierarchy tries to install a chained handler.
+ *
+ * It also ensures that the outermost chip is not supporting interrupt
+ * redirection for affinity management when a chained handler is installed,
+ * because chained handlers lack re-entrancy protection.
+ */
+static bool irq_setup_valid(struct irq_data *irqd, bool is_chained)
 {
-	if (!handle) {
-		handle = handle_bad_irq;
-	} else {
-		struct irq_data *irq_data = &desc->irq_data;
-#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
-		/*
-		 * With hierarchical domains we might run into a
-		 * situation where the outermost chip is not yet set
-		 * up, but the inner chips are there.  Instead of
-		 * bailing we install the handler, but obviously we
-		 * cannot enable/startup the interrupt at this point.
-		 */
-		while (irq_data) {
-			if (irq_data->chip != &no_irq_chip)
-				break;
-			/*
-			 * Bail out if the outer chip is not set up
-			 * and the interrupt supposed to be started
-			 * right away.
-			 */
-			if (WARN_ON(is_chained))
-				return;
-			/* Try the parent */
-			irq_data = irq_data->parent_data;
-		}
-#endif
-		if (WARN_ON(!irq_data || irq_data->chip == &no_irq_chip))
-			return;
+	struct irq_chip *chip = irqd->chip;
+
+	/*
+	 * Chained handlers require the outermost chip to be there and not
+	 * redirect enabled
+	 */
+	if (is_chained)
+		return chip && chip != &no_irq_chip && !chip->irq_pre_redirect;
+
+	/* At least one valid chip must be available independent of @is_chained. */
+	for (; irqd; irqd = irqd_get_parent_data(irqd)) {
+		chip = irqd->chip;
+		if (chip && chip != &no_irq_chip)
+			return true;
 	}
+	return false;
+}
+
+static void __irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
+				bool is_chained, const char *name)
+{
+	if (!handle)
+		handle = handle_bad_irq;
+	else if (WARN_ON(!irq_setup_valid(&desc->irq_data, is_chained)))
+		return;
 
 	/* Uninstall? */
 	if (handle == handle_bad_irq) {
@@ -1021,7 +1029,7 @@ void __irq_set_handler(unsigned int irq,
 		       const char *name)
 {
 	scoped_irqdesc_get_and_buslock(irq, 0)
-		__irq_do_set_handler(scoped_irqdesc, handle, is_chained, name);
+		__irq_do_set_handler(scoped_irqdesc, handle, !!is_chained, name);
 }
 EXPORT_SYMBOL_GPL(__irq_set_handler);
 
@@ -1032,7 +1040,7 @@ void irq_set_chained_handler_and_data(un
 		struct irq_desc *desc = scoped_irqdesc;
 
 		desc->irq_common_data.handler_data = data;
-		__irq_do_set_handler(desc, handle, 1, NULL);
+		__irq_do_set_handler(desc, handle, true, NULL);
 	}
 }
 EXPORT_SYMBOL_GPL(irq_set_chained_handler_and_data);

