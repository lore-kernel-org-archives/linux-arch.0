Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797017006;
	b=sBhdFHemqvIl+HKBN+j85EuE3oIUxcYHPO50FADluH9LfYWep6czKBJEh4D+Fe/RwpaY
	 w67r0Kwztc3vEUsOPng01pw67wYruXtmtLGWc0uTHrhSlsOmiHd0XYFgcujOeGqbyj2oV
	 NEuYFnqXe+w0tbL/Etevt0t0lMM4VIiEudUjke0U+sxju2ZnlPDD4wwCKiT/ajZp9z/qt
	 44VjLApxOXnj0fdtghgs0Vsj0+NVYetTescaTgh2ZxLXkWAhaP4EFWnA7DIId0VJxqIBJ
	 fLa05qmQA/udZgeRw81pBvftSqv9U4paNpaIVezANdTRsveAWD9kJkVY6J3/hZCBVCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797017006;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=MYsjT2nt9MQpslBS1opyk2cTi139juy8mOa6ZbMAQRk=;
	b=qdFnL6CaxUyhv2Mmh6m+zdMaC6QiPH4owSx74FyLJ4uAtzTQcB33E1TvWQIP0lLXhjdy
	 a9soV1aghdPFWo8W2K/3wLPbFGUtHK/eRX5DJGCFmlgQtCl/HLSiBdd0xS5JFGh7e3bgo
	 HHrCBjBjUFzzLOAy19MAna5qzDPoIFF4SPcnmuZuvo0IJFUg8BMCtuk8A3X2DomW6UV+4
	 kHjevIvwIN3zJD4JXYeU7d8lgT4Bg04YnZWezflP+hdj8utczPuCP0Hy7ONWgi0GY6Fgv
	 Pkb6hv/aFK7XaYT4J0Fcaja/ug3i3pBzgV9ubrBdFSVbd5lOzS4kX9pi0oS16MUC86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtG3l9vK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 054EA606A31A;
	Fri, 11 Dec 2026 19:23:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dtG3l9vK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F05001F01562;
	Fri, 11 Dec 2026 19:23:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797017005;
	bh=MYsjT2nt9MQpslBS1opyk2cTi139juy8mOa6ZbMAQRk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=dtG3l9vK5PYWZ8kyuGWHSiTrOAOE3Ph7U9nJhvq7ZHU9fM8K3YGHrbMwOy9YxBT6H
	 IxvwADwmznCIPk4kbnha9dKgrjrbyIq6XABv16U/PlaSfXgq0tS3AzJqMVDbn9wFAC
	 88Q0FFXxHb06KRS/pWlPLu15ZLgjRuPaOHYI5XiCtqaii9DiIUyzpiOS/NkL9DBgQd
	 r1/lu9Zia9Xvd56ApKr5uQ3vYhWr9uafRrSqrlMSw3uIz0MuHbclr25AFuDNtaWhlk
	 ZMcnJh0DAZ7HxVpNso4xr1UEiSk3JNcGDiLy76J32uhS8n1kDaETiRPq3dCWmjkU4N
	 XK09F7Frwagzw==
Content-Type: multipart/mixed; boundary="===============8030594893520995838=="
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <22ffb79e72c71db55472768575773c9c72e4c50e324c63146514991e2072c15d@mail.kernel.org>
In-Reply-To: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
References: <20261211184657.924216-1-stephen.s.brennan@oracle.com>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
From: bot+bpf-ci@kernel.org
To: stephen.s.brennan@oracle.com,bpf@vger.kernel.org,linux-arch@vger.kernel.org,linux-kbuild@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-modules@vger.kernel.org
Cc: atomlin@atomlin.com,almagui@kernel.org,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,arnd@arndb.de,daniel@iogearbox.net,da.gomez@kernel.org,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,jolsa@kernel.org,memxor@gmail.com,mcgrof@kernel.org,martin.lau@linux.dev,nathan@kernel.org,nsc@kernel.org,osandov@osandov.com,petr.pavlu@suse.com,samitolvanen@google.com,shuah@kernel.org,song@kernel.org,stephen.s.brennan@oracle.com,yonghong.song@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 11 Dec 2026 19:23:21 +0000 (UTC)

--===============8030594893520995838==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: rename BTF ".inline" to ".extra"

TL;DR: Nits only: in the BTF ".inline" to ".extra" rename, the selftests still
use the BTF_INLINE_SUFFIX macro name and a stale "foo.inline" comment.

> diff --git a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> index 3fde8598189f..76834fa31e18 100644
> --- a/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> +++ b/tools/testing/selftests/bpf/prog_tests/btf_sysfs.c
> @@ -11,7 +11,7 @@
>  #include <unistd.h>
>  
>  #define BTF_SYSFS_DIR		"/sys/kernel/btf"
> -#define BTF_INLINE_SUFFIX	".inline"
> +#define BTF_INLINE_SUFFIX	".extra"

This isn't a bug, but would it make sense to rename BTF_INLINE_SUFFIX to
something like BTF_EXTRA_SUFFIX, now that its value is ".extra"?  The same
macro in btf_inline.c has the same mismatch.

In test_btf_inline_sysfs_all(), the comment still refers to the old suffix:

	/* Skip ".", ".." and "foo.inline" */

Should that say "foo.extra" so it matches the new suffix?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48853174598
--===============8030594893520995838==--
