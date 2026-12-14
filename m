Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797244834;
	b=CY54zVAR/MQCv38LQUGqfYpNfN5f8qfIj+9+2qKOBGu2M18ZSRkYYhy49yyxSv10gkLu
	 eqqNBaxxvmgyNZ1920ED2VKNw6NbHGDd7HCjILPKcy4Xg1po3wT1iL5AAT5Jvsis9qX6y
	 FshQAjBpVhTszp4hX8jsGQ5MFyLTJGixPNakS2f6Dmt/fH/XzzI+tdRhFUgUxDYUq4Wnd
	 R2PNFvesZrG2Eni+baUY5IgSAW5QSmRlxQcD133qc4Z8KIpm99c00VuUdamjqgX+/R/qS
	 eID5qKM0sNMv8aEdMWtYS5OsqhBfrct1QM7yXtJSEv6af/LSmY4mo7VsQtb9ZPUmbKg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244834;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
	b=HWe4gz2dXPblNg6Mu0Y2S0TUIkl8VEUQQk/9okEQPgdfXjAvRyrRFleiLWF4Ph0iiIg/
	 p+wbBuI3HksvY+d29iif2vBqNYnB/nFbn6uWkt0AK1yOIzFCeiYXj22LoYt0FDUIgABc2
	 OCTMHsl6RE4Y4bzx8N0OWO/f7HrQwVVJtnGX/twuhMurgdwJjoUvAJzu6NJylSoUZgbDJ
	 GmX+OYGQhVahYdNQdM0GYJgCDSY6LZ5sMQ2MLS4I99/fo4SrUghpcy9c84d71GAUJs8+F
	 Ng0NcQQW0D7IOU2REKCuxUIuH6MRgZyUmE7R2wQtQfwKoGyQBwrZlxlqyD9uYu3vnlw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=0x0f.com;
	spf=pass smtp.mailfrom=0x0f.com;
	dkim=pass header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=TuyhzK97;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.173
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com [74.125.82.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A656F606A329
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 10:40:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A656F606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=0x0f.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=0x0f.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=0x0f.com header.i=@0x0f.com header.a=rsa-sha256 header.s=google header.b=TuyhzK97
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386c336eab8so3144055eec.0
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 02:40:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797244833; cv=none;
        d=google.com; s=arc-20260327;
        b=sZ80ffI+s9U6BE2CoREmaeleEx3iKIJLJ6m9/sREHZ4Hnhl30D1eF06lH179TBOz3N
         lp+7ukzs6ypjeeIGF+nAS9MN3micAqfNQsIhv+SC0DaB91tzrd2y40Zk0mt8wgula5w/
         OlKg3PxVWam/OSRW6iPaSqKhYGAiYEOwO+Uifw5Z9RvYvLR0Nd9rMqcOreEj6SM21Ujj
         YeYof59ODKSjkuxWCd4rKTJMG0liEN8PAXMxxOvqOQhpFetECWDff/b50ZfeEbx/rem0
         hnP2XKnK0YRMJhUtxFylID+4lDR+Oj82saE8auMMc5rWRrOPS2AwO0UftuB/8RjD5nXo
         JtVA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        fh=YWwv3cR8dI24dRu5CAgeR6PTsbR7YbpE5mivlGMk8wc=;
        b=IbIXPY1QdLRQMxCgE1jqZz1ssTyV+X7ET64yFg+pQ/LvwEGxzT0I1QK72wskqlpPto
         TOjMqnPofXBR37Hq+RVcdszD3HMl36IFhs0HhIs36O6U27VK9dQ35xU54LE9+8mgDO73
         B1fuh0yw0E8p+nhhGhYr3wZ3z9OiIqetH5PU2DFsGKO/qHzh9yVs+HQWfq7pCh9Zg6Qf
         yiPxzBaO7dbyXN3+P2W5rbzFLlhOhBeidJnOHtoSHQqJGT3HTXxga4jYzbdFjK62oVbp
         Hgae9O98tCPbnZa6PePMu1BFeXmW5AuSK1W2SOm+q6B8+1HJgqGQz0NQi6viqI5qHNoG
         N/7w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=0x0f.com; s=google; t=1797244833; x=1797849633; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=TuyhzK97FFsJCPkT+8SCh9CofZdGw44WrxMKNK/7jOQmDsoT5asA4zKrpZNuGGWxxB
         iFny+7vDcKz82BFXb5tomYXSmg6CRTOG5senb36tRnaqo0gg3NMpQK9xeO4amuBh2u66
         biYPxioNjf6h2bvdmRwpReDXq39D0pCH3Ilew=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244833; x=1797849633;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ur5coUvphmu30smayD7wCz15ZNg2bT7PcH9OWVK9ma8=;
        b=NlIYikn84MQGv/ufDdDYVGgJGpV/3Jc/K14MoZhY6YyC+k7aG0Nf0/HrPa1cZjoXgp
         62W/s7AmLUEy5MdS6w8b4e6/JgLGHGl32a6jEecHf/lzcGVIZmkRJrnogAr2k1HaXaP0
         gONSy9xGLhuoeJZpVfjtteWJ+4uRwk7DcP7+8HGaB0zlXFSaqdgYraYzBJm1Q8BZh7St
         MsDtYHV3MNBEnNupa4XKlfTm1nbRfrBIUO8LulucUNdnY7t1yu+LB9BxE3QaIL7bujlb
         Qo+bxSa/BqhYgyueam8zeKwH2iV9B31Wa4YWadjGZOuKwgDv9ubS1nuim5aFRY+8HYNB
         3vVQ==
X-Forwarded-Encrypted: i=1; AL+hErE1la3jnq/mO/VEq/wbJrM4t+y9wvlftAbUtWi81jzdsNI2mNPjfLIWQwlwt3LTPatYvlkldgRlQRXn@vger.kernel.org
X-Gm-Message-State: APuU4Z/f6qfqsqKqDDbRw2AKJAtOK0/ccCoMMi3eHbvcEVm9NbgeyFWi
	1uMoR/p7xISUgIRm63NLX7w/yzxLpHY/5oe2TIXb0HqXLELww6yA+FOT71R13Xqo0egPveVZT3H
	4vrnrS4ZRvP3B7xbNKVSJkXlZyegEiRsAEaiI15Dwjg==
X-Gm-Gg: AZFdTZfjthdiZmi0JEvw8UTzR0V3WMbE5qi7RhGRFT6d2t/2khgNIYKwHPKX+1s0aGo
	qFY7YWQG51eXGi0pqKSRMH3vNUDbpZGKS36kyNULsltq9ykFO2q4aFEaj5fSc4V0BCOOM5CDMpP
	3/VTcyvjg0fl3rCTn1HuDuEAM82BzhLcV4T6O4aHwHDibTg1A5WthpXymtfhkMKCX1CZwnr0RCo
	jz3dtbh+g/nUcbL6ekzN1KrrPo2zVMh2i8blxovH9kvPCIJZwA5tMGHlhBeUekMeJyV9UB05Mo2
	VPx6cLftmcMJabNsNI61+WiCJqBKE8gGF0Epg4+QKmj4pa6GS/EGhVOwhCNgrFF6pa+XVMhnFee
	9TpJCyn528jlj2rw0i1jcFE+nchsRDCKwHLU1tXB/EaVd5omqvREWJAlTr5Aq
X-Received: by 2002:a05:7022:6a3:b0:1b6:1dbb:59cc with SMTP id
 a92af1059eb24-1b621461e09mr9187265c88.20.1797244832647; Mon, 14 Dec 2026
 02:40:32 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
In-Reply-To: <20261213072819.2694518-1-shingekinocore@gmail.com>
From: Daniel Palmer <daniel@0x0f.com>
Date: Mon, 14 Dec 2026 19:40:20 +0900
X-Gm-Features: Aa3M54qhNKDWux4Ohp6Xvhf-WQtj23XeaZXJkfmZhSE0FuRc_ag_WNXR71JHiFc
Message-ID: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Geert Uytterhoeven <geert@linux-m68k.org>, linux-m68k@lists.linux-m68k.org, 
	Finn Thain <fthain@linux-m68k.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi Tzu-Ching,

On Sun, 13 Dec 2026 at 16:28, Tzu-Ching Yang <shingekinocore@gmail.com> wrote:

> I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
> QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
> before and after on one of your Macs?

I boot tested this on 68030/68040/68060 and it seems to work.
It is a tiny bit slower (measured on 68060):

Before:
  [   66.040000] find_last_bit:               129455001 ns, 163993 iterations

After:
  [   65.960000] find_last_bit:               131886874 ns, 163324 iterations

(I did this a few times, all of the runs were close to these numbers)

For "does it still boot":

Tested-by: Daniel Palmer <daniel@thingy.jp> # MVME147 (030), LC475
(040), Amiga 4000 (060)


Cheers,

Daniel
