Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797070520;
	b=rbGe+Wc75g8AIIk78XVQDdWJIEN3W1b6jMCHspKUWRdXzbd3oJeUMJ9pHg7lIjACJrdY
	 nUuNjP4VTSJtZhOHGy2m2CHwysPAqoCntSf4DgTq6/OTd6+uRMUYCAfPO2xLwx600uyUh
	 Ki/RxuXjf/DH2KSUzn5YUbm92ZIswjx9kT/CJyoLdnKOsOe8lnsRlAhgYg1sd6pd5OJ0P
	 uU1/E9JhSiFMH2AkxjkVrGf7KevfgU3slR/q05lpVths+gamkpg43o7KzGK5SC16/K+Nc
	 0N1hE66rABAkRRr9FaFJsnGW4T1WH5ZmwrNvNwPzqaKjRdz6a60vAxKBBXTuu/ul6ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797070520;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
	b=k9LKGArb6mxsSQkh/0MU/UXJ+wcACSMy3GGiYghwGwIwlMmJb/uUhV335YafunsLtCoe
	 SypLpZvYEP0ZuEHTdqcthsamETaOgcv4aqnr9JoBXPH15esLSFVbmFf7JCNbx/wh6NkSh
	 aKijnW1uDTm0m07gLLGd8KC2ALTguAJmyIbzAVeaE0rxmY5qO9h5h5UaTYkcBZSTXkyjW
	 xqqrve46cIUCddWAXN8asEwWKdMtLWsW78MUcvwhxrsV74WsXyiRLkdzKDJZhIrIwsCP9
	 aa6xFzWDgLTim3ivCUk7OU7dRapyi6lJnaFD0PdPporwX7vSpANR7i78FOKcqpPYeyQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.47
Received: from mail-ej1-f47.google.com (mail-ej1-f47.google.com [209.85.218.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBCC4606A32F
	for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 10:15:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBCC4606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ewcYUQgU
Received: by mail-ej1-f47.google.com with SMTP id a640c23a62f3a-c55e81a5ecbso119928866b.3
        for <linux-arch@vger.kernel.org>; Sat, 12 Dec 2026 02:15:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797070518; cv=none;
        d=google.com; s=arc-20260327;
        b=AuowCupl39soJ1sOYik8iWWxaLtJoVppbjtUtqds1V0+fRTE/MZ/+nQESTPUeMaAZh
         R0LeqwudZL9ZHhIyRHVCkieHyWQlIao/BG6bBrCM4O0Jeq+DEm/972CLMp7rOLG4FFMZ
         8PsyY5217pOO8GgLUn1IbNFSLTmk6RaJOfOBmD1PRXyoCs0iiuerzPWIAxqVZSW/z4KK
         IL5Q/JOhP7gp6h2tFFFJt4fMtqzqOGuRncLMv61ZxJ+0rsP5LFj5ris9Z11nJPhpJbJJ
         X1D251jcs8kL0Ou7x+7T6UQ5AdBbnujuEwpSNKaPverrdfpt18uCHorRMq4m10czqf5x
         O8kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        fh=O+guKqlEk4lRCX6PGC78NV1kPEiQq5barBFk52+N+ak=;
        b=ftA5qjNyRnaQ6noQv3RZredZ2bhZ87h8IC4p2F7rKNxOBEWiZc+47QeYbKkt5OdRgu
         AzL+PY1bOque7WpDmd+lHwBiuonYHgyayj1BU6/hmSYKKbDZzpT+kHis7vPYED83rqgI
         IbAlkQFUhymyTMBt27X8DrYM5lTo6BM5XvUi5XfADSrSidBq1gQ9LNd20BPgryzPXF11
         EsBI2mPhRqZ687aUK0t7k6TDienFKyXRMyc/0caSy/ZDbNM34XsTm2owvo1Yn4gSYErl
         HyyrtWj9eivurQUyyGPBNHv13imSERb0v6BAOzbtcG1kuykQghRwpXLfdCtsmLJREuKZ
         2DYw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797070518; x=1797675318; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=ewcYUQgUE5kkbhqVsphYEh7ggbFpMeICgAGH9O2d/eIDkqGVEJGuZ3p4LzqZ061m/K
         MjO7jnA4Gs9xC95wbYBlMIpr4oNEx9AXkbcAS3QFJRZ7qbJEO3TUpGvhA5XLfKVcgVPx
         HLMsj/c+EUdyYv/ktLIkXwGNaVN//jwNuXoSHcumj6xL2QDnzTJliGK0dYKLK9EVLptd
         r6WwDMAmFvpExSnwGmHwhqwxi8BJtXjsiX7nDo3CBlwTwNp1hjIRJWKhLEsoW4Z9FQCg
         dFetGUwxsgVZFrNO+pELZYbywnltv9NikN9EnAh6vGkIwKnevEDpfcmRTDGCvbu5WHaL
         EzMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797070518; x=1797675318;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=I4rbRmVZxZuj13E6LJvtqOFHeIiMfmE2TUYLqFEtiCg=;
        b=d8YpbeOcxebcB0A3GbKqy7LrM/DhnCCX/obmtwk8Xcgu+bGH7OlSuKQqLb/hcGtUI6
         izy0GMdVQOqUd8K0VfTtDb3+bu84WzjIDFHiMMicvQy/ZyxE+pFLbpMwlE1OoWKm3uJF
         q+PnDskXRM5lp8uHm4cusnYihMYXISMpew1ctCM4rDtRu5wh+llrfwjqrJ2XP7KYpS2c
         uzTURTF8+vPQiK5hK8NZZrdLGMKm+9c71QgypqKcHbAmkB84paw8oZHfFyjqKhVnxS/w
         N1QbXZm0/F0XHp/tFuFrlE2OlDftuZzAo9nM4uMhVI+iAcmo9GyhAF3ZjHZeYnWlcTNa
         dDZQ==
X-Forwarded-Encrypted: i=1; AL+hErFUnlQMTAKanF5UP/xwts2RBC10nBjJL7ZSikU5wLYR1m3qvx00Rl5xiAL1XesI+LD+IYglRLlaaYY7@vger.kernel.org
X-Gm-Message-State: AB4q+uEr6u/C45Y8ZeDHlRyK8bi1qk/Sg3sGchGrsv3X8mjHsTqxnKrd
	AV6ND51Ezcf7v0EUHDUqk3/k74/BJBsZHnS5ABizoJh5g1RqkHPH1y7qTOWLTMIiJXYFrphKVwc
	XaLFl0Dz8VbrXtFpH2P2Ng1r8uRu36+g=
X-Gm-Gg: AZFdTZdIeRyARZbkp9BHYfj+5aLqKU4YnsekuWbfWnI6oBU3zuxFb2S5SYcJV+0rq9R
	ZDlXax2g2k2U8vtJCJKC/s49jBvRxI5aXJBVK3VDYbpfo105Vs16zHyMDXOUH7j/Q8tjUsreCpY
	kMuvsYO1UYvDxxAhkHR2sY8dSclT0kbDJqY0gU5mKhNFkdZ8Jai27NImW0LOpcgg5tDHPD1AV8V
	3epHT6sOf7l+wqghauHNbZhdpUD75O4QQKBoPVPE5Qi3QvW5GQ5LpAJvRd/vUx5g3FyYPxrZq4c
	IFKChOv2QQyOf6xkx1GakKEyZKV5N7wf9Kst+V1h9IgnthGhUBnQdqmd/T9fL1sE9IxyKS25gOd
	urhV+ymjKbHiXuJvs74rsAOrpD7CJkLS1Hil54gN+vcyY0dy3CV3s+CFKA7V6xEEjXRl/oSXdwe
	J403OlEGm0RgbR+NQdb3iKLOo=
X-Received: by 2002:a17:907:c1e:b0:c52:5dca:6417 with SMTP id
 a640c23a62f3a-c55f397ef5cmr35550966b.23.1797070517763; Sat, 12 Dec 2026
 02:15:17 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261210-submit-serial-framed-tx-v1-v2-0-60c1edb6974d@gmail.com> <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
In-Reply-To: <20261210-submit-serial-framed-tx-v1-v2-1-60c1edb6974d@gmail.com>
From: Magnus Lindholm <linmag7@gmail.com>
Date: Sat, 12 Dec 2026 11:15:06 +0100
X-Gm-Features: Aa3M54ozgl9CsULpABh_o-zG2sLuxFCjpsdypqSfTOoIl-OsmUMFqT4V3BJLaMc
Message-ID: <CA+=Fv5R-OmUyHoUZbA9N8qGRTdgGDXr5OoqxPCGp1MR6ktMbMQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/8] uapi: serial: define framed transmit message ioctls
To: James Hilliard <james.hilliard1@gmail.com>
Cc: Arnd Bergmann <arnd@arndb.de>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Jiri Slaby <jirislaby@kernel.org>, =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>, 
	Andy Shevchenko <andriy.shevchenko@linux.intel.com>, 
	Richard Henderson <richard.henderson@linaro.org>, Matt Turner <mattst88@gmail.com>, 
	Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>, 
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>, Shrikanth Hegde <sshegde@linux.ibm.com>, 
	Yoshinori Sato <ysato@users.sourceforge.jp>, Rich Felker <dalias@libc.org>, 
	John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, "David S. Miller" <davem@davemloft.net>, 
	Andreas Larsson <andreas@gaisler.com>, Chris Zankel <chris@zankel.net>, 
	Max Filippov <jcmvbkbc@gmail.com>, Alexander Viro <viro@zeniv.linux.org.uk>, 
	Christian Brauner <brauner@kernel.org>, Jan Kara <jack@suse.cz>, Jens Axboe <axboe@kernel.dk>, 
	linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
	linux-serial@vger.kernel.org, linux-api@vger.kernel.org, 
	io-uring@vger.kernel.org, linux-alpha@vger.kernel.org, 
	linux-mips@vger.kernel.org, linux-parisc@vger.kernel.org, 
	linuxppc-dev@lists.ozlabs.org, linux-sh@vger.kernel.org, 
	sparclinux@vger.kernel.org, linux-fsdevel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi James,

On Thu, Dec 10, 2026 at 8:28=E2=80=AFPM James Hilliard
<james.hilliard1@gmail.com> wrote:
>
> Some serial protocols treat an idle interval as an in-band frame
> delimiter. Ordinary writes cannot express an atomic sequence of frames
> with delays measured from physical transmitter completion.
>
> Define ioctls for submitting ordered opaque transmit frames.
> Each transfer has a post-TEMT guard and an optional minimum duration from
> frame start to its completed boundary. A capability ioctl reports the
> supported frame and message limits. SERIAL_MSG_CAP_RS485 indicates that
> the driver can preserve the framed contract with standard Linux RS-485
> mode enabled.
>
> Use aligned 64-bit fields so native and compat tasks share one layout.
> Reserve flag and padding fields for compatible extensions.
>
> Signed-off-by: James Hilliard <james.hilliard1@gmail.com>
> ---
>  arch/alpha/include/uapi/asm/ioctls.h   |  2 ++
>  arch/mips/include/uapi/asm/ioctls.h    |  2 ++
>  arch/parisc/include/uapi/asm/ioctls.h  |  2 ++
>  arch/powerpc/include/uapi/asm/ioctls.h |  2 ++
>  arch/sh/include/uapi/asm/ioctls.h      |  2 ++
>  arch/sparc/include/uapi/asm/ioctls.h   |  2 ++
>  arch/xtensa/include/uapi/asm/ioctls.h  |  2 ++
>  include/uapi/asm-generic/ioctls.h      |  2 ++
>  include/uapi/linux/serial.h            | 42 ++++++++++++++++++++++++++++=
++++++
>  9 files changed, 58 insertions(+)
>
> diff --git a/arch/alpha/include/uapi/asm/ioctls.h b/arch/alpha/include/ua=
pi/asm/ioctls.h
> index a09d04b49cc6..cb2a003ddff0 100644
> --- a/arch/alpha/include/uapi/asm/ioctls.h
> +++ b/arch/alpha/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/mips/include/uapi/asm/ioctls.h b/arch/mips/include/uapi=
/asm/ioctls.h
> index 16aa8a766aec..9afdc1872f86 100644
> --- a/arch/mips/include/uapi/asm/ioctls.h
> +++ b/arch/mips/include/uapi/asm/ioctls.h
> @@ -95,6 +95,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T',Hi James,

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

For the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus 0x44, struct serial_ioc_message_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  /* I hope the range from 0x5480 on is free ... */
>  #define TIOCSCTTY      0x5480          /* become controlling tty */
> diff --git a/arch/parisc/include/uapi/asm/ioctls.h b/arch/parisc/include/=
uapi/asm/ioctls.h
> index 74b4027a4e80..7e6ec9049266 100644
> --- a/arch/parisc/include/uapi/asm/ioctls.h
> +++ b/arch/parisc/include/uapi/asm/ioctls.h
> @@ -64,6 +64,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450  /* these numbers need to be adjusted. */
>  #define FIOCLEX                0x5451
> diff --git a/arch/powerpc/include/uapi/asm/ioctls.h b/arch/powerpc/includ=
e/uapi/asm/ioctls.h
> index b5211e413829..063d65e17bf9 100644
> --- a/arch/powerpc/include/uapi/asm/ioctls.h
> +++ b/arch/powerpc/include/uapi/asm/ioctls.h
> @@ -104,6 +104,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  0x5453
>  #define TIOCSERGWILD   0x5454
> diff --git a/arch/sh/include/uapi/asm/ioctls.h b/arch/sh/include/uapi/asm=
/ioctls.h
> index 11866d4f60e1..483d634d739a 100644
> --- a/arch/sh/include/uapi/asm/ioctls.h
> +++ b/arch/sh/include/uapi/asm/ioctls.h
> @@ -97,6 +97,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83) /* 0x5453 */
>  #define TIOCSERGWILD   _IOR('T', 84,  int) /* 0x5454 */
> diff --git a/arch/sparc/include/uapi/asm/ioctls.h b/arch/sparc/include/ua=
pi/asm/ioctls.h
> index a8bbdf9877a4..ff84d0091f23 100644
> --- a/arch/sparc/include/uapi/asm/ioctls.h
> +++ b/arch/sparc/include/uapi/asm/ioctls.h
> @@ -29,6 +29,8 @@
>  #define TIOCSRS485     _IOWR('T', 0x42, struct serial_rs485)
>  #define TIOCGISO7816   _IOR('T', 0x43, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x44, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x45, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x46, struct serial_ioc_messag=
e)
>
>  /* Note that all the ioctls that are not available in Linux have a
>   * double underscore on the front to: a) avoid some programs to
> diff --git a/arch/xtensa/include/uapi/asm/ioctls.h b/arch/xtensa/include/=
uapi/asm/ioctls.h
> index 6d4a87296c95..f491ba1907eb 100644
> --- a/arch/xtensa/include/uapi/asm/ioctls.h
> +++ b/arch/xtensa/include/uapi/asm/ioctls.h
> @@ -109,6 +109,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define TIOCSERCONFIG  _IO('T', 83)
>  #define TIOCSERGWILD   _IOR('T', 84,  int)
> diff --git a/include/uapi/asm-generic/ioctls.h b/include/uapi/asm-generic=
/ioctls.h
> index cdc9f4ca8c27..0e665b5f7ff8 100644
> --- a/include/uapi/asm-generic/ioctls.h
> +++ b/include/uapi/asm-generic/ioctls.h
> @@ -81,6 +81,8 @@
>  #define TIOCGPTPEER    _IO('T', 0x41) /* Safely open the slave */
>  #define TIOCGISO7816   _IOR('T', 0x42, struct serial_iso7816)
>  #define TIOCSISO7816   _IOWR('T', 0x43, struct serial_iso7816)
> +#define TIOCGSERMSGCAPS        _IOR('T', 0x44, struct serial_ioc_message=
_caps)
> +#define TIOCSERWRITEMSG        _IOWR('T', 0x45, struct serial_ioc_messag=
e)
>
>  #define FIONCLEX       0x5450
>  #define FIOCLEX                0x5451
> diff --git a/include/uapi/linux/serial.h b/include/uapi/linux/serial.h
> index e6f61538fc28..309a91ea73c7 100644
> --- a/include/uapi/linux/serial.h
> +++ b/include/uapi/linux/serial.h
> @@ -187,4 +187,46 @@ struct serial_iso7816 {
>         __u32   reserved[5];
>  };
>
> +/*
> + * Serial framed transmit message interface.
> + *
> + * A transfer describes one complete, opaque frame.  Drivers advertising=
 this
> + * interface guarantee that the frame can be queued to hardware without =
an
> + * additional idle gap between its characters.  Timing values are in
> + * nanoseconds.
> + */
> +/* serial_ioc_message_caps.flags */
> +#define SERIAL_MSG_CAP_RS485   _BITUL(0)
> +
> +struct serial_ioc_transfer {
> +       __aligned_u64   tx_buf;
> +       __u32           len;
> +       __u32           flags;
> +       __aligned_u64   guard_ns;
> +       __aligned_u64   min_interval_ns;
> +       __aligned_u64   reserved[2];
> +};
> +
> +struct serial_ioc_message {
> +       __aligned_u64   flags;
> +       __aligned_u64   transfers;
> +       __u32           transfer_count;
> +       __u32           completed_transfers;
> +       __aligned_u64   completed_bytes;
> +       __aligned_u64   initial_guard_ns;
> +       __aligned_u64   timeout_ns;
> +       __aligned_u64   reserved[4];
> +};
> +
> +struct serial_ioc_message_caps {
> +       __aligned_u64   flags;
> +       __u32           max_transfers;
> +       __u32           max_frame_bytes;
> +       __aligned_u64   max_message_bytes;
> +       __aligned_u64   max_guard_ns;
> +       __aligned_u64   max_interval_ns;
> +       __aligned_u64   max_timeout_ns;
> +       __aligned_u64   reserved[3];
> +};
> +
>  #endif /* _UAPI_LINUX_SERIAL_H */
>
> --
> 2.53.0
>

The full v2 series built with Alpha defconfig and booted under QEMU.
A userspace test built against the exported headers from 1/8 checked
both ioctl encodings and the structure layouts. Both ioctls returned
EOPNOTSUPP on the emulated 16550A, as expected, and ordinary serial
output still worked afterward.

So, for the Alpha UAPI change,

Acked-by: Magnus Lindholm <linmag7@gmail.com>
Tested-by: Magnus Lindholm <linmag7@gmail.com>

Regards,
Magnus
