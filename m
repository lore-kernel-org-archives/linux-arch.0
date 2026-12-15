Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797295258;
	b=rjpQrPBdBXHn2eq1WvYIhVu4PnSdkao75hRUBE7+ICOLaneiJ78cl/z1XFKPUlkYRN5z
	 mjO1icV/LcHnFgV7S7nm5Y+LvmNKZXj0XnMI2HhntkN/wyG1Nyyu+rjkNKFShJ8EaGCYJ
	 OdCNYPtb2RPehG8mtwjoGHGSNI4syJzMHy1yT0Uoc6HftgtYMsKk0GkzYGRqFlGRTehYQ
	 dBP0O57hosgpA2ReFQnkqaIjnB4NCuCxl2Eq4XPJ+RneXy769237SZbL5j8psV5DhAf4c
	 UzXeVCikH+6nYdMVmB9OsoHubmwMxtGVGoSm/aqsEwEr+B5kEUeBkGJ42tFzgqLe2pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797295258;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	b=qUDwGGCKSTjCoRdTHidnobf9VC7KlFd7RNmyAz/5xV5H/HeSeemawiEYjhDrMEM6rQ/S
	 5DDYBf6DZtDpDeah8Z0tTGHB7SDJCwsmVcoqf8c7jh6Xuc8uguNSA/WKn0JprZvzGosB1
	 QX58CMWRRoNEGkc0sAg5PDghpsFJWBpfH9hK9lBheHM8SCj8x1p0T/Xh7VSZYroyA/p20
	 YDGXim44AxDYbbYyrD8oNEQkXm0E7oP6jhOC71CEkfN/fF5rSMY84XNw534CsqtaAHgZO
	 OoG7ivaKazC0VT4iQkFZV13H+Hc4sVRc17zMxbfEiEZemjiT4yqM6Te57sARRkVbSbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51409606A334
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mMcGMzR2
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0DF531F01568
	for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 00:40:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797295258;
	bh=WqOdyocQjKh9fDMO9nA781EbXTEH/YfBlU2+vCMuZqs=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=mMcGMzR2JI9051xJoaW5MnXBVidqN3EiuNmWkKok7aIxJYDMNg9ygGqLInH+09zH8
	 Jw8JkrCuoB8s7edX4z3RlZBKWRkJ65z0UrMQVlKSVbmfy/F5kd8F9CODCsd0v3xeF8
	 Fv3Cc3x0l3sH3lskrS49VnxYfsDUi08UeYB91b0557OECzFCxk5O1irD7WZSM3dU8E
	 vL7vfWbuBBbh1zcZ+Xw/Je4YwUnMPl7iXil6mgZGeowCbzXzwwHdBKoBmeSkaohuIR
	 y64sTsTx4s5GDbkuSH2k5L6gT+GoOhdeXVVOAIU1kWKCRMkPcVqnEEArvqS8h1K7J6
	 2XD8pH77Zkf1Q==
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94965745d92so19824685a.2
        for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 16:40:58 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErFfBXTwopGXy6LvCR0S7bvcWQv4BS0NfnVAjuzX6RKkeK/KgQMw2lUPHOXUFZTTdoIojXgQy8lSERjk@vger.kernel.org
X-Gm-Message-State: APuU4Z/PW62lq23/UjRUVadk5efPieF1zz8MDhj5fXqxwtqkXYrEsWeO
	UQkavnuRwgczz3/gAvzzXmdZg7XyNrQd4jFtFNBuaTLmkKw3/pOmZ1hfFmfKRXCbFlyapb1PZZl
	hAEzKcBPeiGF6EYGg0bmBCfgJcEaX0T8=
X-Received: by 2002:a05:620a:44d4:b0:949:bcc0:d05c with SMTP id
 af79cd13be357-94caea9f512mr105055085a.51.1797295257144; Mon, 14 Dec 2026
 16:40:57 -0800 (PST)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261208212023.2149318-1-song@kernel.org> <CAPhsuW6FLmAtYBzUWWJ71UeqPR1wn4jHF88cUOvPisU++74GzA@mail.gmail.com>
 <CAPhsuW6G_AH7ShP5Q+M9p=-9vHAU0pTSkVOM4rv02sXVbDo8uQ@mail.gmail.com> <20261214152708.56270e66@gandalf.local.home>
In-Reply-To: <20261214152708.56270e66@gandalf.local.home>
From: Song Liu <song@kernel.org>
Date: Mon, 14 Dec 2026 16:40:45 -0800
X-Gmail-Original-Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
X-Gm-Features: Aa3M54rbNiZCEQQQaUMllq_CYC6ksXeJZkoH3G58Izpif5TFpS3kc3YktOCgX3I
Message-ID: <CAPhsuW7txohrcxJchv4SR6Kioy=s13=4XBi37+9e3Jnsnif2Ag@mail.gmail.com>
Subject: Re: [PATCH v4 00/31] Move notrace from inline to __always_inline
To: Steven Rostedt <rostedt@goodmis.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	linux-arch@vger.kernel.org, live-patching@vger.kernel.org, 
	mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org, 
	ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com, 
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
	Dave Hansen <dave.hansen@linux.intel.com>, "H. Peter Anvin" <hpa@zytor.com>, x86@kernel.org, 
	Juergen Gross <jgross@suse.com>, Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
	Andrii Nakryiko <andrii@kernel.org>, bpf@vger.kernel.org, 
	"Paul E. McKenney" <paulmck@kernel.org>, Frederic Weisbecker <frederic@kernel.org>, rcu@vger.kernel.org, 
	Tejun Heo <tj@kernel.org>, Dennis Zhou <dennis@kernel.org>, Will Deacon <will@kernel.org>, 
	Boqun Feng <boqun@kernel.org>, Catalin Marinas <catalin.marinas@arm.com>, 
	linux-arm-kernel@lists.infradead.org, 
	Madhavan Srinivasan <maddy@linux.ibm.com>, Michael Ellerman <mpe@ellerman.id.au>, 
	Nicholas Piggin <npiggin@gmail.com>, Christophe Leroy <chleroy@kernel.org>, linuxppc-dev@lists.ozlabs.org, 
	Huacai Chen <chenhuacai@kernel.org>, WANG Xuerui <kernel@xen0n.name>, loongarch@lists.linux.dev, 
	Russell King <linux@armlinux.org.uk>, Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
	linux-mips@vger.kernel.org, Yoshinori Sato <ysato@users.sourceforge.jp>, 
	Rich Felker <dalias@libc.org>, John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, linux-sh@vger.kernel.org, 
	Arnd Bergmann <arnd@arndb.de>, Guo Ren <guoren@kernel.org>, linux-csky@vger.kernel.org, 
	Michal Simek <monstr@monstr.eu>, 
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>, Helge Deller <deller@gmx.de>, 
	linux-parisc@vger.kernel.org, Paul Walmsley <pjw@kernel.org>, 
	Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
	Alexandre Ghiti <alex@ghiti.fr>, linux-riscv@lists.infradead.org, 
	Chris Zankel <chris@zankel.net>, Max Filippov <jcmvbkbc@gmail.com>, 
	David Hildenbrand <david@kernel.org>, linux-mm@kvack.org, Marc Zyngier <maz@kernel.org>, 
	Anup Patel <anup@brainfault.org>, linux-pm@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 12:27=E2=80=AFPM Steven Rostedt <rostedt@goodmis.or=
g> wrote:
>
> On Mon, 14 Dec 2026 10:48:15 -0800
> Song Liu <song@kernel.org> wrote:
>
> > On Wed, Dec 9, 2026 at 11:24=E2=80=AFAM Song Liu <song@kernel.org> wrot=
e:
> > >
> > > Hi Masami,
> > >
> > > Could you please review this version?
> > >
> > > Hi Steven,
> > >
> > > How should we proceed from here? We are already at 7.4-rc6. Shall
> > > we add this to linux-next soon?
> >
> > Hi Steven and Masami,
> >
> > Could you please share your thoughts on the plan for this work? If we
> > decide to delay the set, maybe we should land some of these
> > s/inline/__always_inline/ changes soon?
>
> I would rather have each of the subsystem maintainers pull in their own
> changes. I could take the ftrace ones now too.
>
> If they do not and they have no objection, I could get this ready for aft=
er
> the merge window and make a release shortly after -rc1 or -rc2 comes out.
> Then we can give the maintainers the rest of the release cycle to complai=
n
> about it.

Sounds good. Let's try to land some changes via subsystem trees.

Thanks,
Song
