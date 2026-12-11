Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014488;
	b=1bI8ugd2KzXbmQTlV48WcjlKzzaNDLOwmpX+3BIKbddRGJlXvi3aEVqs3/T2iBiP8r5c
	 mwRkbWrbQ53SIZeGpLmfxPKFm5ynezAWfyUaaJIquXgcl5DGVrFOEc4LLQaYA3lXJVQGn
	 lwtGk7xtZSElrwwG97DhtOhVKBzgNOz3LipA5Wa25HUyRHZDBUoUuWZwyAYFr28vAigZJ
	 uSUX25D5bodWuJkCdE0tfKK4JFd/W3FjG7FZITfs2oJT4nlY8YtC8HMQXKDCP0H+KBH8+
	 lb0h/a0BN2+RGe/RokP+E9D77jm2D/AdnfqbnZ8r48w/u9Z8725ydoKERi+abKC1+xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014488;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
	b=f5LODXsRz9EsMhcIdEvuZefn7jhsmNnZgIPlGzUhfflUPhE+AsnBCt7pQiSRWhMuiB95
	 R6QkbbVy4SjKBunNcJ50d9svsspLG6IKsePiTMUNpuMq1xlbn6oWDmKDBU/6y2F7mp67B
	 q2gBRR9w8ldU45vpp0Avp5bRzj0hdaz2ui1wax7EhdUZMQgTnFuRmj9Mz1+zNOO759l8+
	 Zzu+ZFoZXGKaIzpTcREK7Z40U1kMB3SNG8hHs2yoBZV7ERAZB6nctIPZIsDJzx3Uh1CAU
	 2mLaJ84xM8wBsvfsAJGP5OjPf6m7ZhgpZ0BTY9/LG5AKUlTaS7pcR2K90Q8Fg9X7Mgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1;
	arc=none smtp.remote-ip=209.85.210.50
Received: from mail-ot1-f50.google.com (mail-ot1-f50.google.com [209.85.210.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3AAFF606A684
	for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 18:41:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3AAFF606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=YUyVFdA1
Received: by mail-ot1-f50.google.com with SMTP id 46e09a7af769-86448194350so709676a34.0
        for <linux-arch@vger.kernel.org>; Fri, 11 Dec 2026 10:41:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1797014487; x=1797619287; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=YUyVFdA14TGjgNeXcHyPCwqDKbKitvQ96hKCqU7z23Qzgw1z9txioNX+orPdvuI09a
         HqFy010ndsTZRhASoczbgXL/qqL41FyIVUtP0bm3yM2LCgKCMlFj9m0d21DCrwtgUiG8
         BeZ6H3w23ZIa/nZifeFKxzXFeO98aWwcbcIhpGhIL1l4ZxA+VM/DGT/ewoOkfC6WpkH6
         EsR2lqTN+TdYyEt6YoXprJuV+OnoHQRw61gRjfPZ9e+QZtIE8igtD7KzUvHc4IqWG4RS
         UzTxBqkPxg6lB3bS5q/2t4aqp7THYDhKkKcSLVBI/1ypLs0ud/5Y+SZQrsRnoLeYShA4
         emNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014487; x=1797619287;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iLy4DBlx1fgO1/xrQxU+32zWtaZ3vbZMKl50C6xpADY=;
        b=ddizO9s+m0pNpLUtH5NquPbOhkKalCZl4XYCg5WEuwST/NDOWIzhjmBFNo+AxcLmZA
         4dlbRL4+EHtekkuZjhXTG7Sq+x0Ai1w3zcdGQkrzX0VuYSKUpL6g/yOVbPaSrgYnJgsZ
         mYyGi/XdOIw56gtVKQEHV4cn7SHYX1sIOn+8R3LCopb3Jhdfad4c9E1ITTgnrVw/lh+n
         H/Vn4j0sA+6sKihez+GVQlvMfpP1o6xQa4d0rMXW4PblErBdkmPf3bxWksbIHEQ3R9/N
         QKtooXsvq6hjZEIODvS62J41YQYOXuQfLUON2lM4bXTBQUeFlY2eI/tSNL9+AGMVCQeE
         2HKg==
X-Forwarded-Encrypted: i=1; AL+hErHcV5FruCoHnPSX1RFrtmmtYY153Upw+oC96rwl6XRa8AIwMi/USnUy71la0J+K2JdWYSHPwU02tEib@vger.kernel.org
X-Gm-Message-State: APuU4Z9rW2qGtgHFt3YmlaoALgDb+bhYamhM+CUP0Me2i1lF2cHycpaB
	nCcYXio1WNgGjJgUiw2vkcHFKEYUb5NYycr/jthsr9Dqak+ESA1Y5cEIxjsURMslUyo=
X-Gm-Gg: AZFdTZe2tKnk1ehk3T5+NankdPLJhKhFtbIf0PUd3jGQRch2SzXnaeADozRkrhdalZR
	5CmfEotTTcRM/Qt46mMT4ycP4F2sxtriiU5Y1FgdWKQfuKkEP+MDpua25L85VlfYF5iW2uOAQGH
	tn7sTRHhJAqhleLj6clt2iNlrv/uaGVl6NrIcCihc9q3WWe1x9MrsWP2T57cwdHIxLAyFwCGJSh
	Yf7I3YFiCQvDm+6kUW3aOcxfFl98KsAdfS+aHLE3wPB/5VtnS47+i+g8uWki6ViSSifDA6ao2ZG
	m7nnDXnVkyFvacr2wCHH9QwGWVonyHvPG0jLZ1qvkXcI8nsoI4DQPjD10JNpIQSDgy5uzswMLom
	9GJXTheZc1G9+9XZQ6IIxK/hRUg0lpWWTVRao4sUb9wObAoWq3ItRSzBTLxEptGcLpJRPfDENfx
	GlQvxtF6MEhXlGyB/ggPdHXQhrZH/exGZGpfK9lUncZW+80MRV8McP47iphpqNouk966a46F0n3
	qfF2FsePqRhXWQqPrq8Trg05cbStYwBxCSmc1FH/O1/4tEpB1InB5ulKw966VtHoyhXx/OyjDAc
	Gys5xxc90KQNX9N3TnuXoFweWvPPpHxx
X-Received: by 2002:a05:6830:2308:b0:862:b3fd:327f with SMTP id 46e09a7af769-8645bf3908amr3850484a34.19.1797014487060;
        Fri, 11 Dec 2026 10:41:27 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8646bf91f81sm50048a34.14.2026.12.11.10.41.25
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 11 Dec 2026 10:41:26 -0800 (PST)
Message-ID: <ca526bf7-7866-4875-b471-5656da500caf@riscstar.com>
Date: Fri, 11 Dec 2026 12:41:25 -0600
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
Subject: Re: [patch 5/5] Documentation: irq: Document demultiplex interrupt
 domains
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
 <20261211163655.960086988@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261211163655.960086988@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/11/26 10:38 AM, Thomas Gleixner wrote:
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

I have just a few small comments here.	-Alex

> ---
>   Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++++
>   Documentation/core-api/irq/index.rst          |    1
>   Documentation/core-api/irq/irq-domain.rst     |    2
>   3 files changed, 370 insertions(+)
> 
> --- /dev/null
> +++ b/Documentation/core-api/irq/demultiplexing.rst
> @@ -0,0 +1,367 @@
> +==============================
> +Interrupt demultiplex handlers
> +==============================
> +
> +A common scheme in hardware is to use multiplexing interrupt chips which
> +combine multiple input interrupts into one output interrupt, which is
> +connected to a CPU interrupt or sends a Message Signalled Interrupt.
> +
> +The output interrupt is handled by a demultiplexing handler with the
> +following properties:
> +
> +1) Handles the appropriate flow for the output interrupt, i.e. level, edge,
> +   eoi...
> +
> +2) Reads a status register from the interrupt chip to retrieve the active
> +   interrupt sources.
> +
> +3) Invokes the interrupt handlers for each active source.
> +
> +4) Handles spurious interrupts on a source when there is no mapping
> +   for it.
> +
> +Demultiplexing interrupt domains are disconnected from the hierarchy of
> +interrupt domains. They have no parent domain and the demultiplexing
> +handler is requested through the normal mapping mechanisms from another
> +domain.

. . .

> +Storing the domain pointer at this point in the domain specific data and
> +handing this data to request_irq() is safe because:
> +
> +1) The domain is set up and fully functional
> +
> +2) If request_irq() fails, the interrupt handler has not been installed
> +   so the domain specific data is nowhere used and visible.
> +
> +   As a consequence the domain will not be published so no drivers can
> +   allocate interrupts from it.
> +
> +exit() ensures that the domain specific data pointer, which contains a
> +pointer to the demultiplex domain is not longer in use and visible::
> +
> +  static int domain_init(struct irq_domain *domain)

s/domain_init/domain_exit/

> +  {
> +  	struct domain_data *d = domain->host_data;
> +
> +	free_irq(d->irq, d);
> +  }
> +
> +So after that point nothing can reach the demultiplex handler anymore and
> +the domain and it's resources can be safely torn down.

Should you describe the (new in this series) ability to
provide the address of their &domain_data->domain in the
store_domain field of the irq_domain_chip_generic_info
structure?

(I'm leaving this comment, but I see that patch 4 adds
a description of this.  Maybe a reference to that here
would be helpful?)

. . .

> +The second issue is that chained handlers violate the guarantee of the
> +interrupt core code that low level chip callbacks are serialized by the
> +core via the interrupt descriptor lock::
> +
> +  CPU0                                CPU1
> +  domain_remove()
> +    domain->exit()                    interrupt()
> +      set_chained_handler()		desc = resolve_desc(irq);
> +        lock(desc)			desc->handler(desc)
> +      					  handler()
> +        if (!handler)			    chip = get_chip(desc);
> +          chip->mask()                        chained_enter()
> +	  chip->ack()                         chip->ack()
> +
> +That might not be a problem for a particular chip, but there are interrupt
> +chips which rely on the core synchronization completely.
> +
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
> +sanity checks which the regular flow handlers provide.
> +
> +That argument might have been true back then when the concept was
> +introduced in the days of UP systems running at 50MHz, but with modern
> +machines that argument is flawed.
> +
> +Locking a mostly uncontended lock and doing a few state checks in memory is
> +not necessarily measurable slower than avoiding it. The MMIO access to ACK

s/measurable/measurably/

> +or EOI the underlying demultiplex interrupt have the same penalty as with
> +regular flow handlers. Especially when the demultiplex handler requires to
> +access slow off-CPU registers to determine the active interrupt sources
> +then the "overhead" of regular handler vanishes in the noise.
> +
> +New drivers which use chained handlers must provide compelling arguments
> +why the chained handler is safe and actually superior under a real world
> +workload and why the downsides described above do not matter.
> +
> +For modular drivers which can tear them down, there is no argument that
> +they are safe as discussed above.
> +
> +Using a regular interrupt handler is the safe and future proof choice and
> +provides better control and configurability.
> +
> +Safe usage of chained handlers
> +^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
> +
> +Chained handlers are relatively safe to use in architecture specific low
> +level entry code for dispatching if the underlying CPU interrupt which
> +triggers the handler is guaranteed to be affine to only one CPU for the
> +life time of the system unless the handler and the related interrupt chip
> +callbacks irq_ack() and irq_eoi() are re-entrancy safe.
> +
> +For modular drivers which tear down the chained handler there is no safe
> +usage due to the lack of synchronization.
> +
> +Generic device drivers which cannot rely on SoC specific knowledge are not
> +candidates for safe usage of chained handlers either.
> +
> +The general advice is to avoid them whenever possible.
> +
> +
> +Interrupt demultiplex affinity management
> +=========================================
> +
> +Historically the demultiplexed interrupts were affine to the underlying
> +interrupt which causes the demultiplex handler to be invoked.
> +
> +Since Linux 7.0 the kernel provides a mechanism to redirect demultiplex
> +handlers through irq_work if their affinity mask does not contain the CPU
> +on which the demultiplex handler runs.
> +
> +That has a few implications how interrupts which feed into into the
> +multiplexer have to be treated because contrary to local execution the
> +redirected interrupts run asynchronously.
> +
> +The redirection enabled handling has this flow starting in the demultiplex
> +handler::
> +
> +	active = readl(d->cause_reg);
> +	...
> +	for_each_set_bit(bit, active, ....) {

s/active/&active/

> +		generic_handle_demux_domain_irq(d->domain, bit)
> +		   ...
> +		   if (demux_redirect_remote(desc))
> +		   	return;
> +	           handle_irq_desc(desc);
. . .
