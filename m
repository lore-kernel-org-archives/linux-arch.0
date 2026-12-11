Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797032180;
	b=yI64g8auIVoGijKtiyFDoZ/nF+XYmPsIQXQfIW7NT4w7MemMrrdRSDasR4ZeO/XpGUyW
	 xWJpPDaBnaaNLAQkDoFbsKbELYW6OuJQIeMcI71ajUJWE6fSD2hNGgZQ1WBI9ux+j0H2s
	 SGn0srRtX4/OHZZdlPQ8ovmnHUjeJx59bBs0se1FJIYe6xEl74HAPCA0NkQ8Dwn6HRMG3
	 PKElc8eBhQigPDQnbbgcAxeLrq4PgP1zuqDaum9VBI0cCiwRHt2r6mtAVxsXQ5XwK75t/
	 Ib6DkVq1wHQrZHm1910HtcaGrJEqA5zm44hteR+kEq5Vi0uGOPhdTxSbprcaIAefd7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797032180;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=y4JYO9E1y5KSu1JEXbsGRsO6r99c5OfjDqoWXHUX5JA=;
	b=Q/ugqsuTkScNdt46rgS3AjmXWfnEUs1UI4E7nMlk1QVBR2vpD7YK7oD9trm8QUy7w8c+
	 l2n5QxHoY48qE5Ic4LlXRFWrt2+IZiqTzHdhVG1LLfM/kfshrYI550jOhfi85H9ubMrWX
	 0+wmGy4EqjSOKuc3eIqgfTxevTNTomGAIlSIAA0xcbD5EkE7pMoUCkUAlqDYIdaVe/8ZY
	 UWf2BRV4sb8Uh7RxIS5bNhkTKZxz9VM/fuUWvoK7Ugnp7MxUAh6lRi9AU5am/RZYi8Jmj
	 jnwSnlJ5qLNlT8iWQgkhTHKweaewEbtl7+a+CBGawqFLnwM/EiYbsurQM7/RgrK+vOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2iRqXru;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F25F8606A31A;
	Fri, 11 Dec 2026 23:36:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e2iRqXru
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 88E861F01563;
	Fri, 11 Dec 2026 23:36:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797032179;
	bh=y4JYO9E1y5KSu1JEXbsGRsO6r99c5OfjDqoWXHUX5JA=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=e2iRqXruhbmFXjuudktsUUWITgc3W9LLr6b2UAq2ggLOyWASfvHPEYDgBMTsFLm4e
	 1RkLUqJa6UNqFkvZ/5boeGiWFxLoJXQs6aZJj+AigkICojCZpY3TYxwJ11QsU0MJf9
	 u3l6JkQT+56upbLDylqfueY0DdBCyTfB0PThhKvHZxw9TLV/wZ5wCuy/PMzd3eLgXL
	 fy6vBJLYS6LmLj22B3xc+bFjn+m3x0Di9kurbiP8U8faX+DmUxikGFRhWlpAF/X2OU
	 hKNvazqa3Pd0EhrrYdJlHwUr/jf78OsHWvmJUCy2rq2qzGIGUwVWTavR6EIkCWA7hy
	 DL6Bp3gtXzM1g==
Date: Fri, 11 Dec 2026 16:36:12 -0700
From: Nathan Chancellor <nathan@kernel.org>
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
	Nicolas Schier <nsc@kernel.org>,
	Omar Sandoval <osandov@osandov.com>,
	Petr Pavlu <petr.pavlu@suse.com>,
	Sami Tolvanen <samitolvanen@google.com>,
	Shuah Khan <shuah@kernel.org>, Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>
Subject: Re: [PATCH] bpf: rename BTF ".inline" to ".extra"
Message-ID: <20261211233612.GB2970819@ax162>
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
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211184657.924216-1-stephen.s.brennan@oracle.com>

Hi Stephen,

On Fri, Dec 11, 2026 at 10:46:55AM -0800, Stephen Brennan wrote:
> Note that the config name is changed without a transitional step to
> migrate old configurations. Users who built a config on the old
> BTF_INLINE name will need to update it.

Just as an FYI (since I understand that it would not be as necessary if
this lands in 7.4), this would be quite easy with the transitional
keyword in Kconfig, in case you were not aware.

diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index c17b521b7b62..47004133d8ae 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -322,6 +322,10 @@ config DEBUG_INFO_DWARF5
 
 endchoice # "Debug information"
 
+config DEBUG_INFO_BTF_INLINE
+	tristate
+	transitional
+
 if DEBUG_INFO
 
 config DEBUG_INFO_REDUCED
@@ -431,7 +435,7 @@ config DEBUG_INFO_BTF_MODULES
 
 config DEBUG_INFO_BTF_EXTRA
 	tristate "Provide additional BTF data in .BTF.extra sections"
-	default n
+	default DEBUG_INFO_BTF_INLINE
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
 	help
-- 
Cheers,
Nathan
