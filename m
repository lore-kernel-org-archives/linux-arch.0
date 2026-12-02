Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796195365;
	b=cbgkLiP19tU9BpkKIZ8799EfIHprWkLV6Eb+9yN0P1ztV2UYcCGpS0bBbYzSo1X6ctYG
	 lL4ff0a6px58VUHytMsKbyVOLcXG2nJvWAgT0joN5SJp35nWFIgGnLVuHfB7ubNgZMhtt
	 IYjKhkfGzOe+GyjIsl6lkX7XMbAZSn+8eKodnwcfRcCmGgXmPozS2PkHO3OcUBt8jSlcQ
	 HIauzLnm62cNz+uNJze8COfRja1pTXolLHxz/8OCkVg3qwz/lWgb9bFdnuGLGqHXPfts4
	 La/PRcW1ULY1OG0tanN7Ffkr2NsrNICBiGrWHUJxD50BPrpiktNwWd7qHYLo+3V/DYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796195365;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=PgFrmhpjly00iZNXgUMpUQDQNZjtMC/9+iwXUOWetnk=;
	b=v/iuPxqbaiQZqDNoy7PlzF1g1lVREIBZyTjvR+RDhnwrzgGEcVxXPiN91kHdB1ZmAYvY
	 3CdxxuYpP5s/nFDN8Y7xyW4GSwg8N/2wDasHo5yID1Lw72rgcx5bYv6btaW2Le/s7Tzx+
	 QiJJ/5eNTBPdR0YG1w7CjHsu65D2ohPGbkIXzbZgw5eHJ2HT5hSVOfpF6Ud+Fn2C4peE8
	 2dD6Y7ZBDl36GWQ5NLMEPKapfJtThxdBlKEO5OGPpDSJH6WTO8rcl9hpM/BZmPjwIABbS
	 5aw5oLTg1rEXc5hX+WL7uZ6rCZc3hp3N+iJCK0Svlxo4NSJX/KwS5IMUupjZxMR6Bng==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ft8rOzc6;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 30D05606A31A;
	Wed,  2 Dec 2026 07:09:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ft8rOzc6
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1796195364;
	b=mm+qcHqXLixa3Jem/+95f0g1cC6/zqsdCNOvtM5LQG/4bRdmQwkEeqALh5Iu0VG25o+0
	 nwWvVXbRmnKfUSYEU6x4sleT8E5DKlk/4BBycclb3uc69iAAk5SzwOT3DoIHOS1J3vnDx
	 QAj2qi7BJqyk+ZbTzYGAz0xvVQ5j7YE7XOnF1M5h4QXozpxYSpIolCuL3/gSJPyvyXDDK
	 7lnbq8qj4wH794O8VUros3dd4FqEPGjdRNIazJej5+wAQrpQiRXUbDAXoaMhJC/dhZ4H5
	 qTnhY8qTvgKy+7mrfRRr6UUaIKga2Bamt7eKjoslmiUPwU0kEhC+izZIdmCQM50YLzg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1796195364;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=PgFrmhpjly00iZNXgUMpUQDQNZjtMC/9+iwXUOWetnk=;
	b=JVSN3C2++Cor89AmH6aFY3FhBGousB6rYmOPS42fjptCTNBiAcKLc1ptPtDcnzNzhZyl
	 +U/nMpQAH508wlCuBltJBhE+oMDjEizjrEJfdpPW5K5vwvwEHJ2ywSWd7TYwHIRYXY7ND
	 1DbWGZmp5kp3hYJH5PKcTx5k+P5aTXr6z31OyAFLqYIQzjBC9+et3jEANmkKWPJOiYk7o
	 c3lJxEjkrTyhL6YEGegQTUNSWsqszRzBpY9dVwjzgaWnT1e9tY85AykbtqeuBxUHXPLBv
	 Yw9jX55UYqT10lqHTF1op9gEQQzU675uQxcnT8wFian0Ky/e7894oOe0oLSqQsvCpwQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 1394D1F00893;
	Wed,  2 Dec 2026 07:09:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796195364;
	bh=PgFrmhpjly00iZNXgUMpUQDQNZjtMC/9+iwXUOWetnk=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=ft8rOzc6TiPfpIxzxfqHZTxfXBKdSSxokjy0oYrvzi7ghvZUQXpqitGn6BmTFb+tM
	 pkjkSNSMZMQuaMVOKiXyyAp0D7asmyeRQZiAudu5Rp+y3vCh8lp3vydMzLip5fMpRC
	 AtbsdOHQylojr/FByDHGvEbtPJhulGdU9l/cckbQXBQ/BFemfzC4amDDOG2DKItrA0
	 XMk59EewlJOFYLhm9lIhXaS1xEOBi97fABqccj43bGdb1ONLS05ZUF1BlfykERfo+r
	 YkXxr0XOwgYReYF0gHxSFAkvDUOwSxLo0Q4+zUa4f1QtRs69toNRUePR5Es/3YIxJg
	 es6MwATyUOhkw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 671D94F2C5;
	Wed,  2 Dec 2026 07:09:23 +0000 (UTC)
From: Ishu Brar via B4 Relay <devnull+patches.brar.si@kernel.org>
Subject: [PATCH RFC net-next 0/2] af_unix: Per-socket datagram queue length
Date: Wed, 02 Dec 2026 12:39:16 +0530
Message-Id: <20261202-af-unix-dgram-qlen-v1-0-043723f83d6d@brar.si>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yWMwQrCMBBEf6Xs2YVuoCJeBT/Aq/QQk027oqtNU
 gmU/rupXgbeMPMWSByFExybBSJ/JMlLK9CuATdaHRjFVwbTmj3VQBtwVinoh2ifOD1YkYiMOxD
 5zgWox3fkIOUnvcLlfNo65YzKJUP/H6T5dmeXNzWs6xfAXYTrhwAAAA==
X-Change-ID: 20261202-af-unix-dgram-qlen-1112c811d5cf
To: Richard Henderson <richard.henderson@linaro.org>, 
 Matt Turner <mattst88@gmail.com>, Magnus Lindholm <linmag7@gmail.com>, 
 Thomas Bogendoerfer <tsbogend@alpha.franken.de>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>, 
 Helge Deller <deller@gmx.de>, "David S. Miller" <davem@davemloft.net>, 
 Andreas Larsson <andreas@gaisler.com>, Arnd Bergmann <arnd@arndb.de>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-alpha@vger.kernel.org, linux-mips@vger.kernel.org, 
 linux-parisc@vger.kernel.org, sparclinux@vger.kernel.org, 
 linux-arch@vger.kernel.org, netdev@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org, 
 Christian Brauner <brauner@kernel.org>, Ishu Brar <patches@brar.si>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796195361; l=2316;
 i=patches@brar.si; h=from:subject:message-id;
 bh=T2Shi8WtdEKHnazKETN3xw88HcDUcpx3vXP19Xhbriw=;
 b=S/pmxqj57+NVNC8tbOon4eSTomq3aPmq+YOnDfzNmtcSiZvP2FAJNAFu65u8RrLPFLBIjgNXP
 6wt8QLH45FpC8K4RjPC6WALj9mz70G6dAPef5iqiUnjGTN8c9hSEbHa
X-Developer-Key: i=patches@brar.si; a=ed25519;
 pk=Ds+E23E3ntzjPzuBDyVRkOouclcNI5k75R+N42yJtCk=
X-Endpoint-Received: by B4 Relay for patches@brar.si/default with
 auth_id=1189
X-Original-From: Ishu Brar <patches@brar.si>
Reply-To: patches@brar.si

Datagram queue length of AF_UNIX socket is copied from
net.unix.max_dgram_qlen at creation, can't be changed later. journald's
/dev/log is created by PID 1 before sysctl.d runs, and kept across
journald restarts, so admin's value never reaches it, all syslog(3)
callers share one queue, systemd works around it with global sysctl bump
early in boot [1]. Lennart asked for socket option instead [1], it's
also KF.71 on UAPI group wishlist [2].

Patch 1 adds SO_MAX_DGRAM_QLEN for SOCK_DGRAM sockets, patch 2 adds
selftest. Tested in virtme-ng VM (x86_64, clang, PROVE_LOCKING), 6/6
pass, no lockdep reports, both wakeup cases fail when wake_up call is
removed.

Questions for this RFC:

1. Permission, going above netns sysctl needs CAP_NET_ADMIN in user ns
   owning netns, since sysctl can be set there after commit cec16052d5a7
   ("net: Enable max_dgram_qlen unix sysctl to be configurable by
   non-init user namespaces"). Or init_user_ns, like SO_RCVBUFFORCE?

2. Read-back, no getsockopt(), af_unix has no unix_getsockopt() yet, and
   sock_diag shows sk_max_ack_backlog only for listening sockets. Add
   one of them?

SO_RCVBUF is no alternative, AF_UNIX datagram sockets don't check
receiver's sk_rcvbuf.

AI was used to write selftest and edit this message

[1] https://github.com/systemd/systemd/issues/45144
[2] https://github.com/uapi-group/kernel-features

Signed-off-by: Ishu Brar <patches@brar.si>
---
Ishu Brar (2):
      af_unix: Add SO_MAX_DGRAM_QLEN for per-socket datagram queue length
      selftests: af_unix: Add test for SO_MAX_DGRAM_QLEN

 arch/alpha/include/uapi/asm/socket.h             |   2 +
 arch/mips/include/uapi/asm/socket.h              |   2 +
 arch/parisc/include/uapi/asm/socket.h            |   2 +
 arch/sparc/include/uapi/asm/socket.h             |   2 +
 include/uapi/asm-generic/socket.h                |   2 +
 net/unix/af_unix.c                               |  27 ++-
 tools/testing/selftests/net/af_unix/Makefile     |   1 +
 tools/testing/selftests/net/af_unix/dgram_qlen.c | 243 +++++++++++++++++++++++
 8 files changed, 280 insertions(+), 1 deletion(-)
---
base-commit: 0a837a30e55bbea2afb01cf0b3ec0c1d789a73ad
change-id: 20261202-af-unix-dgram-qlen-1112c811d5cf

Best regards,
--  
Ishu Brar <patches@brar.si>


