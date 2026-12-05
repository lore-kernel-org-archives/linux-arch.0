Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473426;
	b=A5UzpNiUotXMmDyj2gehJ247BSUm/LjrDaBij+S7w4lbeuyd09VYQGOh9Uz/iwF2g3z9
	 wFevMvWbFYQ2FHPw6S0lzS/yQ2+8Vpkvv461wpHCFKjqK2dJKRcd7sjVxOXWFMwLhh5ej
	 b1KHL27998h34pSkbDyE0RNWNTHrBKYP2nLggMJvXiwyDSe8RY00oT4qzaZU/HbjuhU2W
	 lzV4ANv7Ciy+Og5yV7D+Xv2zIcTLOjr92YjDI6g3cugxEEvFOeyn7MsY/bhtJKhFHZR0j
	 p+frf5M1k/jXs+DmnVRMZYCxecLGV1s2GpFzcyhoRnpfnQX7S4o1VxonfseXRFidLzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473426;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:X-Developer-Signature:X-Developer-Key:
	 Content-Transfer-Encoding;
	bh=YvldDEwlqWyRyxRAZvFAOr26J2Sp3Q25vJ6yTKxakOs=;
	b=h2lmMU3XG0I7DUNaGw3xV6XtEei3ssfsAfhLKygcy7a9wDGrA1GReJRXQSQ9w/HG0+2V
	 DJrWhEg6rV2dG0gGHs2q/OZXUDzmvZofOGxs3sr2SJCpC79gvw/wwanul80uwj5pX4UXI
	 t1Pf2QGBqrcDsov8S/wS0ydhti0mhLAly3uYNd9X94HNc5j1D6fU2lvRVUbEDI+IqlFSV
	 FQG46n4/EyT4b+fTeOzFdI/h8T5aXcdC2R9vp5EABFctYOs6PLs1++aarDnjGgSIafvIe
	 FMLCV3y+iu1Rm5/AhmhRRzCKyqaxe/4RM0kIjLld/5fw7CWnGJljQbpue8vKVsMQSfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyHo0B1z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89C45606A322;
	Sat,  5 Dec 2026 12:23:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kyHo0B1z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5603F1F0092B;
	Sat,  5 Dec 2026 12:23:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473426;
	bh=YvldDEwlqWyRyxRAZvFAOr26J2Sp3Q25vJ6yTKxakOs=;
	h=From:To:Cc:Subject:Date;
	b=kyHo0B1zEfbGTf2vSx4XHJeJfd9vdT/vFYdCYMdkGuMOQEIktvd52cryjeElhSE7O
	 kgXVCdSbduOA+DahgiyRONL1oS0tUhi88sWwCWLUOKLnJDRZkxdT70VpCkS88/Lwzr
	 GhHOfw4UHk/KAGEZgRnTXBZVVEx7I9BnMNFFq+NsplA7GJ+A8/BxiU0Mj/EfAyiEvY
	 QlOCW5V50RCdey02RWN/4uMZgSfUb1y/LPCWs/5CoKXEEfDEzgEHF7cfyp79KZamux
	 LpK8CWA4mnd7ZEHZt9xC5Jd3tsOlzKQExWJr1HvaTC3ezT3wei2IVKuElV323cg5J0
	 8zhNLxG3oVg1w==
From: Thorsten Blum <blum@kernel.org>
To: Richard Henderson <richard.henderson@linaro.org>,
	Matt Turner <mattst88@gmail.com>,
	Magnus Lindholm <linmag7@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	Arnd Bergmann <arnd@arndb.de>
Cc: linux-alpha@vger.kernel.org,
	linux-m68k@lists.linux-m68k.org,
	linux-arch@vger.kernel.org,
	Thorsten Blum <blum@kernel.org>
Subject: [PATCH 0/5] serial: Share legacy UART I/O port constants
Date: Sat,  5 Dec 2026 13:23:10 +0100
Message-ID: <20261205122309.104396-7-blum@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1034; i=blum@kernel.org; h=from:subject; bh=4NiNzTgAbh1ev7/+jug5erfKyvm/NsV2/4TZEkpdK0k=; b=kA0DAAoWXqtxINjMdS4ByyZiAGsUAi2hO8QokqH0FwHfQgBzFHcXUysAx7ESsofLawr5p7D8S 4h1BAAWCgAdFiEE4Jr4mE11fHmyNFi5XqtxINjMdS4FAmsUAi0ACgkQXqtxINjMdS6SIQD8ChvB BHOYdF27agfRDJdHWAtr+MkXzXl9zGzWzxd/nmYA/RDyraSMAmmxyqBnXOYLtb0pX6mGKowb7vE 10eW/COYF
X-Developer-Key: i=blum@kernel.org; a=openpgp; fpr=1D60735E8AEF3BE473B69D84733678FD8DFEEAD4
Content-Transfer-Encoding: 8bit

The legacy UART I/O port addresses are hard-coded in many places,
including architecture code and serial drivers.

Define PORT_TTYS0 through PORT_TTYS3 in <asm-generic/serial.h> and start
by using them in Alpha and m68k code.

No functional change.

Thorsten Blum (5):
  asm-generic: serial: Define legacy UART I/O port addresses
  alpha/serial: Use shared legacy UART I/O port constants
  alpha: Use shared legacy UART I/O port constants
  m68k/serial: Use shared legacy UART I/O port constants
  m68k: q40: Use shared legacy UART I/O port constants

 arch/alpha/include/asm/serial.h | 12 ++++++------
 arch/alpha/kernel/smc37c669.c   |  5 +++--
 arch/alpha/kernel/smc37c93x.c   |  5 +++--
 arch/m68k/include/asm/serial.h  | 12 ++++++------
 arch/m68k/q40/config.c          | 10 +++++++---
 include/asm-generic/serial.h    |  6 ++++++
 6 files changed, 31 insertions(+), 19 deletions(-)


base-commit: 810cd143ca5511202e503b8ed6a963f680b47a05
prerequisite-patch-id: 9c149ece8f309f5bfb8631896d8563179b3c368c
