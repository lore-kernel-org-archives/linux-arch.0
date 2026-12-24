Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798074385;
	b=2sRbWrB3L9lTtVa5grAhpl06Nbr3ziBAP+iQ4OlPd2YJgK0w0EnXlX4GVveo47fff4pL
	 ke7M40TuXvZHICh1fahwsU5h7eQJu7x1rtW9MntC6TP5/5KkuHNp0q7cwdRrz0Vz61n2k
	 cCm5v3IEwcXut0Ivs6pnvaE7SmLFoN3WOYmtpuCtBQamnkY0Nv7cKB72Iq5RC6JpS8n5p
	 1Vy26t0pG6iktyorHRJvKmUSo9+lvTi6a4Pp/ESDl5pnQWQcpTPYORCsawCi/sBjOqhHi
	 AsGj6SK3dzNj18ytuckgch3qpGgFoM+RTOpwsAbLOTTyTYNVDe1XgKmZvQmU8LsDF0w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798074385;
	h=Received:DKIM-Signature:Received:Subject:From:In-Reply-To:References:
	 X-PR-Tracked-List-Id:X-PR-Tracked-Message-Id:X-PR-Tracked-Remote:
	 X-PR-Tracked-Commit-Id:X-PR-Merge-Tree:X-PR-Merge-Refname:
	 X-PR-Merge-Commit-Id:Message-Id:Date:To:Cc;
	bh=UMYLQDK0PtXCbn2LipSW5MScfTPLsIr94gukTHsXXnk=;
	b=OptM9kazMqfklHIfXkcZ/gnAQCbN9M2bgGwEaHrXx3IGELaVlh94Qmo8u8drotQyujCM
	 tJLglC4per/SvY61cjafSptBu+kTUPpFYglqzMbvgIcQAG5eqexUpr42W4ALg/J0vbqr9
	 OjQ+dmW2Or/RZDSa2ls5szDBT5mx8sicNVAWG87Ol9Hf+P5D0UwddXLX8UjSynsXpqI8i
	 Ki3RdKYej0s/DXFNmO0R9/8Ply1emFse945q0HmqbD0jwyHdF4JwjU/g8Pm0o9+SgSFc6
	 PnYC10stRqHE2vSQQgO3sJYo11TTdSBfIN0eW3dBKZuCXiv/nXG8O6cZeJFzMPAawMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGgP3xo0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A4A606A333;
	Thu, 24 Dec 2026 01:06:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iGgP3xo0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3EBFD1F000D9;
	Thu, 24 Dec 2026 01:06:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798074385;
	bh=UMYLQDK0PtXCbn2LipSW5MScfTPLsIr94gukTHsXXnk=;
	h=Subject:From:In-Reply-To:References:Date:To:Cc;
	b=iGgP3xo0zDaYp5ZtisUi7z/P9u1eYPSEv5sKKX2CH7QFf3qqAvGF5fkEbBVLME+23
	 zVkVYExfH7H0/9n5jPdqErQGaxkjB8QUn1iv0FoOZiGly74qhlQS6P7U44cOc9AZw2
	 Wd81igBMGG2EZuODqi4PnxkU/f2+Lo1qvPrYMgOiRkAaPjwwTcKjKyEAzNXfRzPkJS
	 V4Eq8aWiIUqVhBdKamSv4atABHLPmhpbKjdfg7B7YDCsLtIKqhaKuZf4ruuF7o3bVM
	 KlZ7j5xBycN/DaXul4Xz8pIQfuXCFw46OtPxE14MIQmci9CC+avCx/DA9GKFlaT0zu
	 blqWGFUjaclJQ==
Received: from [10.30.226.235] (localhost [IPv6:::1])
	by aws-us-west-2-korg-oddjob-rhel9-1.codeaurora.org (Postfix) with ESMTP id 32F493808236;
	Thu, 24 Dec 2026 01:06:25 +0000 (UTC)
Subject: Re: [GIT PULL] asm-generic: cross-architecture updates for 7.5
From: pr-tracker-bot@kernel.org
In-Reply-To: <d5ddfd85-d070-4f21-9bb6-aa9f4a756848@app.fastmail.com>
References: <d5ddfd85-d070-4f21-9bb6-aa9f4a756848@app.fastmail.com>
X-PR-Tracked-List-Id: <linux-kernel.vger.kernel.org>
X-PR-Tracked-Message-Id: <d5ddfd85-d070-4f21-9bb6-aa9f4a756848@app.fastmail.com>
X-PR-Tracked-Remote: https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic.git tags/asm-generic-7.5
X-PR-Tracked-Commit-Id: 467aa691fad6949b1c97ea216f5657aec6877dc4
X-PR-Merge-Tree: torvalds/linux.git
X-PR-Merge-Refname: refs/heads/master
X-PR-Merge-Commit-Id: 8e6c3adc3a617e5bc13163945af4cbece30ee0f3
Message-Id: <179807438387.2072735.1838121808276815790.pr-tracker-bot@kernel.org>
Date: Thu, 24 Dec 2026 01:06:23 +0000
To: Arnd Bergmann <arnd@arndb.de>
Cc: Linus Torvalds <torvalds@linux-foundation.org>, linux-kernel@vger.kernel.org, Linux-Arch <linux-arch@vger.kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list

The pull request you sent on Tue, 22 Dec 2026 14:50:33 +0100:

> https://git.kernel.org/pub/scm/linux/kernel/git/arnd/asm-generic.git tags/asm-generic-7.5

has been merged into torvalds/linux.git:
https://git.kernel.org/torvalds/c/8e6c3adc3a617e5bc13163945af4cbece30ee0f3

Thank you!

-- 
Deet-doot-dot, I am a bot.
https://korg.docs.kernel.org/prtracker.html
