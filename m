Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798508677;
	b=uNKNvtI8TeSqQ1b4LzEVYvjTw6OO3a7lCR7WhGEhW/h11bMgUObEo72U3+2O2nnl3rY+
	 532foZYXDGdse3OdLAsUnOK9o7RXJiQ/kMRZ6oSiZJ73pORkje9GMBLyLIxiYWFOn1K3U
	 s3cX15l9W8ET5kLSpL1XrgqDMQOuiU0CJLAt+6IBmHBkOMZKJ3dtYFukZb/Mmaq/VYex0
	 3scdnNKwELWZxOpMxEZjgE+gzyWMowIWxbssSU74bspmMFfKBJQQ5SIEiYnfMgghh1D9B
	 CPZ0q3cK5Hy8kfyOPkaFMLgY+1Uo3F7gGx3Dn3m+yXJgIAjedn5mPqHNdd/e4XNDEOw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798508677;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:User-Agent:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
	b=KM8CdGcjm3yx4LjcvZuHirW6lt/nXEJZaBtdTq+kGU49FBbJTnqSCssPbiDkOlJZXGQ/
	 lPCxkZREvksaWCU7GXq9OAj+ISJuKCh7bMqPDJoBgbgL5kXDmQ/pDxsbkAY/b059tjisW
	 S0nh4SID6GXXt5FRrBAPYt0gLiBT5TtD6cVQ/pcM4+aO9Pr4w0O6COdBdX3bvoSexRaI3
	 2STnjBZ7IGvAHl3L3Tgy48IvvwqwUdZLKdOX3AmgjC3NNCmEL3fNbTlrFXd0My1n2yRkf
	 q2pDzEc6UMlldzLrmvHL+oS/oMG4QyuyHe++oMAtVV35yy+uU2wRqNIMwymJkDSCyEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b="EDTNdI/G";
	arc=none smtp.remote-ip=209.85.167.198
Received: from mail-oi1-f198.google.com (mail-oi1-f198.google.com [209.85.167.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA1D4606A330
	for <linux-arch@vger.kernel.org>; Tue, 29 Dec 2026 01:44:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA1D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wfelipe.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=EDTNdI/G
Received: by mail-oi1-f198.google.com with SMTP id 5614622812f47-4b597558c4cso5965462b6e.1
        for <linux-arch@vger.kernel.org>; Mon, 28 Dec 2026 17:44:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1798508676; x=1799113476; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=EDTNdI/GWt2eBySmDuPRgFeoghAt7tlmPBl93lcnVjN656EaTb1XdkerLJQ4GGFqD8
         OpHC5HrbLV2fb3MreD5EhI4LtCtH+sDnPYEAzfxiW/xnzD1ZW7FebykGcLxOuTmCyAGQ
         05M3ssppVoleqMMWTV7xHjWuznPdAXno2QR1VFwUMKy1flF0RicYWDDqGvXa5Gi/dcep
         G0HSxzvHh7iIUEHgMO/WIMs82MBbA/9NqBSarEKa9ytvSnO/BBFx2i+gyTwznB9/3kR7
         zNdXBOsdkQm3qsGwckJ/7beV2juMjixnoRiyWZCt7YeaX3sDXWudWvboc6hHwh8xUgcL
         kcUg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798508676; x=1799113476;
        h=content-type:cc:to:from:subject:message-id:user-agent:references
         :mime-version:in-reply-to:date:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=NtRp/Sbx27tZrQ2dfvj0bTImgPq4N4t5MEMgS9v2RNk=;
        b=MplRv+EoZkt8/De0NGxgC+Ykt5MTR810TWC+UX84c5QFvmF5Rls6sFW1C1pDqMFn1O
         gpzaM2mxY98oTUlJeoRN1O98tMn2Or7esfEIyz1N9bxbo8jhZ0h4T5eRCgxTy5tBMjLK
         WZldSoS4Tpcrl6QW5e2JOZfXfzH/UeLW/GTEnIFG12pbJniq8286aCNiJXkQo9nrEr0s
         OEBeZCtEpas2b48LLiBez6qvV5jKG0icvfgLCP8GL+mbnuVUvFReYa8BHSbQYt4yBPX9
         IhFl3I/2f5NwL42V+UFNFgbUwyjJ8cfIpPmVw1/4KTwHT8El56PJCr+NLsnazvPBeYWL
         OX8g==
X-Forwarded-Encrypted: i=1; AL+hErGPsbbd4SEKEfh1Ilem8jZKbyR9Rb9rmq9AbSYekQa638hhrfhq4/RICD95gor7BA6OkdYCmf2as+IY@vger.kernel.org
X-Gm-Message-State: AB4q+uGJtwonw7v54STTU3mZpRlsnPAjfmqeJ64x/kgbqrhXxXrb3Zol
	6GG+Soo/hu7s48dl1LkfDnBpT5bkXRqbs02uN4bhFvoaNsdhqYGmyBYz3icDG4xUbIocdhYJ8sZ
	ZXBdTaLo5gw==
X-Received: from iowa7.prod.google.com ([2002:a05:6602:1487:b0:9ea:d3e5:958d])
 (user=wfelipe job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6808:17a4:b0:580:3512:e07f
 with SMTP id 5614622812f47-589a3ea390emr17784561b6e.21.1798508675479; Mon, 28
 Dec 2026 17:44:35 -0800 (PST)
Date: Tue, 29 Dec 2026 01:44:33 +0000
In-Reply-To: <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
 (Geert Uytterhoeven's message of "Wed, 23 Dec 2026 14:22:50 +0100")
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20260818231646.804507-1-wfelipe@google.com> <20260818231646.804507-2-wfelipe@google.com>
 <CAMuHMdVTqmXLZ-Qa=2Tt0kOgf=M1QO+MLfCgzTEf9esZoO8vOQ@mail.gmail.com>
User-Agent: mu4e 1.14.2; emacs 30.2
Message-ID: <p973pkukkghq.fsf@wfelipe-west1.c.googlers.com>
Subject: Re: [PATCH v2 1/2] init, arch: make CONFIG_COMMAND_LINE_SIZE globally configurable
From: Wilson Felipe Pereira <wfelipe@google.com>
To: Geert Uytterhoeven <geert@linux-m68k.org>
Cc: Andrew Morton <akpm@linux-foundation.org>, Arnd Bergmann <arnd@arndb.de>, 
	"Maciej =?utf-8?Q?=C5=BBenczykowski?=" <maze@google.com>, Paul Walmsley <pjw@kernel.org>, Palmer Dabbelt <palmer@dabbelt.com>, 
	Albert Ou <aou@eecs.berkeley.edu>, Alexandre Ghiti <alex@ghiti.fr>, 
	Heiko Carstens <hca@linux.ibm.com>, Vasily Gorbik <gor@linux.ibm.com>, 
	Alexander Gordeev <agordeev@linux.ibm.com>, Christian Borntraeger <borntraeger@linux.ibm.com>, 
	Sven Schnelle <svens@linux.ibm.com>, linux-arch@vger.kernel.org, 
	linux-riscv@lists.infradead.org, linux-s390@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

On 2026-12-23 14:22 +0100, Geert Uytterhoeven wrote:

Hi Geert,

> Hi Wilson,
>
> On Wed, 19 Aug 2026 at 01:17, Wilson Felipe Pereira <wfelipe@google.com> wrote:
>> Currently, s390 has the ability to configure the maximum kernel command
>> line size via Kconfig (CONFIG_COMMAND_LINE_SIZE). Other architectures
>> define a hardcoded COMMAND_LINE_SIZE macro in their setup.h headers.
>>
>> In some use cases, such as netboot kernels, rootfs configurations, or
>> larger initramfs setups, a larger command line size is required. While
>> for embedded workloads, it can be reduced to save memory.
>>
>> Move CONFIG_COMMAND_LINE_SIZE out of arch/s390/Kconfig and into
>> init/Kconfig under General setup, and update every architecture's setup.h
>> header to define COMMAND_LINE_SIZE as CONFIG_COMMAND_LINE_SIZE.
>
> Thanks for your patch, which is now commit 1187dd34054e6815 ("init,
> arch: make CONFIG_COMMAND_LINE_SIZE globally configurable")
> upstream.
>
>> For user-space API (uapi) headers, wrap the definition in an
>> `#ifdef __KERNEL__` guard and retain the historical hardcoded default in
>> the `#else` block. When user-space headers are installed via
>> `make headers_install`, unifdef strips out the kernel section, ensuring
>> the same value as before for user-space applications including
>> `<asm/setup.h>`.
>
> Just wondering[1], what happened to "[PATCH v5 00/26] Remove
> COMMAND_LINE_SIZE from uapi"[2]?  It seems all parties involved in
> that series were CCed here, too, but no one spoke up?
>
> Thanks!
>
> [1] I still have an earlier version of [2] in my local tree, so I saw conflicts
> [2] https://lore.kernel.org/20230306100508.1171812-1-alexghiti@rivosinc.com/

I wasn't aware of those patches and I was wondering if they were still
used. I can follow up "[PATCH v5 00/26] Remove COMMAND_LINE_SIZE from
uapi" patch series and resend them here.

Thanks!

wfelipe
