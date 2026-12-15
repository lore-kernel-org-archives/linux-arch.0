Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330551;
	b=0Ec/qNahGRuqZgEGP77KzT65/8ZiwN+6XP9UJvdpyPX2jU9MKwA8lAhg/PYXYJG8qTNl
	 SO3gTtOStaawcGpBasvsACt7Gdi8487DW8Fb5ylf+23gLnqf8ivbtOyfzVOL45dz0v8q+
	 Nf8VVFyTyY6ZUn+Png0HrDj6Oidd91ws4imElrEnAZ78PeRrzqRsmGikOY1WIT/sF/sXi
	 PCnf11JApL43wP6FskCoMz+Dnr7J3HRxR7nAVR3eKKvvzZa8IccFYWy73P40KImr2h957
	 RRBuWm4KFZuoetG1jfgCEKmdw7jpSC0wbE9qZdG+bLEHWHNUHr7G182CnLJm2PFuEhw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330551;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ekLNzf31R3PX0Y/ARjMEbd2eYFeX8eyatazvsAK1Qwg=;
	b=V0IaTqzr4Fp9dEZ9pIqhxv/V7skbKltdYFu7To9NYVU53Un81I6/akEKtFchYo5iMc5w
	 a8VS+rjOWu/QMhEbJBTDFXO/usjQ2PEc2sU+wDJ8Ew8oL1f5VNuX9HkxnAjROrsbO91T1
	 O76mBAmksW8TRqRa7p04YpwqrEJ1cHY+PuwmWVjMTi3eL2vrzHNTFVsq/8jrhMcsZhrrn
	 VpCup8/c3d1aXk2MVKRvnRZ7Qtsfo32NAmN/7CmG5OD94fZDliHMkaapsDamLEACo3etK
	 ZC3qW+eh7nD1a381iNwc+O7Vq9dc0mrZoIsPHu2NrDvCSuOAEuMHx33jygItZBRFfpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnPjmXzB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85975606A31D;
	Tue, 15 Dec 2026 10:29:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cnPjmXzB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EEE891F00936;
	Tue, 15 Dec 2026 10:29:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797330551;
	bh=ekLNzf31R3PX0Y/ARjMEbd2eYFeX8eyatazvsAK1Qwg=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=cnPjmXzBpw8APx502MMHcvUk9OFV4Gl9jpYix4B5QhVgVbWrpczt3HajFCj3jjmhv
	 SFHtARrx+DyZ2dNbZe3U/DohTCkx/F1oSmEIKAPjITem91mqGUTlPwY2cp8mCzZIak
	 SRjAMtlBwARxeUyTYopDjImFHVP2fId8HVLkeGw2hUjtHHrYOec+vdKWNSFuD+3vDt
	 n1J2gphekyjLLrpEPqFNnBwo76q2g8rHaO+cjlmRiUeB4AR3DLGBGyna6U/YFaOo03
	 B6zSR4oxMA29xw6EtpnFTGvHxlNZlLJBaCA/ie3IKmK/AVjEfbgHaZAbVViEOcWwZR
	 V1Mo4uU/5qrig==
Date: Tue, 15 Dec 2026 10:29:02 +0000
From: Will Deacon <will@kernel.org>
To: Ankur Arora <ankur.a.arora@oracle.com>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org, linux-pm@vger.kernel.org,
	bpf@vger.kernel.org, arnd@arndb.de, catalin.marinas@arm.com,
	peterz@infradead.org, akpm@linux-foundation.org,
	mark.rutland@arm.com, harisokn@amazon.com,
	sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
	rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
	zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
	rdunlap@infradead.org, david.laight.linux@gmail.com,
	broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 00/16] barrier: Add
 smp_cond_load_{relaxed,acquire}_timeout()
Message-ID: <ayEWbuFOE1_TBwcx@willie-the-truck>
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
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
In-Reply-To: <20261116082437.66739-1-ankur.a.arora@oracle.com>

On Mon, Nov 16, 2026 at 02:24:21AM -0600, Ankur Arora wrote:
> Hi,
> 
> Changes in this version address comments from Catalin and sashiko/bpf-bot [19].
> The major change addresses build breakage in unrelated modules and changes the
> exit path in __smp_cond_load_relaxed_timeout() to simplify providing ACQUIRE
> semantics in smp_cond_load_acquire_timeout():

Your "[PATCH UPDATED v17 nn/16]" inline replies utterly confuse b4, so
I'm just replying to say that I manually picked patches 1-4 and 6-8 into
the arm64 tree.

That gets us the API, which I want to use for my parallel CPU hotplug
work on arm64, and means we can work on the different subsystem callers
individually next cycle.

Will
