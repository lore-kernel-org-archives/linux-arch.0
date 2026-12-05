Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796485552;
	b=G+EGF40UzmW4rfr7mShzpBfpPCl7G4UMsIsFFGD/aZFCx9kFrg+MF/B8KchgpcqslnnO
	 2TgR5BMka4Jc3Yex1sH511cMwI/+jk9VQrCq9AHCz2aEGRI6tpMZFasxg2EtT2UPpy8uA
	 FNQtLpwdDfuiSlFK+1eubRo6L/9GAlXvwkwUDOLlzENN34xKgX+FtJbAQmXhr1AMMpqKQ
	 yp08bXxVHuvUgGUMKJ1E3LCwZZfgYr0F7Y43/+AoSQH4ziao5aIdC88/WNcLSLkOzhOT5
	 p4GRJmImsWA9KEF0fDWI/TancsstoSQPu22dlAnL0BJAI+sB03DNGDMcrH77ma/gPuQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796485552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
	b=UMOQBTBUt4CSiK43t65NcvNVyOyOKLWIAPisY0Irp2k+9JD90q8XmboYpkx7jyUhKyRo
	 saewkVWbIhA7rAhtQV+FmpOAtyD88NAYu1k95KBMJT1AEN7e3aqtdQBpFFherbLOgINIJ
	 q+gL+4ptysVTiG9hgWCgk7mtr/VNu0cAmC5UdyzAaUpA5tLqtwFPnq/l3kvXyIHOqB1FM
	 ARugkrtM0Ft1V+LV8ISmSt/dHKh/SlJ5EQVFh6NLmss5UacM1ant21FyvxmMe1OUGYPtU
	 cKlYuQ/nbNokfcl22ctlCdBAmdggfrPQLUaObpsZur+MD1cnN+GBpc0Dr0NYp6ozgFA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.167.48
Received: from mail-lf1-f48.google.com (mail-lf1-f48.google.com [209.85.167.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 731A4606A330
	for <linux-arch@vger.kernel.org>; Sat,  5 Dec 2026 15:45:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 731A4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=hFjPCmpN
Received: by mail-lf1-f48.google.com with SMTP id 2adb3069b0e04-5c00c727a21so167653e87.1
        for <linux-arch@vger.kernel.org>; Sat, 05 Dec 2026 07:45:52 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796485551; cv=none;
        d=google.com; s=arc-20260327;
        b=cEe1fLFPUaDp0sr86cIytcdE5QmIn2AJjnCuG8jbhxly3TywxuxnWpg4B47r0gC2CX
         4/83Eospq6yfUH9zuOIcOLEkhEVbKKaGHJ84gVC15Bs8KeDjDI5TBGmmzNGJ1AzUGsQv
         VbrbU8C84cVmuOnifi5FzZDPcyFMt4zOd+J8S6+UEuF5XvpBnf7lGY6db/3Nm42Cajwf
         ZWxSXMiNIiDWhg92VBZMMlO1J4lRTtzt1p5JQSskXOUxwFJp8QAaP2VRpr+TvtQ/wCFg
         C1JYi2mspffSUFyyjgo61iSvaRtUsKHQ+eUnY2c3KWc+88JNjkmxlGytSM5bHQtrgHNV
         /uNA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        fh=NLI5DmXV6vGzgWG+iIkDVZOx+ViaLlozcSpg8UaqXos=;
        b=o7ZxpofPNilb29G7Fs/yR10qGmAad7j4shp5HSB0gbnRdbEHyjCp8Agf8Ds/I/MR59
         hWZ0lPi+FD5TaGm7I/aEN60sZEzrPAce+if34u9QM5EPRNuEBzy+ESjhyx0XJPdbJqO9
         2Lq5TeZMi1IkVHQhZmZ6gthI0kzzG9eLL9qbL84c1MXn0OK6n9OLCzO8rvYC/6RuBfe9
         MpA6GUUjSDt+KNjMAr5GTY/sFj756Q4STc9fOAiHXT5oEX0AquEdnnJoUlLfPMCpFkQa
         PhgAZ+/PHx1WQ5l2wBtd5W2gRfGbs6qBHMSnR7zv/ZjDNO6f1N3MixttjDpLEILMfeIy
         MmYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796485551; x=1797090351; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=hFjPCmpNn2sqaPfCdrSDOSvCmzXi43sUOCSUNML6MiF2RPS/VYbTz8xzIPJ9vYEYrc
         XTBQyTWGR47K2GF/rqC1gEJ0eQtggMpLD0910G1T6ayN3VrVaw31S4viehRJo2zINfMf
         x/OMljFb1i1Oi3upZB1Sc2D4NAKYfAtMVbhcWsweDxeHHbLyeErr/LuWOYkiVaM7Bavf
         PBM+IXLxckth1d/eMZHPoU7bytv13ehPoKpVIQUQN0dt+DdP6EJrQwBvkHvHbeXEKz/W
         dItVLmzvjwLupWzkDR7Xx1KfoESU/O6EiId3ruhjLvSKZnCGX8OBuzuUCSGyJ2YLnMpy
         5QjA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796485551; x=1797090351;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=8AdpZBjrTMGFXKffZuXODDxI1NZq6D9jxbHf8I3K8kw=;
        b=SZzahrGHtg/KzrB4n/NgZhwn8mnv87bBG+uLhj9PeXnZSON2ckQY05bxvEzsJvMOZB
         bK36WpjhgAF8H5SN/DQzmLMrHX7L82FuyvX1bdnqU3oNgICRuDZeJsXT1h0+OQ3iy2dR
         ZqNQQ/j00Y1Rz0Kki/44lpt2SmKYzIp7S18K7I27uWlikG29xX3bVDJBEDxfJidys/aq
         B4KrCwR2KI3AkufzIrWhElYaetaYe8elA4TgRufVFTU7dnTeQdGUyqkXtLpw3+QWNtbD
         jMi7No+8CPJJpKlHHekMvO1OBUZ+z3Yn6085PKw3fCP9B9ZswSJLI7mlrLmiQ/S0zQPa
         Yvng==
X-Forwarded-Encrypted: i=1; AL+hErH6gtyd4nm7ZdQ8H9zzBjrKlSQjERFPf0/vKZaMuu7nXGJymuUlzq3WYidn1h2MO4XqfgiKBER01O+V@vger.kernel.org
X-Gm-Message-State: AB4q+uF6k6zyjLB8YpqYs4BUFGCxKEkHV/wpUcBUHcTF5/vudrLuDEfl
	8KsgQr8+1LEhgfKv+UHb0SHPM7ZLFYJpIAvSz79XUnyx6N/rwJ/Jw66KsFQElDSbK5ne0+oHKsk
	A2Jggh4CIqYnjC/Wy1xoSNy3MR3PLIJQ=
X-Gm-Gg: AZFdTZcFREiSjaeQP1CjwFSU/fEy1+EUBbwMUWGFMg2pmsHM9XKqb8UCMiwA/A23JBJ
	imDDlFSMIEZiV4J4Va8gerL3GXLhS73O7QYcdrfJ92F9uAYq8glO4hU0wXgk4PY+vVEelkdl14I
	M5MUS4JjD19OVIpbYwY5PO6nnE87ZLRW+VS5ahJ3DUtaR8aewuZ8b1fWmQauNGa908PPfu/3+Am
	UhQMd19lW+b5tnWDdZp65j41qkvDJlDowKXAQBIWaQRTJqb7cO/SNI0Myx8l8U5HOggbxeEfhU4
	ZV2tni8ff0abjoSZqm62GXkst5uw6vDXC5btvhp+PiWwqou2+pG9EQitG48Lvz84pv+9q9oCarV
	xpXroRqUHUAgKxlNnO26Kyo+xukSIQbCQ6YT0V5ekijbevdD+n4ZTu1PSxT35Wm6W3K9RYrTYXw
	Zy6Upv9EHVF39O16OImQ14Ply9mKzG40XvYXxlfky40U1BV98BFCzll0LLw1Cff9fX71ZoCatlR
	2OB3J29DfQ0VXOpIaPi3A5VUifIjjcVGUpw2QFL2a+zUY9WjC3twDiAsdQobq0CtXzd2Q==
X-Received: by 2002:a05:6512:308e:b0:5bf:d00a:b6c0 with SMTP id
 2adb3069b0e04-5c38bad17d0mr866828e87.3.1796485550366; Sat, 05 Dec 2026
 07:45:50 -0800 (PST)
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
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
In-Reply-To: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
From: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Date: Sat, 5 Dec 2026 16:45:38 +0100
X-Gm-Features: Aa3M54pEHC2FeBraTh6G7vGppE3Qn2R3e9f7jbY2IlEJr7I9Gzs2FRfSiB2JE5k
Message-ID: <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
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

On Sat, Dec 5, 2026 at 4:42=E2=80=AFPM Miguel Ojeda
<miguel.ojeda.sandonis@gmail.com> wrote:
>
> Thanks!

I just got a few email bounces -- is the Cc up to date? By the way, if
you send a new version, please also take the chance to send it to all
the people mentioned in the "RUST" list.

Cheers,
Miguel
