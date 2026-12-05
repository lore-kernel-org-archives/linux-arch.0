Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485376;
	b=mB0YiD/FlMuz7USj1h05rK5hW4OtuOhXaxP2n0uiC+qG9w3tBjDFyp/vcNogSkbpTNcF
	 jOZj6kB7J1OWSWuHHOQvy/PyzomNw3Adn0PV09ZQF8DSZIFwdcsIVLjKIaWg+KzhyuCEw
	 ZAGWq9ZvB6liMWutyUcD7b4wl5hPbv3oATTu729bEq+y6r4hEt3ZL8tACxStZLRqiye40
	 /VLDCKAXPF+8jq7a3OPbBw9rRIbbGPlEBe4y8yHQJkFs/yI02UFkMtaF0C/X+lc1Ltfia
	 7vsVZ/41L5P394CKoSy39L7WgF4tW1iXul6Kzoy8geuTsKp/m1Jkn2kI7qrW1Gm9lwg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485376;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
	b=gtXdGvIeIsPWIsmj2ihSrsbUOBArGBDrdpj4UnglBRR1OXvTEIk8i9zCktYRsrwrU5L8
	 zCHNdhw0GjcR5EVnMjDe5+5S5ncD628WwKZQLhS53NDT548xgRBxVxpXf3E67qkAybwNu
	 HY3ahzhvDGCUouZZ0SeFr769eG/9CZGzj79qUSXEMdrfuAWe7Qjr4auP8uAovaCZv2/B7
	 UAMddaK1dIzW7PThskYEezerKx9KIk6u6kUCt4yxdczikaXvRX3bhrRFCFYH2sWCjbRJk
	 qawzVMa4KJqRMgL0+Allh317eX43tWQpeLEbGkRa0Vvh0gy2s6hiFCalnZRhR3jqq0g==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.181
Received: from mail-lj1-f181.google.com (mail-lj1-f181.google.com [209.85.208.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4DDFA606A330
	for <linux-arch@vger.kernel.org>; Sat,  5 Dec 2026 15:42:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4DDFA606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=pTySCn6M
Received: by mail-lj1-f181.google.com with SMTP id 38308e7fff4ca-3aff85737d8so2591891fa.0
        for <linux-arch@vger.kernel.org>; Sat, 05 Dec 2026 07:42:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485374; cv=none;
        d=google.com; s=arc-20260327;
        b=QlVipfOa3AQCsWKLkU9d6dAjxn1aUxheRblA/HKs6aO2lpzByaMqPifInsXe0kDgYB
         T7FPepycFlo5fSSdyr9fqig2M4Xgmb3g8v6wDpYxdYD4hiPyEWY7R8XI5lVCoRybw5qT
         1rJ23qAm25zHyhAgUfPtmgBUIcFAhKx+XO0Lhz+1HLTj0oLpFHc69eNne4I8uPmtWG9b
         6httDnhDSCpPCgAwx0Nfjul5ktbKHRkRfwdwNORLv+nojmg/IInG/Nos5Wcd8yVlj5G4
         umyGtbNmxEeDFVigwh6SRZ3XZMxqfNJcxWIn1hDSgtFwpLGj7Yl5i2dMN0lWAb+C5oJz
         ZQQw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        fh=vHlaFwgTboQyQ2XjwIfkBg9XhX5D/SXezXh7cxEBw9g=;
        b=a9BJyXt+aMaaiMCgNf9IdBRnhSrLb1iTH3yEKmf8RsYjEQkEClqawrCtopn8aPB1NI
         nnVdDbzqXgDpyOJ4wRypsK6LjBj7kFmHnudwt2Ikiblf8y/YuCKQ+nDnd5pp0w8NS3up
         qsLaLjzWm0qYv3TVv0qokEFm9AYZT+TVyUkc+BSacGsFVKf/fDoWIly+yDQ27Qh3WkAH
         /N7PLQFcI0OpF6moj+b+wXHdlmVJbFSk8Je9sXcbZh22lAua/yHqcgLC7zz/kQ6c1dfj
         FJ6FPWMK8zfDJ2YVTZQ2pXNG3aKPIIo002OBPTyWbWkTJGxJRwgyMQeNKD+bP5cwuOR+
         1FLA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485374; x=1797090174; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=pTySCn6M07I1xfUHDaTTClHu7Xzxe4r7/t4zLBjSaJUIOPv4kBW3grt5hMcQAUjPDa
         der6fTt8uzKRgDUqxo/I1txbTwNO11yAH/8S0/ou9uyig4yBzXpf3ySXyRYGFIoyTpPS
         aF0aGpBc3G8cFQ8/xWlxPhzGGhnjkMOHMPgWJW8NFO5xxbI09UZkvg5WSlImNNpqNU7j
         iMU7QD7loN87ISQNDO+2mzO5rlwxZCt3Xu6OefEf97TxOhKvSx4soNxZ//oxooD08Ec+
         qu946/SvfSW5Yuiz55/+7SqITOQoVq6NmqdrU6+AXghg6pBPKk2akKNdMARQuhFzFDPs
         Jccw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485374; x=1797090174;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WPCgAb1/cyLmuHL+Iu4aLGLGpNZDFXDYm8nEMgBRKjc=;
        b=0zpVy/9HR8z6or/8RJvgKdPucYhS82lcW34EVK2d4DbiINRWAF5dKIz4NgLzirOR8E
         xr6DXPpNOQsrzrvTH4S4RPKajfH1SK8/oLQ2tZ8BMmk+/7c/IwyosmxJtzMgjfDqe1xo
         nw0djYT3JEkOO3c7LVWVzyxDTOe4x5F7+iafYKiOnSYWD8ZWwPdMOibjBjfGg4NeBD7m
         j9El85wGJCTVlQXfvr/pDAgT+briB/TbT1Brd2KJdI+186VZhbGl8c4/aTU3cpAYPqsJ
         h8dsgYjicxtTlyFWofYEEeZBhg9TIKxGk/F7Y9jHOmYvWbkUns9Zpo6RMAFmWcwgMjt3
         Cvog==
X-Forwarded-Encrypted: i=1; AL+hErF3ir1QI8s8FWLASuAV5FOPfrwrcD97J+MiEO8LrSWtSxa2Gr+qRJto6/GBNnUMi2PnIem4c6Y1fyrs@vger.kernel.org
X-Gm-Message-State: AB4q+uHsaaDZ6EJDUPNpu74DRtkmDzQ5yLynYzkMd+Xiwte53zaw6QQt
	Vl6aSvinhGP2FNpvWIH9IoyBGNP4yrZlYeS9vSm0z6tMaIjXFEEJ+x+f4NE51bBeHe1pKOSBfTC
	hFFZlvcaG1E7989jPjShtcciCtewHi2k=
X-Gm-Gg: AZFdTZdfqf4KBrhQ64JX4X+P/JgBq1tnAlIQKXw8uvyYLF7ajeQAuc6a/V+IFToau0C
	7+1nPkJKVtk1g0/z1qIGVQ0yEsUEI8LKxjxbOA7RCBug3fIDDIItgl5qSDmjoQPpMcv7hlrmhY6
	TgDkyqatmZQL3x00rDcl9y9EoXwBeQ6jy5VOWhaZnR3nr8KnnZZPKdoDq0g6oiMSNHMurmSqtVC
	I4uks5pgbPE1wiaZCKFxZ+s8EN5Faz4RrVjpr2zaPgJUtp7cqsXNPHSpiG5qACRjhWzRgAy6qhF
	krBoZdUh+HcVHSwn74xhBSZMJXm/pndqEFRGnXSAwvS49sHmE+br8jwome0Z8p/gFF+CuEfGub7
	WxjTFteG1Ou78YCYrog2IQS06pMe8kc59psp2P+fN1+SyLugdg+RPwqPmgIcSbWYqry0RuKOK5p
	ESkjoTPPdit0TILOiZWTRMNavrRDOwlHhgcVSWTV5qNrs6feuJv+k4RsX1Xsl2W+P+PVupKVQr7
	icaKRikFW8hLLNhf8vwZE5briNLXn3wTAJ4sarivoZTQFAt3kIiw1E3NaCgF9JEWXaYpQ==
X-Received: by 2002:a05:6512:304a:b0:5c0:465:3fc6 with SMTP id
 2adb3069b0e04-5c38baffaf3mr765913e87.4.1796485374109; Sat, 05 Dec 2026
 07:42:54 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261106164521.116168-1-atomlin@atomlin.com> <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
In-Reply-To: <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:42:42 +0100
X-Gm-Features: Aa3M54qoX6ytJruWtQR89rMYCyC1i_t3DgjZqQowipRcc7xpsm3JSxEWniqhJJ8
Message-ID: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
To: Aaron Tomlin <atomlin@atomlin.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, petr.pavlu@suse.com, 
	da.gomez@kernel.org, samitolvanen@google.com, peterz@infradead.org, 
	ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, 
	neelx@suse.com, da.anzani@gmail.com, sean@ashe.io, chjohnst@mail.com, 
	mproche@mail.com, nick.lane@mail.com, linux-arch@vger.kernel.org, 
	linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 3:45=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com> w=
rote:
>
> Since v11, this revision has also fixed CONFIG_RUST=3Dy build issues for
> built-in Rust modules (moving struct initcall_modname outside #ifndef
> MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowing
> non_upper_case_globals) as well as handling __modname_ symbols in

This is referring to issues introduced in the series themselves,
right? i.e. the new `initcall_modname` struct. If this is not correct,
then please use a separate Fixes patch.

I am also not sure I understand the "MODULE for bindgen" bit -- unless
I am missing something, it is simply that one shouldn't add the
entries to the sections if it is not a module, just like in `init.h`.
In other words, it is unrelated to `bindgen`.

Thanks!

Cheers,
Miguel
