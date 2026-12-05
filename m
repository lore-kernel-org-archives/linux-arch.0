Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796508531;
	b=NWU2aIiIV0EeGA25tfpVa6nIbqkZfwZsF5x183A+ku0iTMeZxve3L7Y/87II3FDGAKfE
	 kf1T2FcQN8o9/Qv/8ZcbJ57SGk7NJJJhGQoCua4QaY1amlWlZXvnMGaNw9rJwbGxnlt0R
	 fKo4FTXu3vW6E2hJvEZtWRso2CINjLXu3jJnbKoel1dwHuhCBfW8+craYlTOmU2lFS6Yk
	 D+A3dj7xv7RwpNRnVJHodMYNVRXEI14ytPKGwwlGjmqj06Y+lH5i9kNknLRWYgIzFTTBn
	 SXErUtha3k7g1mHlGbhquzWxfOlAmu7bP6A7qKGdHgnE7xZb8m9iDLLC3DG8mHtRUBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796508531;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To:X-MIME-Autoconverted;
	bh=7DmA4C4NVEGommX4JB1KnEpeJ573nI4NriJWreJFpBc=;
	b=ETpHPaPGZgWCln3jIFIR6snrXROHLqIAod4WpoxOdOhJVHx6aLUNZSJHO0yl32Rxyu9g
	 rrJjVwTOIL9KVhgkVk0QWitB2rY0X8Sr+NGCO8gljW4qqtsNn8OF9ysoYyDy4Ob7/KLjX
	 9RfHpbw+yMPFPrQ40d42bWORRYz8SPPY/ClOC0Y7t32Q7swjUHPpyPaPKK9lFgZ0ZImS2
	 TPFhRw3Wx53/3Z0ZWKDe/NxF1C0yFA6YSZYdx6rzUdBR6OfvbvyhjfhAIlHkC/aJBjvh7
	 c5+Ce1DhtvfHmOU9tEfllPyPz1KpaRn1GT7+q6UgwhpZ56feYUMIT8H4qcJxE8H3O1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=SoXEO9BL;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=N9rEZc7W;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30FDA606A31F
	for <linux-arch@vger.kernel.org>; Sat,  5 Dec 2026 22:08:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 30FDA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=SoXEO9BL;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=N9rEZc7W
DKIM-Signature: a=rsa-sha256; b=SoXEO9BL7OtB067KNu7kV2dtZfGrlDqzdIG+aVJTeaa/XE4Lpl559eJ5m3CzTE/bYzqtb68RzTtGURvGZ8WGF63IH8x/RH9SWI+VD/agywwmUS9t5m9R0KsfMmDgrPk0Vmyv6n8z8U1Ng8QhnxtLSIcGXAbxJ4WJdDvRFTPuT7mklAbw9DIn6Iknm4oUto1AHdltaOsbDIoIB40shmm1MF1V1Z0cxq+ZKEaopztHfJ5g0hQlmzQtm2Tntk/XUuvz58fUDpYQax8asI9QiK3dR7hFcZfhfTMhYih19TReHKnmqzaxLgqjpI7HdgQP9Ebg9V85TwbC2fOQhqexaeO3nw==; s=purelymail1; d=atomlin.com; v=1; bh=7DmA4C4NVEGommX4JB1KnEpeJ573nI4NriJWreJFpBc=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=N9rEZc7W6BFbqODyBkYm/v0DgVDor7YgU07+s6Pw6oqiFYRjT5PScJ7InGttYAVJPEX/vn6QI/KUtVPAVFqPiyzgpMObW+fF4fnWU26OKZX4X4OSts+SejmcWglkBJUelqqnM44f/SymzeDW0Te5ixVX1vybC5wY56RVF179M/A6EWBMP3oHRR0WiXWmsbxAY6TToPZmnWnRZmpWY7/bV419kqouvBebMdJWZJ+pjdW7NVTH+K+rxkgbmuxsiHiTy4TMIcDZlix4etN7ECoimaepytcK7qHo38nP2Mt65o1tSHDToHyLyRL+FneS+qIO57k3ezwJ46Q7JtCSbrUuDA==; s=purelymail1; d=purelymail.com; v=1; bh=7DmA4C4NVEGommX4JB1KnEpeJ573nI4NriJWreJFpBc=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-arch@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id -1450677699;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 05 Dec 2026 22:08:18 +0000 (UTC)
Date: Sat, 5 Dec 2026 17:08:17 -0500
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
Message-ID: <4abdj7qez46t26dd3yghsnjvbaspiihgzlxeffulgf4o62ftyw@jbyj6nmnmmsw>
References: <20261106164521.116168-1-atomlin@atomlin.com>
 <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
 <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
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
In-Reply-To: <CANiq72k_fYQXEHT_dtTYz4P6ooA=6DTSbdqqrOeQQBeqA-tZvg@mail.gmail.com>
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail

On Sat, Dec 05, 2026 at 04:42:42PM +0100, Miguel Ojeda wrote:
> On Sat, Dec 5, 2026 at 3:45=E2=80=AFAM Aaron Tomlin <atomlin@atomlin.com>=
 wrote:
> >
> > Since v11, this revision has also fixed CONFIG_RUST=3Dy build issues fo=
r
> > built-in Rust modules (moving struct initcall_modname outside #ifndef
> > MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowi=
ng
> > non_upper_case_globals) as well as handling __modname_ symbols in
>=20
> This is referring to issues introduced in the series themselves,
> right? i.e. the new `initcall_modname` struct. If this is not correct,
> then please use a separate Fixes patch.
>=20
> I am also not sure I understand the "MODULE for bindgen" bit -- unless
> I am missing something, it is simply that one shouldn't add the
> entries to the sections if it is not a module, just like in `init.h`.
> In other words, it is unrelated to `bindgen`.
>=20
> Thanks!
>=20
> Cheers,
> Miguel

Hi Miguel,

Thank you for your prompt response.

Yes, all three items were fixes to earlier revisions of this series itself
for the new struct initcall_modname and .initcall.modnames support, not
pre-existing mainline issues.

On the bindgen point, in v11 [1], I had placed the struct initcall_modname
type definition itself inside the #ifndef MODULE block in
include/linux/init.h. Because cmd_bindgen in rust/Makefile unconditionally
passes -DMODULE when generating bindings_generated.rs, bindgen did not see
struct initcall_modname and therefore did not emit
bindings::initcall_modname.

Moving just the struct definition above #ifndef MODULE made the type
visible to bindgen, while the actual .initcall.modnames section entries
remain restricted to built-in modules (#ifndef MODULE in C and
#[cfg(not(MODULE))] in rust/macros/module.rs).

Please let me know if the Rust-specific changes in patch 2 look reasonable
to you.

[1]: https://lore.kernel.org/all/20260908203230.401020-3-atomlin@atomlin.co=
m/

Kind regards,
--=20
Aaron Tomlin
