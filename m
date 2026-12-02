Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796231642;
	b=SfrCnQs6ayabK5SbeM8yZMmc2DFAstfl5vkGF3jZykusvYMLZxfsHb+pr2z6oOZwzFCd
	 QABvfi3k+Tv4nrk7bF6igcGQ9EK5EEzk3X855ZH6VrqboEqzY8NS5vY3+bzI4Qr46Z/3J
	 Ozex6l4sWgeoCCEHmAjbqv0B8KTXjoObAK6fuCHrNntQS/F2CPxCut1NGxFAGZ2j41gRp
	 BYH9rPZWhZR4z9TuerryeCMtOCDL/NARBh8cwv/IGu1W8uerxy9u0VBnJgq6Ftfad/Wgg
	 sT6QWSW0ute/BUOQAI6vwcjsSkS9TMJIkQLKMZ0NT8LnNYIvWZnhElEijGtyoWMGMHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796231642;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=;
	b=UDC9fQsSxYxxLVJBpQoLSu2BuZTE+DDqHrnpC4eQr4vxM4MASPpbC1hU9YxL3tCP+Nmc
	 KMs/Tu5yu7WaUBhVWVJKf6h5VxjXehxaPuawlbr8tIWgz+QUCSMDUrGkM8Su3ynM3jIeD
	 efLz8d3t7uW+GSioPXTPJxebRubALec9y3Vw3R9rjNEkqyPMJu+gtYLcgN5qOOxfA/QbF
	 c319sSr5abWSt9S8L6ursvUnpLgSVWIdEhbNCzc6I38q0dWPT+9hMR446/KjIERWtu0FT
	 yWMvZ9INdWosE8Et6F5yKgg3h2ksGWT/c9/TS9cUrmna8jTob0z2uGOA6/ndSWP1fgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F3F9606A31A;
	Wed,  2 Dec 2026 17:14:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F3F9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=k8buvFrt
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay07.hostedemail.com (Postfix) with ESMTP id 8FCFB1603E1;
	Wed,  2 Dec 2026 17:13:57 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id 7976B8000E;
	Wed,  2 Dec 2026 17:13:51 +0000 (UTC)
Date: Wed, 2 Dec 2026 12:13:50 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Peter Zijlstra <peterz@infradead.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, mhiramat@kernel.org, mark.rutland@arm.com,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 01/22] x86/paravirt: Mark native pv_ops helpers
 notrace
Message-ID: <20261202121350.181fb9fa@gandalf.local.home>
In-Reply-To: <20261202135512.GB677025@noisy.programming.kicks-ass.net>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201042201.3199928-2-song@kernel.org>
	<20261201074353.GB2883950@noisy.programming.kicks-ass.net>
	<20261201093642.57ab2300@gandalf.local.home>
	<20261202135512.GB677025@noisy.programming.kicks-ass.net>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 7976B8000E
X-Stat-Signature: twtc5psgs3yd3kbifntrm4qkzznnwkom
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+3yOBWEa57VQYWLOV+zBddGblcPyz4m7I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=nlbRbNt73ukcS2aBfn0xu4L3eqQRRn5XiDrfzRjFWnc=; b=k8buvFrtvcZV+zW8nTqMPIIFQ0QomQTMHbhfwBuwNp+wrsOph/ZIQ7zWjlaE9OkiNaGoaHCtkpLoBhR8JRWqP9X9urspwElZrNGQLidRv9qZBUpfphSLm1OO0aPtROj0BbqxquwgWivuOy0nht6npQka+nUZo+kCACHtWBpyK6Y=
X-HE-Tag: 1796231631-260872
X-HE-Meta: U2FsdGVkX19BwEIfoWGr5SZACle1g/dXkA5MbhOxeP5F3b0V1b4ahFPaktPoQjTrNGDiwmY0h43FrxHP005esUWKzlw1SR2R6D1YhtqdqN8/cM6OMKqFrKnN4TrN429h0yE8m+vzQv0N1c6LnpwDV1H8aHaVhr4HlPxQla35hRP/2NiiETMai4BABvLuectMssi3WGnmAyWTtmEcVXK9KevkGDqB6vWVFISv9PycBioFObReWf3NhVdRq7T7glBqXigTcbC36GqdkDD4GBx9MUeIl1x7es4xqgqSMRE3qN/yeSRL28jvqyi5nLDBPJux0syLv1bFNVzng7ERLz2yRJnNieKHXq9oNyFD62HGOCy2POIU6yE8jsmXR6N0VKFj

On Wed, 2 Dec 2026 14:55:12 +0100
Peter Zijlstra <peterz@infradead.org> wrote:

> noinstr is validated by objtool. Nothing tells me if notrace is correct
> or not.
> 
> This patch adds a gazillion non-obvious notrace annotations that *will*
> get lost/broken/etc. as code changes.
> 
> There is no correctness guarantee anywhere near here.

So basically we need something that makes notrace similar to noinstr that a
static analyzer can check to makes sure something that is marked as
__always_inline doesn't contain something that can be traced.

-- Steve
