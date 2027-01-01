Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798813981;
	b=25JGQ8PUqjHn4Ohh3GiNAQi+pWbTSVVOL2fmbxGdALx2N08XWAfm2NDUefaaqLtUNspS
	 CKCn1ewhnXAUDV5AYUo1JAXsaIw+WAzAz1N8KEXnW7NLKTEC+3kGWcpLEbi86o7bwW1kU
	 qftBgVuYVlPvVMvr2N2Qd43Eq0vHJ3lHEXOXPLnJaM6jAk4tkjyNqw38TwtPEGbSz/8CM
	 Pyoq4yoqqZQjrBC0weAFeStqBkYuSOc0zJmjAtqga9JhWAbK6fIKuEyzAHdCueXFxVc76
	 iV6jNmX/W1K3cYtCsIeQJtcLZJdDjB3bBIrA2CDoyrZqqmmu0KfwYJkfvdOzp8H3dXA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798813981;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
	b=W4P6F8fSWfaQiuVtzkIfGYxh0rPLK69PfP7LpdcYifogwd1idzUim3RgiVOIst1jHSsZ
	 /01VYLq0Xqe2e+6gMKMx0i4xwFW/V0/0uqFIoP9lzje6Dq/mUDX9ZAjJ0GMQ8XtMoAkkR
	 LuB/IowY7bN6oylVASEwWEYGm/q+T99MJPRUF1V4+B2caATnVlePSekvmvHH58Ts1E2q1
	 XNeJj/6Z2OCRFy3bdx7mHFXjA66piBlFpaDpFJjAe8AI3Yfx2zKbrNm6naKs0tfEgfxrC
	 5svqbuoOUSNTfpXhpnNdmU1gZ7q+9f4mTTYaBl4oXJ/vqxVw7RZEeAce0UEXSzGCTBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE2zDsdt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 83DA4606A684
	for <linux-arch@vger.kernel.org>; Fri,  1 Jan 2027 14:33:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 83DA4606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vE2zDsdt
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f77259413aso45503155ad.0
        for <linux-arch@vger.kernel.org>; Fri, 01 Jan 2027 06:33:01 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798813981; cv=none;
        d=google.com; s=arc-20260327;
        b=Wp/YgZxaHCNcMPjdAKJWa+spa75W8N62LLE2TZZHgiT3jU6+FRGBDGfqKxiX5EDTyE
         DPdmrDswY0yd7kASscoLZz7a7HKLnNHhphaPBhuXLLGL9JEWJBuneF1EQxKyr2d5ri9g
         xRlsXT2Qm9VonUo2FG/qkCmMSY5Mpq7JY64BZnt+bIpovYAUxY4SCj55qSJkMmEg9BmH
         0Ho842AtlejlvMlMECZHABbKwzKlD27WK5SQsJ/Fn9nODYKHmMIA7j7mfJBPrx3GnxI7
         Z/4rBbCU/kNcndK2CekoZkk+UfyUHSQuRaJAPu99fsYENfAWMuIqC6ovFlsypF0NQXHU
         Dk/Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        fh=cC0GQDISmyEjsmbchrP3Qadfo/sNhMhJOm/UfVd6X+A=;
        b=KKOP1OpuuaQQVzATpv7ePum3JV7SI9GEwwHXiT5cYRrx6kPT4YPqqaubPXCXWJtD+y
         bH2pNqVxXWf2DhG6bYtvIuHzMeknLLVBUTimyylXyJn/d/oOL0T/TqkSJ31kQ/N1AMVf
         hb1gb+rUBBFdvc5JysytdVqi6MLLY8q5JQnAxyerqhHuhoSNhgQ7RQVMpoyQSOY7rUfQ
         EA5/FUYkvZ18G/W+MVEwIp03E5jU0oda+3qnoCwkknoSqzSEFwwgsBoX+6rvjvqtaDP7
         961dlmTngDcKaUpgjm+a6cYUcEZ6XCqU3mie1V5o7E0a5jY5UcpkT8VeJILmZG0kT/m0
         rO/g==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798813981; x=1799418781; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        b=vE2zDsdtJocTJYiuU3InLbTugSOU/vntB/brck93SgIqvl4BJnmDAGx3+zf7JX3PRt
         wE/WP7zMRjuZs1lNPrN9O+9UKfgSuZmZeyLIa4yqcKsbY+bwjoL5An+nRLCcDgdMI1f8
         vbJIBygIZ4ZrQLtOCbvNiLvBehTimUCwTpjzba6FzZKinxSGhmhlVMaY2e9Ll4c556AT
         HfmJw4/oq0bh6OlwhrNdRRhCQbiifFz8AuLpoEAaLDtHu3/roIO0j+zpF6GFKgYDvYj5
         UdjHumDuR9tLfJHuyOtYkoZiOeHuqm7+81U60dwTeDHexN7Ox9RDxzZQuLXvaljtnvDh
         3AWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798813981; x=1799418781;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ld/7/1DQbmmDeWYkjraYl3FteIWJ5m5rwY/M+5K6G+I=;
        b=GnpwhL22UFPsxopQEhLpl9plwxI77V4R1fGtWD/Pn5o/j7T0cfpmWiLtHbjggKxABT
         KpP8f4UHX0UZJP905SI6rv8XBbL3RZmVS7Y11EhPVgiG8EW0b6z9DWmJB3xgZ65r0uFr
         pC57rupFH0x5op8ECu0N6LkYqQQ+FYCFWQDO76bmSlfyr22K0XzF1iwgv8M9op0+HoAs
         ZRWSeWpmnpv6MRkDUZJUjSIojZMGM6JNT0BzfoIdobfQrZYrgV/NrEnHaqkdVFUhqTME
         dHSSTyLXr3jTwVzEQFohipVlOD9Smr5eYr/56bPCr3XmlaOGZdkK74Ei62V8C6N7NYfV
         Ud1g==
X-Gm-Message-State: AB4q+uH4JogsA9rhARm2s7S4nnDJgl0le7K1pnVrdLFHpYsxMgIIqHRX
	13OYqJSCB0PLWQvIfV/SFpzBC6eYE7sQmp5QWGNzIZaLRxFF5xFQRG9dG8MDCYZYwUORN9LXk1l
	N0djAI8Dw1lz4G3IIwLhZS1sRsBOTkP50EA==
X-Gm-Gg: AZFdTZe8D6hbBrpCA/3Ne+BF7nv9vIviwmUAdbOTixjwvvxfleQOj07c/6FvrcVvrK1
	1yjOJmMSroyL7H8q6M1DVgZtWSC2+mDno25/z4aJhnTvyvcrqDROg+ipKeUzfyEQSe0mIq2yXa3
	TE8pDNibXlYR9N/KN/VEs9FWVk+XdU6YQ2PpoIRWS38khPELV9jyxanbQpaoTH1bF2AJWSHv/DL
	2o1SNtAhOEUDw3YoAnTEVd9bOGQfGJoUken/g99E9Tvb6TbCZBgf+95B0+Wmg9vz0CZ+HmyWaXh
	WmMoxjsx8KK00r8jxJCWqlbf+p6yxHR9jZ28Mc8SOD2AF8GIqjoxVRnHZgBGYIjOQVDPUs9OG5A
	qv161maxg0B9CvkeGfRyQbxazCAlKAVPGQILVEZyZn1VaRtlyoD5uXszkNpye8scwUCHbre62fX
	7xvfWlsu7nX9+AK3o=
X-Received: by 2002:a17:903:26cd:b0:2f8:8b37:5198 with SMTP id
 d9443c01a7336-2f88b375202mr56647255ad.58.1798813980768; Fri, 01 Jan 2027
 06:33:00 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 1 Jan 2027 16:33:00 +0200
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: =?UTF-8?B?RGVuaXogR8O2emVu?= <denizgozen61@gmail.com>
Date: Fri, 1 Jan 2027 16:33:00 +0200
X-Gm-Features: Aa3M54qstzevjPkWIWwqTBq6L48mtL5lm4DYTOk6KGnQGxcZGLtxXUu7k127UiA
Message-ID: <CACtQf+5fRz3d7z4PBchPpT79jga0OAi4EXhcjGnr1r_yHG_8Tw@mail.gmail.com>
Subject: [RFC] arch/k3: Experimental Linux port to a 27-trit balanced ternary architecture
To: linux-kernel@vger.kernel.org
Cc: linux-arch@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

I am working on K-THREE, an experimental balanced ternary instruction
set architecture and toolchain, and exploring what would be required
to support such an architecture in Linux.

The project uses a 27-trit architecture and an experimental T27 ABI,
with its own compiler, assembler, linker and virtual machine. Work is
underway on an experimental port based on Linux 6.18.67.

The port is incomplete. In particular, compiler compatibility, object
format and relocation handling, and kernel integration remain areas of
active development. Separately, the project's experimental KNet
networking implementation has demonstrated IPv4 ICMP loopback
request/reply handling. This should not be interpreted as validation
of the full Linux networking stack or a complete Linux boot.

I would appreciate architectural feedback on the following:

- Which Linux architecture and ABI assumptions would present the most
fundamental obstacles to supporting a non-binary target?
- How should an experimental port approach byte representation,
addressing, atomic operations and memory ordering?
- What minimum technical milestones and documentation would make a
future RFC patch series useful to architecture maintainers?

This is an early research discussion, not a request for mainline
inclusion. No patch series is being submitted at this stage.

Project repository: https://github.com/fromkern/k-three

Thank you for your time and feedback.

Regards,
Deniz Gozen
