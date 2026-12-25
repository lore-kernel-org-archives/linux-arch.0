Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798225698;
	b=4GhzW8WTaxWbq3Q2jAwhQcrsAbIFeKYy7wXeSyapZA06H1Bc6heWp8MiM7CMtElrGV3j
	 dyjkojrIgxsct++1ufthJhMoziOLOJYxOBNB9/EOt10bs+7/J/JTlWdsY8DhfEcO/A1rM
	 o0TpPa2T0BcYT5pVyoSMn4qBQqLMs0U6o7P+4V09eCJBmDLpDLibRFmGma5TeR9TOGq7a
	 6p/Nz2oDph+OdkSmQWW5NB42y94w6I5f/N3eE7IwSvnI6K3rl9Q+kIyjXQovV4MI2AK73
	 BIikGZulI7EAucsrZPsnms9USRjQ7oH3ziNvq+7YLCBxC/wxWVsrXxi8lW9enTi/GGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798225698;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To:User-Agent;
	bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
	b=w53be6A1LRhrAEYmCYxlEBdI9rynj81vmaaAO7x/NE1Zm1ZACd98TOKbiED6vK1g0F/D
	 e1bxpHkLquf7Mn09RJTxUkYNKBs1X1UcVkZmkzenTvzoF7x+lX+pB2JMSuAXfedR/Z5hW
	 1YOAS+4VgnAA+MCKxOTCeSkSCVBG8lAR2XJfed9/Q5ng0O0nzEFL1artcwpOzcR47RkJz
	 TKsjsKqUl4PvHz74oSEPnWHOTG+Ech7w1AIUFrKzdokPSwsPuXCTanO+qRa1OscZh8SMe
	 ln992KGI4/9H20eO1wEZA/n25WgrMy3n+ZR9kihBUQPVwTkHUYgGa1cbgt2Xf7j7+GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chrisdown.name;
	spf=pass smtp.mailfrom=chrisdown.name;
	dkim=pass header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7n06HL6;
	arc=none smtp.remote-ip=209.85.128.54
Received: from mail-wm1-f54.google.com (mail-wm1-f54.google.com [209.85.128.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 689ED606A31F
	for <linux-arch@vger.kernel.org>; Fri, 25 Dec 2026 19:08:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 689ED606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chrisdown.name
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chrisdown.name header.i=@chrisdown.name header.a=rsa-sha256 header.s=google header.b=f7n06HL6
Received: by mail-wm1-f54.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso31825975e9.0
        for <linux-arch@vger.kernel.org>; Fri, 25 Dec 2026 11:08:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chrisdown.name; s=google; t=1798225697; x=1798830497; darn=vger.kernel.org;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=f7n06HL6ruKkTaSQgeYxdgmOvzNGW+Rkeojm9X6BTGOxlrTbqqtRbk4Tik87eTqxD9
         Fp6G6md1LOSOTqVYqfdv+C/Ut6BfnZWeQ+HQ0nCkSSAVh82W/Mnbab6VlgL4l2aeoYp5
         OAgSnH6XyvsoXc3lxL24RvH3EhlroQg01IHSI=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798225697; x=1798830497;
        h=user-agent:in-reply-to:content-disposition:content-type
         :mime-version:references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aJBrfqX069I1In1r4y9MrYv9QbM7aaUDEPqJMm0Z2Qs=;
        b=fN3XkwZBWFi1OMiSBrTzKVWL2kNi73tjcJL2aPTYgwFf6LMpXFCd6/Qjv14wgEmFau
         wEfSdeh7ghCPat+Nj5XzUOBguQUndaf8yQAHZZW6QYzvYoDHoDLEHREK3tqaFhfsEexv
         nd7T/7fOHVQ6sr2GyUO5habKO8FWhmCW2KgFZcipMfLTl6LJZ6v1LZt2/hv4kRXqKZGD
         4ebdYYGqamP5Tzajm6DnuIfCzCniw0FRBFxZU72t9SreJpe0fFqKegROOSv7YD1f6YTA
         xtjowyHITxEj2rrgihSIJa1Rnga2cVjorUeckNqLLsNvF0Ij/a0MmOUpXYZyVyTK/LdK
         XMnQ==
X-Forwarded-Encrypted: i=1; AL+hErEPm2Wtn6w0bVS5VLLAdAeS4rRiTXTpViSsbxRC8ni5YUKbAfxCeIEawtcjfKkvtkESVeq1ErsUc3nQ@vger.kernel.org
X-Gm-Message-State: AB4q+uEbuDJOKhLNpv/lgNNYHq1xZmiscrYI1rnbbasHaAAFqjeyN8nw
	uhInBKP47nuP6piNNGtY2j2kqabKsIJlg7EHYoNwyxT3JUafSClF8DXScQ+Aj04wMBw=
X-Gm-Gg: AZFdTZebhBJwCgJ1Gtk9uiB+iA/ybYbsLDYbxDktklybDjdVwRx4dvWAP16LK6hGf0T
	nSZhOPsW0JPXd2BWj8TuPR8yarD/J6IUZkQSropa4DPJeBczXUQuQcSsYEkJjb0zJIrnyaAeSdB
	4NLJM+OaAfMrLdhWnLiVxIU2muUNpZThiIhYPCgCP7BDd4aO9hT1hnCRXmkvE5xQxXdHpTACV4V
	RmbVE1A9S342Pay6MesxgP6moBb10g1o6huFUGkt96vKCwt1mRYpPfMCjJ/fZsrGGt/moeR55ey
	gDTNdI5+xuAhr+YE5zw+wtXSjsV2KnaFyZbHRlLUINbhvgZt8FBHI+MSeg7WssKE0ueLh+6gV40
	PF6V7/WEVgwq4asOmjt8PxVpl3/LB84ex1QySzk4ZatL+Lfw0Hqgvl85coUwu8A3A/vfczv9L90
	HK2y5+BRkp9dTbj4OxkD/b049UOjTNz2zX8IoGD8JL5NySEoFVfQR+1YhB7jQwa3FdjwMBxyPyq
	Dvs68NRU662gOazk/Ot2CYcjASIHAaRG3o25S5sZmFy3eTAaJRdv22nJu7nqdlWOJgcPwruBUWo
	HB1PrjHTKB1/c9yOx85pv8kYGPcgawk8A28aksUHaT4GPD4DcXpzl0gjhnJS7SnMyT8NYVOxcuQ
	wy8heycBU+77iEd3Cc0a4YxjAs0QCc8mV1sNCfHtmRfO5ntbC1NM+kxBG5/nGdpzlr47eKp+w6Q
	Wwzz/s4ZuzJRCtUsOYIQkNmyX62pTGtWOGiVh3HnlazIlG8bj1AZHxVEqSZR4m0qja5O9lMQb5+
	I2ZSin/
X-Received: by 2002:a05:600c:6995:b0:4bd:a1a5:4503 with SMTP id 5b1f17b1804b1-4bdcf80943bmr207356205e9.0.1798225696016;
        Fri, 25 Dec 2026 11:08:16 -0800 (PST)
Received: from chrisdown.name ([2600:1900:0:4a00::])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda4ad3e6esm390163505e9.2.2026.12.25.11.08.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 11:08:15 -0800 (PST)
Date: Fri, 25 Dec 2026 19:08:13 +0000
From: Chris Down <chris@chrisdown.name>
To: Pasha Tatashin <tatashin@kernel.org>
Cc: akpm@linux-foundation.org, arnd@arndb.de, bp@alien8.de,
	dave.hansen@linux.intel.com, david@kernel.org, mingo@redhat.com,
	pratyush@kernel.org, rppt@kernel.org, tglx@kernel.org,
	x86@kernel.org, baoquan.he@linux.dev, catalin.marinas@arm.com,
	graf@amazon.com, hpa@zytor.com, liam@infradead.org,
	linux-arch@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-mm@kvack.org, liveupdate@lists.linux.dev, mhocko@suse.com,
	msalter@redhat.com, nivedita@alum.mit.edu, vbabka@kernel.org
Subject: Re: [PATCH v1 0/7] kho: fix vmalloc restore and harden early boot
Message-ID: <ay6_Hbr1HECRt3L2@chrisdown.name>
References: <20261224202839.438231-1-tatashin@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261224202839.438231-1-tatashin@kernel.org>
User-Agent: Mutt/2.5 (7c45efdf) (2026-12-19)

Hi Pasha,

Looks cracking, thank you. And I like how you preemptively labelled it v1
as if suggesting more versions are inevitable :-P

I have one comment on patch 3.

For patches 1, 2 and 4-7:

Reviewed-by: Chris Down <chris@chrisdown.name>
Tested-by: Chris Down <chris@chrisdown.name>

Happy holidays,

Chris
