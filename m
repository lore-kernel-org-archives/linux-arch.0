Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797499091;
	b=hKnRID3zg9PMLZ9ZSTSo2wLYZoz2m0QhFkhppyce7u6uz1GIqEOzHFCwrQ0UWWXlrqUQ
	 usad9PEbB75f5fDgmVz+wX8m7ElmjfBwGAtrE5IrqvbKNUoLtXG+9VSINBR0pZyhpkBEK
	 DxDzT2T2mbv7+LQFYPrUEuHfMhxObxAIu44pBf0pxyJOBZDc0lyIEEt+s/dJRjdEZui5P
	 0rybyv3kP034J6DGzxKwC8IZxtgYtKmiXR1nVtmOGilWRDiSY9DePWViRmqc0ilHvKqX5
	 LTIRq+Sh0UHkVGQT7qPZwhAKErIpYtXGeHUNvYQIjlHmW9qJtDss/Nx++uyvQ6YyzlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797499091;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ieoKByLbmt64RD9jhr580wJykQNESPu+ZMcecrkXsHk=;
	b=VTHIz0pSh+8mDx6x0AAiXZ1YNAN48EYbHv31epLzp55M3xwiiSV28FNtJfRIEC6F8710
	 WKg5Sf72eBnk4bGSDXSyKC7hGjA4w7XmO/NeutmdxoW4gsJVyU0Y22plvjowsPcoARf5D
	 fgWqLYpBwHwIn1CnqWCPkQdxWSDEdcChhELjshXjPIr5zK7fUL2MAg5SD7j4JUG9O8SbX
	 9siKO6uhdNcZjmfBuZ090FwAsSgZq5PTTk8effEW5Ym2+S5wv8Hl+Hg8B5pRRm0TkWr6G
	 4KTNWMYABWktqTBUshbHsl3erIi975hV2pMFq+VA4dgT7eOLEdr823nlM22ORmuWD7g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by0PV4v+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF92C606A31D;
	Thu, 17 Dec 2026 09:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=by0PV4v+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C7ACB1F00936;
	Thu, 17 Dec 2026 09:18:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797499091;
	bh=ieoKByLbmt64RD9jhr580wJykQNESPu+ZMcecrkXsHk=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=by0PV4v+LkF37UDH7kLLNu/1Dk2y5HdH/29k3w5HV1JMTUpA6saSkztF8w35N6WqX
	 MH5ySCjxQ04nFynHdVeZZmsymnnQzOUFpgEIFcUBaPWCyrwxfEqtNhVUt76NN3HF+P
	 hmsrUL/rlI8uzFePaqWKqsYzjJbi8w528zReWlVnt353gT6dgBUovu85UgIRO+9Uf3
	 XzeqK5E3L/cdzCx/jAI+QuKohISiv3UJyAqUFHouU62A2lUMMk44VBu7Y94PMtDezT
	 XVJalFxcfCk7fiFNfl165wT8NViGKO4EEMn1scHBmbqEjQnUahYibRAfUUiETv0Jqi
	 yBwBfIwOztXcQ==
Content-Type: multipart/mixed; boundary="===============2767032311138307811=="
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <2e78f24e12533dde421c6083e353e3a28e97ced3fc7210c7f0afd518dde1d57a@mail.kernel.org>
In-Reply-To: <20261217083203.680771-4-stephen.s.brennan@oracle.com>
References: <20261217083203.680771-4-stephen.s.brennan@oracle.com>
Subject: Re: [PATCH bpf-next v2 3/3] bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL
From: bot+bpf-ci@kernel.org
To: stephen.s.brennan@oracle.com,bpf@vger.kernel.org,linux-arch@vger.kernel.org,linux-debuggers@vger.kernel.org,linux-kbuild@vger.kernel.org,linux-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,linux-modules@vger.kernel.org
Cc: atomlin@atomlin.com,almagui@kernel.org,ast@kernel.org,akpm@linux-foundation.org,andrii@kernel.org,arnd@arndb.de,daniel@iogearbox.net,da.gomez@kernel.org,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,jolsa@kernel.org,memxor@gmail.com,mcgrof@kernel.org,martin.lau@linux.dev,nathan@kernel.org,nsc@kernel.org,osandov@osandov.com,petr.pavlu@suse.com,samitolvanen@google.com,shuah@kernel.org,song@kernel.org,stephen.s.brennan@oracle.com,yonghong.song@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu, 17 Dec 2026 09:18:07 +0000 (UTC)

--===============2767032311138307811==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL

TL;DR: Commit message only: it should explain what the global-variable BTF
VARs are for, and why Makefile.vmlinux and Makefile.modfinal now depend on the
new config option.

> bpf: Add CONFIG_DEBUG_INFO_BTF_GLOBAL
>
> When enabled, main BTF will additionally contain VARs for global
> variables, in the kernel and modules. Non-percpu DATASECs are filtered
> from the main BTF for now.
> Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>

This isn't a bug, but could the changelog say what the global VARs are
for?

Could it also explain why Makefile.vmlinux and Makefile.modfinal now
depend on include/config/DEBUG_INFO_BTF_GLOBAL?  No other makefile under
scripts/ uses a per-option file as a prerequisite this way, so a sentence
on why it is needed (for example, that cmd_link_vmlinux does not include
PAHOLE_FLAGS, so cmd-check cannot see the change) would help readers.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/50014665348
--===============2767032311138307811==--
