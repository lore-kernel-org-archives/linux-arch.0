Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014478;
	b=drj3DmpX2RtLDAxOqgla5vDVykh5vLVb0OKI88txIgT/14bhyqWc2St7ML2L95kVurpg
	 Se1veThYdjOXHlYABQgK5mOPnhXvlOJmeG3W6zGfYGjjNpiERyLK3y/s1Sev9rNPd3UcJ
	 kyYwrkXG9exREipkAATQPbPHokOeATrB2sMgw3gdQrgabcci3LGmgDEHZDi350+hPgrGM
	 zLo/ID7GUV/bQ6PB8i8fS5zfQpWbJUCJoLmfTCmtuhmchpss2UTA8jIFUNdfvRQtvubig
	 0HdrpPLJ8CTzfxqApBVsD90O6petuzLfZPX3IvaSFd1kdmfimcpSnLN3t0SnHkRCAwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014478;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
	b=hjah60RWl6aNTQNSLPQfv7Hh+ZXnpzEyBxFFrqXG4SqEkQthcfU0ojIsv9CtPgYEXlEe
	 CZRv0d7XOx2L3SqvY4wvKFcyac20LSas05oKCSimOH0hDzIblqW4tLgIPrl/WWP9zq/lt
	 yZAcwPpnGmniCktXaQvYfJ0HdZfoKQCHKe3qRmjz/7wXFk5YkeNQJYfPrUhdd6od+gRnh
	 5fp8dS0KhH7c+trcPOHdidYZH364a8A/zfh/N8le2O4AzDYxPzVmg11J7bUGGO2UCJ7ze
	 B+TJyHAjY/Dg+/8I5BEiGtcArJvmSTdFxCu4ihVSfe0b/tFQ+iqmpQZ2iiOCkuoX/AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK;
	arc=none smtp.remote-ip=209.85.210.46
Received: from mail-ot1-f46.google.com (mail-ot1-f46.google.com [209.85.210.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CBEC606A325
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3CBEC606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=iPCLC1CK
Received: by mail-ot1-f46.google.com with SMTP id 46e09a7af769-86448194350so709590a34.0
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:41:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014476; x=1797619276; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=iPCLC1CK2uxq/WWiw02Y+i3Zoz+xz78nLyBqjstyqTuTanLqvJ5KQaaYe+HNIZYGhu
         YSSYBjr5+vGAZfWd2Qrk+Vn1XWES0RvgNCHuvBk12W0Aenhhlnpx/Vz42jKCooAWd46U
         MDTapwOhu2KGemq7c1HbDBE2nPFaX1vnmF5XZKB9FAZKaQQ80Feh2LyZs2MEzgMG2hLf
         Azrfj1I33ug14Xg0whh1fJRqkSHb7EGzsZ6AAvv68wcMZdaXOeNvedrSbOyax0EFZO2s
         QYs6l3kBPMDh+EcGOnLaiK7cKa2QMfqz4vrDhUANcp/6itS9FE8qa7BNtF70PM5wdtxq
         DtPg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014476; x=1797619276;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GcU6hvaMdXBYJBHW+mNrf0vExhFOZ+DPFlYRCn/ev4A=;
        b=FWkOdtqjT6J5UrnDOmRbXXj2uQeNBOb40aQX9Q0qN8zyVe3YjpToCODfPP6e4tP9ud
         i2acpOT7H5cxhIovOwGSGtxmtIaorj72lEBRSOuQTTVTEonCh2qfTMZCQl+hlrzTCCOZ
         l0a5lLa0AdipxhrXK2QXSTrlaikcwZ+88l/s6MipDB9hzmAmnZxEWiEaC35FWUm3ILv1
         unuoqVnonfNlAWva0unsGv1J9bCF07DOxI4MkSr7f8/tZ31rkcGnkds8VZi7Ik6Sy3Mf
         WaupaMUVpFwLAI2LSxev6z34ojEc+jxCU4OIVMeIli9IGEbctwZ83zS/x8IrTC4eHDXR
         ZsZQ==
X-Forwarded-Encrypted: i=1; AL+hErGLM1Fb8OTy9mJszBFNWdJgT6/q6NoR8nvuVqgjbvIe6g2VSwVXnPINGEjmcdm/GHdZOb9/JTdXhRBN@vger.kernel.org
X-Gm-Message-State: APuU4Z/loOSKqVlwJwABaBMasXCb1ZAklQshdogrBfg07Q5xKUPd7ZTt
	nRMToZQ60YVeMelzupYVN9cqy6phhfOEmzQWjZCXjohfUs7vEaF6E+f/mrNXEXRDKvY=
X-Gm-Gg: AZFdTZf7dCrLYdtyJWF7YX/MfgkbuDpHFojhgxSVHio4biiOR+viWw5qKY6NPlR0OJJ
	SBMrw/OIsy9aIxFk74ECo0pTAe0L36gr52oO4OaU5QzwOFfwLy5lpFfzRtfg/EzjVJVHz65M4K0
	p0DZT3RW/H3HBtl8wpiNLeDxBr8JwTNWylIsc8CB91fpuZY+Us5/5CwJEizTxDTIBofKbXATslV
	dRxUske2I4DUbx3EokaYDfiopQl55aKb+jq0/SEhbOCtjG0h2gQ1Qx4OntqSfLhuRmh5kd6XMgl
	ZtbUms5gZF7G6WB4N7ui4nHZGLsqRWB4fR8pNn60MKgBR6mYzE4dfRk96egkQOV0+EoUlSEczf5
	9TcZ7TvOn/dEtaiMF3Lh9+lhPj0i35YefJlFPuQl7Qso7DqLu9pk7rry6Ayjnk57TTHhvyTSkOs
	GGFGfKCP4GdErgrWzYbKexn4g/zDZC/9Ion0EPtawu3//ywM4b/5SJYayvouKUOCzB7KWlkef6C
	A5xgFuynSlpFLw4Pn/xo/Fr3i9cTQPXL2qeZmDBQxpqPMTerfmlO7mCiA/LPXBxXV1QHebnBmGI
	f/D7YJuFvyEOaj1l9vD1Zki+DAZBvD6H
X-Received: by 2002:a05:6830:441f:b0:863:f069:4b91 with SMTP id 46e09a7af769-8645bf03f0cmr3907287a34.11.1797014476107;
        Fri, 11 Dec 2026 10:41:16 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.14
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:15 -0800 (PST)
Message-ID: <c7875df7-7dfb-44d0-aa2d-dd04d13d7a72@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:14 -0600
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [patch 1/5] genirq: Prevent chained handler installation on
 redirect interrupts
To: Thomas Gleixner <tglx@kernel.org>, LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>, Radu Rendec
 <radu@rendec.net>, Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Mark Brown <broonie@kernel.org>, Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>, Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>, Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>, linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>, linux-doc@vger.kernel.org
References: <20261211162752.390735087@kernel.org>
 <20261211163655.790324886@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.790324886@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
> Demultiplexed interrupts with affinity (redirect) support are executed
> asynchronously and therefore can run into a situation where the first event
> executes the handler on CPU A and in case of a new event (edge allows that)
> a second instance is redirected to CPU B due to an affinity change. That
> causes concurrent execution because chained handler lack re-entrancy
> protection.
> 
> Regular interrupts do not have that issue because the flow handlers are
> re-entrancy protected.

You don't say what the patch is actually doing, but what I see is:
- You define a new function irq_setup_valid() to encapsulate checks
   done for __irq_do_set_handler().  It ensures a chained handler has
   a chip and does *not* allow an irq_pre_redirect callback.
- For non-chained handlers, the new function ensures the handler or
   (if there's hierarchical support) an ancestor has a chip defined.
- You change the type to bool of the is_chained argument
   to __irq_do_set_handler()

I have one more comment below.  This change looks OK to me,
but I'll leave it to others to provide a proper Reviewed-by
tag.

					-Alex
> 
> Signed-off-by: Thomas Gleixner <tglx@kernel.org>
> ---
>   kernel/irq/chip.c |   74 +++++++++++++++++++++++++++++-------------------------
>   1 file changed, 41 insertions(+), 33 deletions(-)
> 
> --- a/kernel/irq/chip.c
> +++ b/kernel/irq/chip.c
> @@ -943,39 +943,47 @@ void handle_percpu_devid_irq(struct irq_
>   		chip->irq_eoi(&desc->irq_data);
>   }
>   
> -static void
> -__irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> -		     int is_chained, const char *name)
> +/*
> + * Validate that there is a valid interrupt chip installed.
> + *
> + * Chained handlers require that the outermost chip is set up when the handler
> + * is installed because the interrupt is immediately started up.
> + *
> + * This is critical for hierarchical domains because the outermost chip is the
> + * last to be installed. This catches the case where a domain in the inner
> + * hierarchy tries to install a chained handler.
> + *
> + * It also ensures that the outermost chip is not supporting interrupt
> + * redirection for affinity management when a chained handler is installed,
> + * because chained handlers lack re-entrancy protection.
> + */
> +static bool irq_setup_valid(struct irq_data *irqd, bool is_chained)
>   {
> -	if (!handle) {
> -		handle = handle_bad_irq;
> -	} else {
> -		struct irq_data *irq_data = &desc->irq_data;
> -#ifdef CONFIG_IRQ_DOMAIN_HIERARCHY
> -		/*
> -		 * With hierarchical domains we might run into a
> -		 * situation where the outermost chip is not yet set
> -		 * up, but the inner chips are there.  Instead of
> -		 * bailing we install the handler, but obviously we
> -		 * cannot enable/startup the interrupt at this point.
> -		 */
> -		while (irq_data) {
> -			if (irq_data->chip != &no_irq_chip)
> -				break;
> -			/*
> -			 * Bail out if the outer chip is not set up
> -			 * and the interrupt supposed to be started
> -			 * right away.
> -			 */
> -			if (WARN_ON(is_chained))
> -				return;
> -			/* Try the parent */
> -			irq_data = irq_data->parent_data;
> -		}
> -#endif
> -		if (WARN_ON(!irq_data || irq_data->chip == &no_irq_chip))
> -			return;
> +	struct irq_chip *chip = irqd->chip;
> +
> +	/*
> +	 * Chained handlers require the outermost chip to be there and not
> +	 * redirect enabled
> +	 */
> +	if (is_chained)
> +		return chip && chip != &no_irq_chip && !chip->irq_pre_redirect;
> +
> +	/* At least one valid chip must be available independent of @is_chained. */

s/ independent of @is_chained//

Nice that there's no need for the #ifdef.

> +	for (; irqd; irqd = irqd_get_parent_data(irqd)) {
> +		chip = irqd->chip;
> +		if (chip && chip != &no_irq_chip)
> +			return true;
>   	}
> +	return false;
> +}
> +
> +static void __irq_do_set_handler(struct irq_desc *desc, irq_flow_handler_t handle,
> +				bool is_chained, const char *name)
> +{
> +	if (!handle)
> +		handle = handle_bad_irq;
> +	else if (WARN_ON(!irq_setup_valid(&desc->irq_data, is_chained)))
> +		return;
>   
>   	/* Uninstall? */
>   	if (handle == handle_bad_irq) {
> @@ -1021,7 +1029,7 @@ void __irq_set_handler(unsigned int irq,
>   		       const char *name)
>   {
>   	scoped_irqdesc_get_and_buslock(irq, 0)
> -		__irq_do_set_handler(scoped_irqdesc, handle, is_chained, name);
> +		__irq_do_set_handler(scoped_irqdesc, handle, !!is_chained, name);
>   }
>   EXPORT_SYMBOL_GPL(__irq_set_handler);
>   
> @@ -1032,7 +1040,7 @@ void irq_set_chained_handler_and_data(un
>   		struct irq_desc *desc = scoped_irqdesc;
>   
>   		desc->irq_common_data.handler_data = data;
> -		__irq_do_set_handler(desc, handle, 1, NULL);
> +		__irq_do_set_handler(desc, handle, true, NULL);
>   	}
>   }
>   EXPORT_SYMBOL_GPL(irq_set_chained_handler_and_data);

