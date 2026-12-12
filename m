Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797108119;
	b=kFCtSwTEh0Nf2yUx4I2gYj/ie5zIgCN24colkqnue34sji3AZmG+ilMHQZHrmwzgFMSu
	 T13iuKO9jfuh5z7YlKP+krbdg7dMcKXVjPlP4+JbBG9MZE1d4FKFroa25yuRsYAxEmF38
	 f3qfJkMEagFV/8tQCtQtxJYyE71Zqbh3ACOerGXmHnCPnQYwdUEJJMrap/I0YVWPw08eV
	 Anff5eW8Sq30Vm7wTCTfaBrVpTUtHRoDqJVxe43LGWrSm7q/Y7MUCqhRdRCmLEILI834m
	 7aQpNkoMvCuJ+3eGhuSTysLxTg/mURYNDWyzmOtnkrffqO+VyPW9HPoP/tvUzIblmqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797108119;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 Mail-Followup-To:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=qYQNKWVsxmE5gylBcCx51kfb3lMdg8Vpk4e4kMHyvfE=;
	b=iirl/HkiJjx1xqDkcqkUbxYEYzpR8l8eUIAP47vMhGOFeh3I2R4t3SgIbO0QgBd8BUE6
	 Y7DA5srA0UMo38nnn7fF+tkveAUEA3X9nSeAmBSruyyRh1OJKRdkwYxM6GwsFcJjbLLyU
	 AKyg25+yYyTzHXnS+e96VPARu22I3CmQxEcHS85OzsWVqdGGAENdm/FwRKDrWBA7S+lrB
	 sM6PGJZfhSlHAPsO2tM+tDmASULcg4zCqZe00qmynZWWfo9YG/K1rObUijGs7CoV1vcs3
	 /bbcRoQOLTSwGhZ28slgysltzgJwxRNE/uzrJ9UboXegwHMD+HidT50MNyzlzfh2MqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1paWQwh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with UTF8SMTPS id 14218606A31A;
	Sat, 12 Dec 2026 20:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=k1paWQwh
Received: by smtp.kernel.org (Postfix) with UTF8SMTPSA id 15E671F01562;
	Sat, 12 Dec 2026 20:41:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797108118;
	bh=qYQNKWVsxmE5gylBcCx51kfb3lMdg8Vpk4e4kMHyvfE=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=k1paWQwhlUWNjhmcoxEgspGb7K6ydRyRCp/8+p5XmBgJUjiByIpW77WOZRBTXvAu9
	 9DwQ9XwoXz1kDPgD+xq9+FYLabnHISV3pQYo0Ys/RgzXbRY22VMMGatIMJeJxc/9aS
	 GPNZWMHJVv7+Qk3yiudhdczNH8n/4GdGTtDXCGkXgdfjP8MDTEmHzkev/oedwV0idp
	 ZhGudbMj7SlmPhCYS3Lfh2EzL30s2YbPGTvzpHdSiu/ZqLq686gEzUVEP1QGY6OjPR
	 +6omRtlrZUX/rEFwvjbe1eMwgj7cK+d5UsJbL8Q9ZQwGkXag4EaKDrIO0F5Ck7vPCC
	 guWefd991fm7g==
Date: Sat, 12 Dec 2026 21:41:21 +0100
From: Nicolas Schier <nsc@kernel.org>
To: Stephen Brennan <stephen.s.brennan@oracle.com>
Cc: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org,
	Aaron Tomlin <atomlin@atomlin.com>,
	Alan Maguire <almagui@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Daniel Gomez <da.gomez@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
Message-ID: <ax2xcUEG8504_-T1@levanger>
Mail-Followup-To: Nicolas Schier <nsc@kernel.org>,
	Stephen Brennan <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org,
	linux-arch@vger.kernel.org, linux-kbuild@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
	linux-modules@vger.kernel.org, Aaron Tomlin <atomlin@atomlin.com>,
	Alan Maguire <almagui@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrew Morton <akpm@linux-foundation.org>,
	Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Daniel Gomez <da.gomez@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Nathan Chancellor <nathan@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; micalg=pgp-sha512;
	protocol="application/pgp-signature"; boundary="jhL2h6T8ts/zYF9n"
Content-Disposition: inline
In-Reply-To: <20261211184657.924216-1-stephen.s.brennan@oracle.com>


--jhL2h6T8ts/zYF9n
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
Content-Transfer-Encoding: quoted-printable

On Fri, Dec 11, 2026 at 10:46:55AM -0800, Stephen Brennan wrote:
> The ".inline" BTF may soon contain more data than just inline function
> call sites. To reflect this, adjust the component naming to use "extra"
> rather than "inline". This means:
>=20
>  * The ELF section becomes .BTF.extra
>  * The kernel module name becomes btf_vmlinux_extra
>  * The sysfs file suffix becomes .extra
>  * The Kconfig becomes CONFIG_DEBUG_INFO_BTF_EXTRA
>=20
> In addition to these global renames, adjust local variable names and
> comments to refer to "extra" BTF rather than "inline" where appropriate.
> There are no intended changes to the BTF itself. This is just a rename.
>=20
> Note that the config name is changed without a transitional step to
> migrate old configurations. Users who built a config on the old
> BTF_INLINE name will need to update it.
>=20
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
> ---
>=20
> Hi Alexei, Andri, Alan,
>=20
> Although the discussion on the BTF global variable approach [1] is
> ongoing, it seems like there is concensus that .BTF.inline should have a
> more broad name like ".BTF.extras", and that this should happen soon --
> before tools begin consuming it. This patch does that rename.
>=20

[...]
> diff --git a/.gitignore b/.gitignore
> index f3efefe2db77a..0f76aae80596e 100644
> --- a/.gitignore
> +++ b/.gitignore
> @@ -73,7 +73,7 @@ modules.order
>  /vmlinux.symvers
>  /vmlinux.thinlto-index
>  /vmlinux.unstripped
> -/vmlinux.BTF.inline
> +/vmlinux.BTF.extra
>  /vmlinux-gdb.py
>  /vmlinuz
>  /System.map
> diff --git a/Makefile b/Makefile
> index f60562fdd64b3..50653a3655bd9 100644
> --- a/Makefile
> +++ b/Makefile
> @@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
>  CLEAN_FILES +=3D vmlinux.symvers modules-only.symvers \
>  	       modules.builtin modules.builtin.modinfo modules.nsdeps \
>  	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
> -	       vmlinux.BTF.inline \
> +	       vmlinux.BTF.extra \

iff this renaming will take place after v7.4, please keep the old entry
in .gitignore and add a line for vmlinux.BTF.inline to
scripts/remove-stale-files.

Thanks.

--=20
Nicolas

--jhL2h6T8ts/zYF9n
Content-Type: application/pgp-signature; name="signature.asc"

-----BEGIN PGP SIGNATURE-----

iQIzBAABCgAdFiEEh0E3p4c3JKeBvsLGB1IKcBYmEmkFAmsdsWAACgkQB1IKcBYm
EmkfPxAAgXNysjxipsi9/r3jbMkfREwbOm01rd+gmF2WW6oAlCOiWtd0Njo3VykA
eWgkVLR1lgyHijleh1C7hdM2Bj/az0FAVrObU9GNBPZaPZKh1nV/4LPSOhLhYRvT
TWDABw9DsMWI2VlMxDH9D9Ry+L/DKpvZMdjhF5XxWhFmAJu2LdOYIRkGdL7Ldsaw
056oTHruY4Kqt3ZZnVYCA6+OQdSPSezWZ2/qljJ8S9//hdxHFodkTB7A42nCaiNw
PlFR03R1HYrpDuY0MhEeyMF3aYg9iziSIgVs8dNAnUnBamo1CZGXyPascNFfoe+U
LO8q+oUT0v+GEvVzzI8CG+OQDQMOpV/A0DWV7KlGef/yYV7smPrB8jL3lTo7CQVl
7UrpHtJi4pJJzsdsmW688Zj/DHtRsHvMa3NXTfIi2bUfLvuyD8T3gmMkugjDi3nP
wcnu+hGXpEpdcjDBuyY5ediZTNcZm4ZrLt7s67jqtUBHYKuXFNz7XwjP7DIUhwhD
bEFgfN7ASOS0rxnGr+cuoiJ7ZKXuHHE7xCwPuDZjRXwZnqNo4cl8VRtNA+4jlNhx
t9/+76mQzgwjYOhs+9eT0SySbMgEGy8wkrjO1Sdf8ei7P0QEid6qOJJKDMxRn4nb
m7YXDKpwd+CAcYjZs+nBGzuihsh1E0HttSADzVnYxxF+Ou0Wlhw=
=DP83
-----END PGP SIGNATURE-----

--jhL2h6T8ts/zYF9n--
