Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508420;
	b=OFywqWIGScZA8j3p6F69vau1a870LBN3u8W1ylbvWmh+I3dBhg5OYwMA5XhqE+BAqtpU
	 nHs7PWG0qFwQCSAnUrfWZr16cIUCBHAJgreUEggwafTR+u6xnFdIRgvUF8HDQKihRnpIH
	 otuGM0fzTBnXVMpRTG8aXFJLaHFWsJqFqNPC5jMLdX5ExFu6UfvMxBSi0YaLC4PfCgi3S
	 7rKZ6jCE2De1nRFDWhggP/qDeGAr1suI2rd0U7nKQqd8jCuW60huzs2kaFFhTTImE8h2R
	 vK1eQJMvuylDOpMDbeOsDAgvbc7o98odoKO2xdyF/1BnbCorY4RbXJpgX7JHyetTOgA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508420;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MIME-Autoconverted;
	bh=bbF0B21p08QsWoOunMPoC3X8xwGluS7U3enxZzOzB6E=;
	b=fxfqW07xHFORDxaJWtkEXZAoe+S1q7Np+jnXo5P1Cq4lOemlKpJTNcy+BT4vyCOwjfFy
	 Z03Fd2LWW1xuyhHZ0jZMoUpHFhqUNVaRz8/3AzaftdN5IR4sxspClhYCyNkVRZ4fJJpQo
	 QUlnmHlCzMDzJuDVu0dHGKRKskokJWa3ZXgzfUeL5oTZujkbJmY8l0fE5wdLK9blRlDKm
	 Pb9v9KgPjeiEtbFdo9lvIJBEKCyBhfdwd7gXlHy1hgiJok8h3LVODX7ajRnY/hSaRQj76
	 hUfjrrmpfm31+oJzYidrPHKD6mGpgEiuJifmzo3RU7BD+BxF5MBER2kNTEh0cpXw9RQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=LSbY3od4;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=NkfEbKvH;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72EA2606A31F
	for <linux-arch@vger.kernel.org>; Sat,  5 Dec 2026 22:06:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72EA2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=LSbY3od4;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=NkfEbKvH
DKIM-Signature: a=rsa-sha256; b=LSbY3od4FxrHxzmPydMRwsHc2q08OSHOE/vLgEoQ495kQHiQDr18hTTfDXJWioJVSLXzFRpri46JoU9Ca51WzCRICkLjiXi7JWdxgoW3f5atcjkOw/UuUKIOQ6ycl7H8ve4z1XtQ4OtSeE4YCjQPA8PFe3LnbUgleab9N3NLgj2q5g/oI+xRnvzGshQNzQlDUP1R1hj0oWsu6FsM9veEHPGcUoCPcGQcCj4PTFuKpPUuTRKb5T76Zces0etNc8ptatXS7fZ/Mw3BfDXba9zk2Vwl/DKVBdZj8vxgM6mK4cZBsuFYI4kwvkSpsu36v91nl3tI/6c0gTE5YpxRvvtofg==; s=purelymail1; d=atomlin.com; v=1; bh=bbF0B21p08QsWoOunMPoC3X8xwGluS7U3enxZzOzB6E=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=NkfEbKvHR5zCe545a4d6KhL84rC0wwYN8RHxyM+8m+ttb0Ik+UsJCdtw0mB9d0+en/h+CZBj+Osl/Fr4M3elz6nmm/OtZoBYBLIcA2ur30MnNq5vFUmD/f0nrfQiqcU8lKmWB6Q+N6SKX3t8FrPEdJh4f6IjzyvDeX1BYyrY7cRMPndMLVIlZ1HfrlvpcgKAeBeBNlIWarAyJB5Il4GMAYJ4sAlMKc2+59/gU40vhfCNENWJr6KC5HQxZwc6HRKLdAcSzdQ5lbAVP4xRleSWkE3ZFk3VbJuPu6iQ/4nInpswdk+WHrahtjC0b5zagDODxsz+ocUnpBCKfGfzTII2Wg==; s=purelymail1; d=purelymail.com; v=1; bh=bbF0B21p08QsWoOunMPoC3X8xwGluS7U3enxZzOzB6E=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-arch@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1097824853;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 05 Dec 2026 22:06:26 +0000 (UTC)
Date: Sat, 5 Dec 2026 17:06:25 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>
Cc: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	peterz@infradead.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net, 
	akpm@linux-foundation.org, gregkh@linuxfoundation.org, mhiramat@kernel.org, neelx@suse.com, 
	da.anzani@gmail.com, sean@ashe.io, chjohnst@gmail.com, mproche@gmail.com, 
	nick.lane@gmail.com, linux-arch@vger.kernel.org, linux-modules@vger.kernel.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
Message-ID: <w5c4657xatem337iz7biehhedspr3kdatk4dm6vqhivrmcwa6g@fj44zbcgubb2>
References: <20261106164521.116168-1-atomlin@atomlin.com>
 <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
 <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable
In-Reply-To: <CANiq72mBXcRsO7eS8XugniQxH9cZcMDGD2iMFXgh81t5ErrABg@mail.gmail.com>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Sat, Dec 05, 2026 at 04:45:38PM +0100, Miguel Ojeda wrote:
> On Sat, Dec 5, 2026 at 4:42=E2=80=AFPM Miguel Ojeda
> <miguel.ojeda.sandonis@gmail.com> wrote:
> >
> > Thanks!
>=20
> I just got a few email bounces -- is the Cc up to date?


Hi Miguel,

Sorry about that. I have updated the Cc list accordingly.

> By the way, if you send a new version, please also take the chance to
> send it to all the people mentioned in the "RUST" list.

Will do.

Kind regards,
--=20
Aaron Tomlin
