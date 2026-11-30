Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796041508;
	b=1GoQsdHKBeT5do708XUq81cJOJ/V8kxtxCuV6ENM9amNQ8SclAnteL2va1aySL52UhcK
	 KavRUye0i4lMsfsqz7ElnV2E1mNRGqreM16i3Smn95lTpo/UCgsgMlYSnUtTyFC74ryta
	 U8aLR/kc5WSHcUgHqbYy3LIA3CSOXprUinvNGKbxuZ+r+ksBQG29jztoJZg3GnHJkjQJs
	 jgkaqi9Hqh+fFFLEaKZd62NwkJcxq7YqxsMw4fyFs1K/MhIfAuLUP8BUEocU12/M/bWde
	 t8AOsXDuctptCD8DmrP8Cp1wnJfhcAfwOpEbp3x0cmQEbPltbbhVexEH7gOYZJoZUPg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796041508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:References:MIME-Version:In-Reply-To:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
	b=EGQXJeOkBEGnV0Nmx9yCbM8OahQLf/xNo9YFMKf1MP7A9MAYKciMXX3oCqm+F68zDBl+
	 Dgqu3cnfd+3E+CcN3IlgwlFAU/WhNGnS4sdLU36V1JWAns5yh0xzTX0BJAaIXF2xKeFlO
	 gZBcMykDDWPavEvAsiTa+LQ0+an7/eeCYGrOu0AN/0v7cKUJN51ss1NshTdBaNKitm6kH
	 4ngyuuOB3omtLfsrnYLzVkos1C/WtuZGMXnvwHH7OR0ICVzjmMfhUVuz/9QtszH/9AML0
	 II6R7nOx2CDlAWkGBCzNm5VeArp1j9PMfawc3T1eLDwyte9qj996JWQ01ulzjD464uA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=baylibre.com;
	spf=pass smtp.mailfrom=baylibre.com;
	dkim=pass header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzlWqmQF;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1BBD606A320
	for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 12:25:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1BBD606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=baylibre.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=baylibre.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=baylibre.com header.i=@baylibre.com header.a=rsa-sha256 header.s=google header.b=mzlWqmQF
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c4d21051042so702829266b.0
        for <linux-arch@vger.kernel.org>; Mon, 30 Nov 2026 04:25:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796041505; cv=none;
        d=google.com; s=arc-20260327;
        b=flt6SuIygG63PAR4lMoGpQU73ZLEv6e+P+rvW8FGop6812vvRSK60QWF1VPt7TffNX
         /w7tSN9vABjYn2nnkiM0AJOTPxEjKt/PEAQiynuxcnDS1WRqcqaB7S95jovah1luudlt
         u+K66onQuGGv3ZErl5vPusZEsgoLso9hVoF33YQ/iHiCxAn2Zcq4+Us2LK/XbEB2gqfI
         9XzGDJFGf0nDutgL4N4xcPDjrRNi4xKkaxQIwuUt1k+6iDlAki8RjrNe+e8+9LgrEDpF
         DytLFQq1G/tCm2+Z3sj+NrUs/UlXy0mZhtw6HGfXcVuSB74JfvoL1RU2VqmggieHRQ9P
         TRWQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:in-reply-to:mime-version:references
         :from:dkim-signature;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        fh=lIeRG8+qncDd40PZ8dkogFuAiO/u/Sa5thbJpXFZEbg=;
        b=GSMlFMWarQUK7NRW7d9n6dU/5Xm0gk7mG9AZYG9vav8kwcoFJYIlIrDM2dYDtAo0nO
         VdGeNyPscULwLrxIwx/XP0yNNaPiH0Z9s3oPHkkf3M3I3pXOLbKqd+xWJN9GAKDhxKzB
         k6JFYKgAnjBtqszqhjS1y1g2vLhf/8xXgSzorFea0eHXCI0b0QJsvf8PFd7ce1cWrpHj
         gjC4VmTi7mgxYssUIR2fLF3DJ5aSyv29PU1snoR/j+x2XdioIJ348CvwByOAWvD/FNEI
         h1V99IsZHgv4jAxU2GTrhlxanO4P1KCiCTHDCHHQntW+UYJriMhsldM2rtO0/TOytPXx
         PccQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=baylibre.com; s=google; t=1796041505; x=1796646305; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=mzlWqmQFkMa79/fxzRGBYxcwdf8Xkm2GCWuJF+kgHTPsDA2CTK+xvvN8eQw6wasSwQ
         L9aP1CnvJrCrPYcDirArd3l3UgtBbtvR72CPPk3dbSbHEq78kUM7bGGiduMmbWBHpmJO
         kiLZ/9GT2ktEegT/2PqjdB8iuFLP+S6cBhiv39dCLV2l5/2vwjtaCBz3sWk9ons00OiT
         wIizNdHGWgXKiDNwVWJC6xIkZ2gu9+ClcrqKjHWyxxBOspnLbPXMRyu4a3iX6Gwz2POW
         NzMrKTo8ZirQnAdHt5dx/b1GtTPilt6H/5fP2olfdWnrCPMViJPoUfospCQs4rkCsDLu
         Ok5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796041505; x=1796646305;
        h=content-type:cc:to:subject:message-id:date:in-reply-to:mime-version
         :references:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CT8VZx4JRH7EkSo2tCi8XGornEa7w00uWplGga8bAFM=;
        b=cswOnFtWVESWN16Rq6yl013x3y1P4JmmWQ2kL8XOoEFxxvsxm6LjCW3uQRL0/ur2MV
         Q3hK2diHegEeYVEZ1fSykiCHPvlximAZNJwOMxsVuYMQqsbMw1wsSNnEBhVe72cR3I/t
         uFx6Y/RI3A1iZkq9Gbpn3YW74etej53yUrtOUwx3UFJ1yvy3wdGdzliaclgjZiSmWPNC
         EBTQoKpel2MBLhAz65EMDIx3GoLKfo+opHy+Y3gOzQ+Su5Q+2qpPCfQK9UddF0voAoO8
         ra8NQk2eZxbdqFZ/BdJLhYc9G7yFGgWeiA/ZrVfvc6rRkz+1Kk6RZZR0lTzlGqOFxwki
         krpw==
X-Forwarded-Encrypted: i=1; AL+hErF/y10JwgVMuok/6BqrhtuS8dDJNDipqdMwDxgRV+JmMtK+rHedYwNKaH1vNpRZaOsJR/fKXuWXcw3I@vger.kernel.org
X-Gm-Message-State: APuU4Z+P41fu71wiTXHXRy9RiJDCdJW4ewcvweKfm9KawKNEQt/uBVuD
	35d3994p4OPPq8Na3bBuiPNPikeH4Am6W+c1QN9EablTr45Ev+HcNyd52cs6oqMMGzibGvvZi0p
	C0/bZoKR9PzflqTKmX23wAgNyL0iEyTxtxQ2G14IKgg==
X-Gm-Gg: AZFdTZdjudgBxYtqYDZ0Pl1xyna0KxGqHepk6dsJzqh/veEjs1FybhzTFUQsDcKjbZd
	mCKKt63EcBdaKsJT4XtpK1Gtd5WB/6CbdVrjdqLVJFRUlR0FsqaQdckj4006bbxuDFg0/Q7MViv
	z7++9zSsq8c+ORUZix9aEhiDiSQjMTwoUe1hsNuZJlQzTyKxy3SGUEu8leD9uSwA6wDqU5SEpG+
	NeYry8VyLJy8OdRVLfIbKhGTt1nY3kY79qmY0xDCb51Q2hNEU5422RfeOJQA0HK+btRmKvrgNcd
	K9LT/1GufNnyvlpvJm3gS6tXEtQO+3sweuylIKr9bh3vMDft0tb3fQYcA2UYuElBZHt6jbLPZas
	LgiUMta8gDxHFhhDjtvyKtFJy97gokyLz1g==
X-Received: by 2002:a17:907:7b85:b0:c51:86f0:ae2a with SMTP id
 a640c23a62f3a-c5186f0b021mr1714349566b.3.1796041505241; Mon, 30 Nov 2026
 04:25:05 -0800 (PST)
Received: from 180860089026 named unknown by gmailapi.google.com with
 HTTPREST; Mon, 30 Nov 2026 12:25:04 +0000
From: adureghello@baylibre.com
References: <20261123131101.639643-1-shingekinocore@gmail.com>
 <CALSJ-wBL_LXxmEYouPNbvCyEuG5ShtaZX4LgOpPam8HiVV2XNA@mail.gmail.com> <20261130121359.3686507-1-shingekinocore@gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
In-Reply-To: <20261130121359.3686507-1-shingekinocore@gmail.com>
Date: Mon, 30 Nov 2026 12:25:04 +0000
X-Gm-Features: Aa3M54rievFrCXNIWPALlob-Ypy37uudcP8x7dlVnHYN-OW5d7Cu4DjNXPKgJxQ
Message-ID: <CALSJ-wBsw8QqiOO5tLr0-4UbB2OE5FGzsPvp=rFwBE+gJ9kZ4Q@mail.gmail.com>
Subject: Re: [PATCH] m68k: coldfire: Use the builtin fls() and __fls() on
 ISA_A+ and ISA_C
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Greg Ungerer <gerg@linux-m68k.org>, Geert Uytterhoeven <geert@linux-m68k.org>, 
	linux-m68k@lists.linux-m68k.org, 
	Jean-Michel Hautbois <jeanmichel.hautbois@yoseli.org>, Yury Norov <yury.norov@gmail.com>, 
	Rasmus Villemoes <linux@rasmusvillemoes.dk>, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

YW,

forgot to add gcc info of the compiled kernel:

Using built-in specs.
COLLECT_GCC=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/m68k-linux-gcc
COLLECT_LTO_WRAPPER=/opt/toolchains/m68k/gcc-15.2.0-nolibc/m68k-linux/bin/../libexec/gcc/m68k-linux/15.2.0/lto-wrapper
Target: m68k-linux
Configured with: /home/arnd/git/gcc/configure --host=x86_64-linux-gnu
--build=aarch64-pc-linux-gnu --target=m68k-linux --enable-targets=all
--prefix=/home/arnd/cross/x86_64/gcc-15.2.0-nolibc/m68k-linux
--enable-languages=c --without-headers --disable-bootstrap
--disable-nls --disable-threads --disable-shared --disable-libmudflap
--disable-libssp --disable-libgomp --disable-decimal-float
--disable-libquadmath --disable-libatomic --disable-libcc1
--disable-libmpx --enable-checking=release
--with-static-standard-libraries --disable-plugin
Thread model: single
Supported LTO compression algorithms: zlib
gcc version 15.2.0 (GCC)


Regards,
angelo


On Mon, Nov 30, 2026 at 08:13:59PM +0800, Tzu-Ching Yang wrote:
> On Mon, 30 Nov 2026, Angelo Dureghello wrote:
> > it works on mcf54415/stanmrk2 board.
> >
> > Tested-by: Angelo Dureghello <adureghello@baylibre.com>
>
> Hi Angelo,
>
> Thank you for testing on ISA_C hardware.
>
> Best regards,
> Tzu-Ching
