Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798649954;
	b=Vj5IQFZrgh/CuonJCEiw72vEuKcCeXs+fGVvM/33oWZGExIt+8ZUaiEzXZygMbCP7QFk
	 ncjHgJ9V8TWbFD4hcQB5oflpAHC9eQuLnsS56jUb6Mg7YVEpb3ONJIrMa5MyGIqDtAO7O
	 73f1920r8KsqypW23IXfaJmWor3Uia/PkLCZmES5nec1shQ+GRV+TVcv2SMVfOdiNcInY
	 gcg+NeJaqSwTbEwDtffBmtlSnftPVqBFnosftd6HZWWD/g+GMaDHuu6LSxhxCU5/5ew0n
	 d3U4JOyCDFbsRHl8GxPKQPpV3iriYeEfx4JIQB9nrIWXFlAm1tK4waM/iqsn5vIHoOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798649954;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
	b=10i9XaLlaT/IE47aaUjT+o+ymh+QrfXgflHRDT1ifjB7TqFgUQtmTUVyOIGVRb+SgMlx
	 1cy2MHxnkF6QEOAsVelOVap3MqHHbNefcwspcGeKW5sF1a701/WcIT6NWCfvFz/VA44Oe
	 kZbpWYD55p4t70uT5JbWQmHBvHpJMSGsYZNsbXY18YJXKNLtLCs0GHz7hOCeh3rYBQdnO
	 bf2dMFnMiOykJC7v2cwiub6Y9fIvzkmnrDjN1XsIR0SZzKBr5+nZ7yKIz1pRLsGkfWCuJ
	 i14Xt9VbgQ6vha9Y/6xGWPwli5tSAc+oNkM+nQrwwJoD19zLS8XGnTxCNiemHo95hug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.com;
	spf=pass smtp.mailfrom=suse.com;
	dkim=pass header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA311606A31F
	for <linux-arch@vger.kernel.org>; Wed, 30 Dec 2026 16:59:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AA311606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=suse.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=suse.com header.i=@suse.com header.a=rsa-sha256 header.s=google header.b=IrsOutDu
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd8159a322so57884485e9.1
        for <linux-arch@vger.kernel.org>; Wed, 30 Dec 2026 08:59:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=suse.com; s=google; t=1798649952; x=1799254752; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=IrsOutDuKkdg9S/Twpfqm7RSupsXq5oxhPat6tZ2gn+Jhq72lzKbU3urvgrRwMWJqF
         xXJ5t8TSecff10IvebI0cdFWrGwUvmAM+C6XJB/ycW1dni0gJYvrOAR63NMwZXi4Gz+2
         my7GTUlluWWwa7MKwTpstAFiNyFcoNQUSgnmS1/VmtnJRIvnvD6poGNhJcZQsZ8k+Xa4
         0qZCN2goyXBVQW6MjWO3gKVgbn1Dc45aGkAt0OWqp2Dm3HNrKyPqdWYtv/YAw6Fft0yW
         kkUdHqOXPRpQO9ssrUjlqR026ZNzlCaft2qkjn9EQ3h/Gz1vFRSP8HrNpZ7c3UVpy2xx
         6VkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798649952; x=1799254752;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xs3IMF03cQGQVGv4mXwgwb/14VCrgz8wqyWEKn36Vkw=;
        b=FUjkoUJJEagrnolBDlIIidlWf9AtEGptSCHMCM/stCblkH8qTFEQgfH5VrWu7vLpho
         FgHbiGmJDcs7Dij4YKVSYiL+aK1uP7BSnI0yJmRq1fY7/VWIuRrrGHQ8hs/8+MJC9ypP
         NljgifNO2PC2obYt2N4VBunBRS0Px7FPtQJv6ieWQzDhbibgVZ1i+M7933pKTSD5j/Uh
         5Uv5REYg13Anw0nolMENvRqAL+v8r+xSXhq/eeyfGZoRyn3di1N9/DLXXlyDEzZIkeom
         7JcB+4owP17FgVIRqsOo5Q32j3NXgaAnQeXV6YvFAsnHtkFbDv4zM0ek0fEaJ2emt2SE
         dxWQ==
X-Forwarded-Encrypted: i=1; AL+hErGyOgy93LjyAWPXuUxErfty1ouPdLO0Pc6BQha5p+JgOHZeCLL4IQ/H0fhiv74UI5hAH5idSGZJpXBz@vger.kernel.org
X-Gm-Message-State: AB4q+uFCUUXIm8mn/FreLWmarZMcWoAnmBOP/qtq8B6opUYugZ/g3ApB
	7yx1ZPdnc7ysPjDUgHZj2Lvhg7skVEMYgpYmrr7OMcrP3r7b/B7l1jwr8wNwkUQ5qko=
X-Gm-Gg: AZFdTZdyKh0sIxd4iMTKvSBnpc5pJ/X/Hu8mjP7jdv6bL5vi23BCJqZU/nTf0BEkrnc
	pHBmX5mdznYJacQq7d73+0qTT8jPvqNwt5B+d6Xp18tig14iwZ4WinzLLL64OXcdfDRDSBqe2vg
	19KHWwRRu7mwpX0FVUREwob3RH5TbkhRtv3JmWGPNR80WLPQXOcK9bEzEMERkDEaQGyinqpziqz
	kQMkW5z1g4EuPmI3wSi7PwNv3t4nyvPTq7qZd5nniwiwdqNbZMs/OqMUViAgXnNR+ffKgRG0dTq
	izeUNEdVq3ncbAfNZlvL4xD16QUWz2e+tMNJHFyLTbFEwZgVQPsKvqh25j6Hfjb3THdAEpNSy15
	KNBzc/B8Qs2jEWX60locYFcALuXcCiT7GYLW4FjoE7dtsNeyhtBk1OQPtru6qatoiB7aHA4fEzM
	ns8w77hvjCUM4VS3IfmADfzW6eDH1xjgVxr7QhFt1Lse9LizWi06D0s7iUpeJKNm3Kpg4XnIaPU
	iP9FD8sPuih3vo79lkWQBynQHxEZs1ry5N7/fWFK0mOmR6etVtGOTP0SDD+ACv9xkcrIZjIhlsj
	fRgh/TfnbVZvcw6Zf6uRa5i+nGMqhprr9ziE4WmI2mAnX/t434EMh+8eWJx0L8HjBRZN2JBp/hk
	rY+JCcYnMVbo=
X-Received: by 2002:a05:600c:34c3:b0:4bd:813f:5585 with SMTP id 5b1f17b1804b1-4bdcf8ba15amr420707735e9.6.1798649952229;
        Wed, 30 Dec 2026 08:59:12 -0800 (PST)
Received: from ?IPV6:2a07:de40:8100:0:89a9:fd0e:583d:4a53? ([2001:af0:8000:1409:193:86:92:181])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda37132a1sm663805105e9.2.2026.12.30.08.59.11
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 30 Dec 2026 08:59:11 -0800 (PST)
Message-ID: <e05e55f8-b5a5-45c6-9aaf-55fbed95d619@suse.com>
Date: Wed, 30 Dec 2026 17:59:11 +0100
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
Subject: Re: [PATCH v3 5/6] dyndbg.lds.h: keep __dyndbg sections explicitly in
 module linker script
To: jim.cromie@gmail.com
Cc: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>,
 Luis Chamberlain <mcgrof@kernel.org>, Daniel Gomez <da.gomez@kernel.org>,
 Sami Tolvanen <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>,
 Andrew Morton <akpm@linux-foundation.org>, linux-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-modules@vger.kernel.org,
 Andy Whitcroft <apw@canonical.com>, Joe Perches <joe@perches.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
 <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Language: en-US
From: Petr Pavlu <petr.pavlu@suse.com>
In-Reply-To: <20261226-vmlinux-lds-v3-5-245fba1c80de@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 12/26/26 7:35 PM, Jim Cromie via B4 Relay wrote:
> From: Jim Cromie <jim.cromie@gmail.com>
> 
> Isolate dynamic-debug's linker script sections into
> include/asm-generic/dyndbg.lds.h with 2 macros:
> 
> - DYNDBG_SECTIONS(): move the 2 BOUNDED_SECTION_BY(__dyndbg*) calls
>   out of vmlinux.lds.h DATA_DATA into dyndbg.lds.h, preserving their
>   __dyndbg_classes then __dyndbg order.  vmlinux.lds.h now includes
>   dyndbg.lds.h and calls DYNDBG_SECTIONS().  DYNDBG_SECTIONS() stays
>   unguarded here to match existing vmlinux.lds.h behavior.
> 
> - MOD_DYNDBG_SECTIONS(): keeps the 2 sections by name with KEEP(),
>   aligns them to 8 bytes, and sets the output section base address to
>   0 for relocatable module linking.
> 
> dyndbg.lds.h includes bounded_sections.lds.h for BOUNDED_SECTION_BY().
> 
> scripts/module.lds.S now includes dyndbg.lds.h and calls
> MOD_DYNDBG_SECTIONS() right before MOD_SEPARATE_CODETAG_SECTIONS()
> (consistent with their placements in vmlinux.lds.h).
> 
> This isolates vmlinux.lds.h from further __dyndbg section additions.
> 
> Cc: Arnd Bergmann <arnd@arndb.de>
> Signed-off-by: Jim Cromie <jim.cromie@gmail.com>

The subject line should be adjusted, as the patch is now primarily about
isolating the dyndbg declarations into include/asm-generic/dyndbg.lds.h.

Looking at this again, there should currently be no need to explicitly
keep any sections in modules, since they are not linked with
--gc-sections. Strictly speaking, defining the dyndbg module sections in
MOD_DYNDBG_SECTIONS() is unnecessary, as the default linker behavior
should be sufficient.

Nonetheless, if you prefer to define these sections explicitly in
include/asm-generic/dyndbg.lds.h, I see no harm in adding
MOD_DYNDBG_SECTIONS().

Acked-by: Petr Pavlu <petr.pavlu@suse.com>

-- 
Cheers,
Petr
