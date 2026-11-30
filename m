Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796040857;
	b=oMV1smvLMSZvLLh40WUKsRUg5gyuBr4pm0zrG3dDcexpYjEnwNw1umW3CJAYThBR/ps5
	 flJiKB8mHmCzugd5BDfEwJys88kdHPVumCD8Go0HpSu21NOYjrdjxjqIbVZh+Lcm47iPD
	 RdbiCjfW9SPGbWoEoAzfue9KHN5CJP0wN6JcMZ8eQ7zDQLRATD8wbS6I3qaAsOKNoA+2a
	 AYpnWQLFNqAmrtdt9u9+DcadqLFMxOmcPUzQFe+gk3wYbrY9qxwRByGbrca7Rgk0JZNzq
	 SkMxsOaRXCal9sgOF0bSXg70T16I462ToJ6jPXOsj/iNVXm1hLw1YAsCPvIMJINJRTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796040857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
	b=QBeDsp+9nY2rmTp+5rGjpC2wpK+IoNwtvXV69yxcSNv0ORLr4Zagls2jJbEsMZea5lmE
	 KqwMo68BWpwvCAJkGSwJcOgnIPDGIMC06+m/1fxLLD4ZNDNKyahWrBSP9Mtw5MgOIPIvh
	 +FtZWjEaYcYzHqltrkObcFLJZMy0THmK2z63vGuQrvGvBHy3FdgUomqcmTkakfCrccSPX
	 fcXVbHJlTQ+M+J5CvvgSEIBw0dcWAUYPQb1QkjsiCtOoeVdd1haHLS9bmnUSmHTQJ996L
	 xnF3++ggD3JQ+WY3hcvS1zqrc0qVatA86iJKRpv4rxPF0dyOJH28DbV8515qgkgp8/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm8TrEIF;
	arc=none smtp.remote-ip=209.85.210.182
Received: from mail-pf1-f182.google.com (mail-pf1-f182.google.com [209.85.210.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94273606A325
	for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 12:14:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94273606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rm8TrEIF
Received: by mail-pf1-f182.google.com with SMTP id d2e1a72fcca58-8b4c8b51b58so6141236b3a.1
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 04:14:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796040856; x=1796645656; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=rm8TrEIF44/7WxIytEYWqbvfO9RNvnNL6VJ/zsQa1vq9ah7cGJZ1FA06mOxCCkL0EX
         mLxntucE2VUpyoDzmklFOEv3Nrc2oeosf9INrpg6qWckdEkeetYFzjiDx5piC7mkWAqH
         pFiDPc0FRkVliDT+M0LVtz3JDcNgSqvW8sTNTkXmJ6L4aA1bmGYoUpN2tNV61DzI4p53
         cBg9Dg3M4ZWqfQ73c/W4b7+34cbUyfULGhVYiRnGnGh3QuKtYRK26LknC8UO7VMzpKHU
         cCdhSVAH3DFLPyzkVFunPnx/S3UtbJdAfvFW53yBWJM8rWPDcF7EZ4M0sXzvbzzJk2ay
         p8Sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796040856; x=1796645656;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mDvZeiqqOJYzrS51nc8sVlHDvZLifx7LRZp6gaQ/e9Q=;
        b=E9KxoD3O+teo8NGU2rzYGFsi0RsvY1UmvIUp99IW/8n46mibEm51olOzffg3E6eglT
         Df65wYKfLP6KpdUg0TY6tgNkKtRyfGuk4GHoS9/YUYMm/CwxmiZYWxa19XSYAhETpQ2U
         /vkFtv2c4ajhYcxsUtr4r+DxJjWNGmtjlBK5EpYaq278juTzMn4lN+aPeYXdH3LSDwJa
         cvowuBMRgHo4l7PKqd3eKZriaZxz7fiGiyosfosZRqE/TC3Hxu/HolxV5fDl0NjetGQi
         DzWhAtkyrq5LRX70rISwiUMyI2i3bndNzGQb8oKoFmHen8Q59xeSqn1J/OWR3+P1G2/V
         magQ==
X-Forwarded-Encrypted: i=1; AL+hErE8bgDTCShjSpJPfijPMBXTT/CCsNxyK5C4ff8V3Y3f5xgcbnIumfbzBNPKmlFuX0mrAQddFWelSbpY@vger.kernel.org
X-Gm-Message-State: APuU4Z+ZXOVBdYWBGPlQ979tRIV7UBhw0Sp+ERWtwMQIaX7rgU8lf3Xw
	Efmjhwo8qcUtuDLrypUBt4VeHjrSS9Sw/uVTSVEyHxVkjbCFKdYdmgCE
X-Gm-Gg: AZFdTZeKQkCyEXNjhtGsRVc3FCfddnRYElXJijbn03VZoLI0zL+M/+VgJ5+hIi/NxZ6
	fCWIaUYDpaFifTZiDQeil4slBYH3NMEQSjwGOvlDZF2n2GihKBq4UN+WT3ihmRwpkMRABanPf6H
	gJN4jrRaL7+7MEboBbfjI3PH2RSjx5GIRIHd5+in68Tr0Emuthwa/J6AuyCayjCE0mx1ZSEe1Ym
	mbTWEvRCAE00tU6odLcxF++N3clCibgM4KmRD2uDFq6ELtV9CKUrY/510nM8bqSzBVK1yJ8wfoa
	AL/tHORg0xHfq6B7Yis/6DZySPUidwmPHIiu/qZ6rpt9FxSDONQudkjPglSXoZfSxAA969LQL52
	LP56VuNKVxok4U6bOSZSBQzE8OFR2DwS3kOmJTRwdUA9EMU7LYSh7+CTSn1aUkSnjXDCfk1u99K
	eebxmlqNvYDXqVgj0n6ea3NEiL7A2qIwUQNd+oS50j0UcKsczqSFITKnu4m8eUjw9Vl3AI1qgUg
	GXzUZk1K5+l76aCh87I9AbKTifKhulY5tqx3tVk+jHDyr+aKkBKX9b8mKAlFQJf2dehNWI5+VOt
	4hRMoETY6+Uu7drL9AH2sn6mucbrQ7ikvA==
X-Received: by 2002:aa7:8882:0:b0:89d:e6e2:b2a6 with SMTP id d2e1a72fcca58-8c87ce33acamr32962389b3a.45.1796040855975;
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
Received: from arm-a100.. ([140.112.28.118])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87344184fsm18062273b3a.35.2026.11.30.04.14.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 04:14:15 -0800 (PST)
From: Tzu-Ching Yang <shingekinocore@gmail.com>
To: Angelo Dureghello <adureghello@baylibre.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org,
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>,
	linux-arch@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on ISA_A+ and ISA_C
Date: Mon, 30 Nov 2026 20:13:59 +0800
Message-Id: <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
References: <20261123131101.639643-1-shingekinocore@gmail.com> <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com>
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

On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> it works on mcf54415/stanmrk2 board.
>
> Tested-by: Angelo Dureghello <adureghello@baylibre.com>

Hi Angelo,

Thank you for testing on ISA_C hardware.

Best regards,
Tzu-Ching
