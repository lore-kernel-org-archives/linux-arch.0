Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797007096;
	b=1PnTCsKBW8EE9OWboiNCetnX6aOfQBDG7NpBCsLOShbj8RjS+iNEeLITJMyJ6o/xNuxN
	 EDD5Gr+x6kPGUU0y0Rfhf0k5UIi3d4lKQkberWyHUjIVG/e/txKJFMfPoJjhR6LaiFYFG
	 uP5ulFoaopzv2953LixeNhb6NenrSandg7Af15//5Ddzjd7jNCYvTY0NnmHpwi2LGdJyY
	 +R4/wklO7X8Oevl0BJTESxlq81wCx+kE2GrLy0TBQXkzE8Kh7S6f7mPGbdm0tdZ25se0b
	 Y/5mBEz1KZACmk+M/uw//Qgm+guLiwJuRl1IP+4YKefj9vh2UHf3pohI7RJzRKgNxPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797007096;
	h=Received:DKIM-Signature:Date:Message-ID:User-Agent:From:To:Cc:
	 Subject;
	bh=YNsh9yNlNDvpGCy+9AM7Y4V4wuQ1Ptmc5WweKEqdwa0=;
	b=3oArancuZLIlIoBCSPTO1bn4tAxdjb6hTZROk18ghG1RwxTsEg8cHqoEzne+oepFkccP
	 brVs2hUqMNuQH4rXnik8FlRc1puNesx+dNZ8i8V032Sxggpl4w2/gQHtY0iTm2KFUyE4o
	 1MrFRW728/CJ/6zqAoftxpR5GQUoS6t9SNRNPfqKBlcAAV0FFd+bJjMcL24eECbHhVPWI
	 S9eIcuU3kET/SO7U2huLGtIXGvHYGQluSHRnywjEML2buq/fA+BmhhhcSZl8AqnKgqcnT
	 w9rD5bPtyGqY0tJg5+KnBpKs1IylmHJ85wBnCQmCbyYCRjUrmvORn7ANgrVqvnFS/fg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOYavqhh;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF2E9606A31A;
	Fri, 11 Dec 2026 16:38:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oOYavqhh
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 772861F01562;
	Fri, 11 Dec 2026 16:38:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797007096;
	bh=YNsh9yNlNDvpGCy+9AM7Y4V4wuQ1Ptmc5WweKEqdwa0=;
	h=Date:From:To:Cc:Subject;
	b=oOYavqhhIi1tm/bj84F+JaSf9TBFfdx7dCZw2jihdETm9KWQhlikaavi+hIhZdbf0
	 lSk3UFABRnaAdKYBC59QDHYVtjGTbva8XZaB1jkBQDB1RYhbHlk+2gugBZKpvq9QM+
	 YSG6qA2Y9B3NGTxtCUIoXGWxgWVesMyXL+9AFvaR/popJ2mziPxu4TJcyPwT21QI+5
	 pEM+2w2UvQGAL6jOVKSbBjtC+prTVJj/r7u8dD0kp1+69fBtqMz0HgVU/LxMJygT1S
	 ct0Ab0LrK5gjo3gr7vk20vMFLOIKPRQ3LBtYsPLREp1wHOjykKcL5VJ/qTd+HDjllW
	 97qX5zeSDwSEA==
Date: Fri, 11 Dec 2026 17:38:12 +0100
Message-ID: <20261211162752.390735087@kernel.org>
User-Agent: quilt/0.69
From: Thomas Gleixner <tglx@kernel.org>
To: LKML <linux-kernel@vger.kernel.org>
Cc: Marc Zyngier <maz@kernel.org>,
 Gregory Clement <gregory.clement@bootlin.com>,
 Radu  Rendec <radu@rendec.net>,
 Alexandre Mergnat <amergnat@baylibre.com>,
 Fil Dunsky <filipp.dunsky@gmail.com>,
 Ghennadi Procopciuc <ghennadi.procopciuc@oss.nxp.com>,
 Alex Elder <elder@riscstar.com>,
 Mark Brown <broonie@kernel.org>,
 Manivannan Sadhasivam <mani@kernel.org>,
 Talel Shenhar <talel@amazon.com>,
 Bjorn Helgaas <bhelgaas@google.com>,
 Herve Codina <herve.codina@bootlin.com>,
 Johan Hovold <johan@kernel.org>,
 Jiri Slaby <jirislaby@kernel.org>,
 linux-arch@vger.kernel.org,
 Jonathan Corbet <corbet@lwn.net>,
 linux-doc@vger.kernel.org
Subject: [patch 0/5] genirq/irqdomain: Setup/teardown related updates and
 documentation
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list

The setup and teardown of interrupt domains in general and especially for
demultiplex handlers has been a recurring issue in reviewing patches.

I got tired of repeating myself, so sat down and wrote up a summary of all
the pitfalls and issues related to that topic in the core-api/irq/
documentation.

Resulting from the discussions and the write up I also came up with two
related code changes:

  - Extend the sanity checks of chained interrupt handler installation to
    prevent installing one on a redirection enabled demultiplexed
    interrupt.

  - Provide a way to store the domain pointer in domain specific data
    before publishing it.

>From a quick check throughout the tree there are at least 50 drivers which
are affected by the ordering problems related to startup and teardown not
counted the issues with demultiplex handlers.

I've Cc'ed the folks who recently submitted related patches and a subset of
maintainers which have potentially affected drivers in their subsystem.

Thanks,

	tglx
---
 Documentation/core-api/irq/index.rst            |    1 
 Documentation/core-api/irq/irq-domain.rst       |  213 +++++++++++++
 b/Documentation/core-api/irq/demultiplexing.rst |  367 ++++++++++++++++++++++++
 include/linux/irqdomain.h                       |   11 
 kernel/irq/chip.c                               |   74 ++--
 kernel/irq/irqdomain.c                          |    8 
 6 files changed, 640 insertions(+), 34 deletions(-)
