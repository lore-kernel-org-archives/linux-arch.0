Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797503550;
	b=pGTzevqa86sSDIqjJmW9Ia/pCxTMl0ET5zqxOz9hZZLj2kyZSvTbZcaxu8uaZ3fa7Dwm
	 qiHcUmS/itjg+JAsmvpwp7wJA2xCCcuTmo/o4kxrajuAjs2ZKae9hRA0iKvV1nMxG5tp6
	 RJwBzdDO1vykScjMyystSwNdVJJjV36j9y2Vjpj66sXAhmT85+yIcAkH+S9efv+qSQChM
	 s6UNDlUlpYZp2/H/eL35ym26ZOoIBzxbjVehjsbh2lt6bpbjyQGiKKe+qgo9OyRYEKRM2
	 wgJsU4N1oW2n1y+jvLH3ME1zSHM+gluQtkZ7wFPnGr/r8G6bO/gDV3whAA8y9mtl5BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797503550;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
	b=1f9pKUR16ZnAbjTxgrxBg+xjDH+Y408NvqYwi7GAF+gj0P2/2snhtgMqZk7GstnLO47T
	 vJqVFelpGSPL/LLZRORUe8DZg+8V5hhMahn3boTdp2mLfRObU1lnblDoB5F/ID/B+SkmW
	 gEw1D4x1wKRJmwDC/LtOTxrzEGWUgqG/681LZoW50ud+100T0iRO8ceKSlHFNkZlh2JdA
	 eK30c9F79fx0v0jG8y/F5ul6qxlynzHzfhPHBqJpOvjJgat/HZF4Gx/k47+6KWRzQEtIr
	 Y3U0eWuBFCt/3nauAMY9k6iRfiR+dfgB4sUc/65ZP0GZHKeQgnye0r3aRlz0SDq5vwQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibdMsJS;
	arc=none smtp.remote-ip=209.85.210.173
Received: from mail-pf1-f173.google.com (mail-pf1-f173.google.com [209.85.210.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0E46D606A32F
	for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 10:32:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0E46D606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iibdMsJS
Received: by mail-pf1-f173.google.com with SMTP id d2e1a72fcca58-8c70c2ab5a2so280667b3a.3
        for <linux-arch@vger.kernel.org>; Thu, 17 Dec 2026 02:32:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797503549; x=1798108349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=iibdMsJS9qeVY7FC/WbQ2phj2d58tahsYgMg3PuzH+Qbx4MYn+xMUHadX125W/puVI
         L/N6GbLc7Omq+JccWADuOJWEDJsjYB2f814lwXOBa7238qHlKzXNRONscM9sQRejqBVp
         V8c/z3epSJCd6YGwmVTFtDiFNEbbuvN2IvLsKRMS1BqXUZ1GLhKg53zWguZaTkBoB8g7
         epP44VNy94rok0HzYiGR9TnDx0FWDVCQaPclHU4BqDDU6pO45Z8CSIf5A6DbsSAQoSb5
         uWLddy1WhqKNzdjK7bnnbbIPFNbcPYOfLUnRPdMf9qa43QtH3v8GpC+erhuqzoRoIeCr
         SEtg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797503549; x=1798108349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=h9dww8iGUqprqh5x7c+p7rYws4pP2QmLmkDRsVoRScc=;
        b=YeeR/eYWHw/4Zh+fBYwD1lOFPFHL96jvYWhlkNbckc6kDJJkBf9tUfNYM6OXOqU+QB
         J8kMLz72YaV+o02mXBtr9YFnYwdVXr7gCTDTXm01GKPVT0+ElkLW6E7rYBYSTOWRKiSm
         m654QxvOo6vZPSnc6kUkQYP+/0N86x295z0eYnJZcIPxDEXV+eO03DL8b9pZrsIlb8pk
         U2rIQYRD5Elkfqbau/nDSvQMADYFVLEspTxVhVjbk9H8wF/WHPEMCbuWqpiRInDSi/P0
         YDfShw0tKvX1R7VtHacoWLv3qnBVVT8WzACkw8gdrseggcDqk/X5iL76sk+jNekcxb5X
         n3jA==
X-Forwarded-Encrypted: i=1; AL+hErGXbjhqSi0eamLJD1ASE5R2xHKYjhExSNQAGHjPPkI+vzdDy4rHWlg2+MNWAIzcwHU20ZybuPcvhiNy@vger.kernel.org
X-Gm-Message-State: AB4q+uEQDQCwCz+rNTtwXxyjtBjWn8dmINiZiottE8V6YBaV86UTm24v
	HeRCwSVKwQdi5Marcw4o6omTqsY9U1c+d7iOVTW2jGPkIPb/ULbshImZNZZWF4F8WQI=
X-Gm-Gg: AZFdTZfzJPGvTmJt69/UoS0uvn6E5vmMt0lnFq9LS0diFNi1Gx6G/vXXE1JOVssjOqN
	QZHyjZ+IkqFQMPOaBkph5x5llQVyUdiaLs47+TEnFhW7SYLlhVXx5lGRmbw/Zl+bp+HQLk8oF+s
	xauYRaYgwLWQBp25y+zKhLe/U9A6S7jwGjUUFVRTc+ryd9Ku/e2Ipy8yWwBtJ/XDk75RB36yywO
	zpMKTpUlOIyZc5my5ibOvKBEEJKKL/eC9hs/Y48ArPlFthDRlcP1TDXUCNh3V81Xmcqj+OZ0lBf
	zksSEUQcLYFp3W/rSWz5CAPzlq9z0T5z0ktdEyw5Q/PsQO8VvJSLZZzM7hFZBacCgsZYsLkq4DP
	37xWz6itkBDhcqbbuC/hP0xTnlFx0cgAHpEvj+5T8/FKpaxJBqQbppOEMoOmnU3c7O+fG4Y6Sk9
	rUd/qntgN/OeaJjP1zk8TkUEAZVIdyZResdCLLwL8sjHUFQ1unwPGWErRrGYpKLMy1hxAiNOA7g
	TReNdSEHuPfwx1Qn5ZndKr6vVRPsz4WIcjkV5lEy7LMAQYXZIA351nOawMqKKbpH0HKT0Zzm5Ld
	yZepSmwS+1YxpwGHrB2zEQGD6sS63mmLxHSXsexpmEL/Z9QZRjTfAng=
X-Received: by 2002:a05:6a00:bc0b:b0:8a7:3c62:30f2 with SMTP id d2e1a72fcca58-8f210f10b97mr1104014b3a.36.1797503549313;
        Thu, 17 Dec 2026 02:32:29 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a597247sm7752061b3a.45.2026.12.17.02.32.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:32:28 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Yury Norov <ynorov@nvidia.com>
Cc: Daniel Palmer <daniel@0x0f.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>,
	linux-kernel@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	Richard Biener <rguenther@suse.de>,
	Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	Jeff Law <jeffreyalaw@gmail.com>,
	Kyrylo Tkachov <ktkachov@nvidia.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>,
	gcc@gcc.gnu.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Date: Thu, 17 Dec 2026 18:32:18 +0800
Message-Id: <20261217103218.2626381-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <ayLAE2gDYMPNG-i3@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com> <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com> <ayAqXTAhftCy0MPm@yury> <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com> <ayLAE2gDYMPNG-i3@yury>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Wed, 16 Dec 2026, Yury Norov wrote:
> Tzu-Ching, meanwhile, we can switch compile-time users to the builtin
> version, and switch runtime to the more efficient
>
> 	__asm__("bfffo %1{#0,#0},%0"
> 		: "=d" (cnt)
> 		: "dm" (x));
> 	return cnt ^ 31;

The builtin works with the xor too, and covers both cases in one line:

	return __builtin_clzl(x) ^ 31;

GCC 8 to 16 give the same find_bit.o as with your asm.

Please let me know if you agree, and I will send this as v2.

Thanks,
Tzu-Ching
