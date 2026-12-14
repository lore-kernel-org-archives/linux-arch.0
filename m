Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797232352;
	b=mOip0DBkXjQRjlaCgCK+WY2sd0Cyb0Qm+1DNB+YESemTnNZe62rJ1a9uYRY8VyFptYJx
	 1y7H9AS65kRd0f4lL/dqY3jk3j2PWbRc3QTunC4/95UA3WJIr67+5vGIt4GYgdK3Rldse
	 HtO8Hdf8/35EXkkxl/nFXaTZBzAZ6WzJqr1Mo87vekBJQQ7Gvne989hkSZu0uZz05JGog
	 bu4soRCZcvVSg2s3kflyQ8ImZM2C+ieWdWi/EfuJipnJ/VoNeGwqGkF6UHywRs75ddsOX
	 92CIVXBTe37RsleduyuK3tcuksYJBazVmtCk/9iaiiJNlxJktoHWIxd6bzy1LF+d1Ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797232352;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:Mime-Version:
	 X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
	b=hg5jWgKnYfKaAfnKLRXNnZ6s51Oj4l5KxQ1HV66B4852lOhZPecApZu2Uo9it/vyNQGm
	 GGSzd3f2+aPlGXzAFn2Z78ei48ouLXGl4k/nO7ZeEXtLs0VHszWWHEt8IoZ1EeFs1Qirm
	 ZiIKuhHr5h0BLVWUIvR9Nd+e/5J3AI8yzq4D5MV0qV1HCrVxl/GBlVUo7Acbx0dZza3ns
	 5kXbMbQx2ePM8xqN27pWbDIunJLJagd+M490+TADoJsOsfPbv3lgNIQtdsGl6GD8LIW9F
	 70aqtnxJrNkE7RStDAGqsT8p2vjL2sElIdwWnoFlZKj7Ze/01ATKpjjdo1hJmWfeAwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCgizojv;
	arc=none smtp.remote-ip=209.85.215.198
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B8F4606A327
	for <linux-arch@vger.kernel.org>; Mon, 14 Dec 2026 07:12:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9B8F4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--wayneyan.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nCgizojv
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1abe80f8bso1296336a12.3
        for <linux-arch@vger.kernel.org>; Sun, 13 Dec 2026 23:12:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797232351; x=1797837151; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:mime-version:date:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=nCgizojvo3NQ0fi5Ji4J998Od8/UQdCRHASq8V4RBYDjCuEa7mJQUWg83IFDSZndst
         f9ozANiAoABC3F0biL2jy+dD5ehLlae/CzyRJRIVnDJ/IEYtWsHvu1Z/k6ksuitJtGBh
         LlU97PFmbUrD4+D7GKCzzRctcVRsat/3KCk45FJj6MpVbpN87Jz9mjI1vChPfTqO1CSB
         nokbZKS84ExKxLO4gluO4JEeX96b8tHOiNRzdTyWmYRHKEdt5OwQgG5bF7F4s6lwtybc
         WbT6nmcineVmsaZ+kKTODiA8v1bZHBpHjHUGVisYCZgvHw1sLocaZ3AGDNfAQ2DtZ8Mi
         M+Ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797232351; x=1797837151;
        h=content-type:cc:to:from:subject:message-id:mime-version:date
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=QhY7E8+gQm2aD6vnhAdsC/xFU+dJeLiKWSs6pFYuct4=;
        b=JshV/T6MDC7ar+RUjYMB27nTFzRJ8qbIwebI4yP57jK/v9uCi4M9V/4pIsMEaPQ/OT
         62EDap4e6fHn3KGZnk9aiWYg0aQKiNkx0tkiH23SMWFKWqCafy0O4EyI50Fizz8Y4m6S
         k8lPI61Bb++qtNqweRrd2W8ijuXwnA3PI6FibsbOr16jkLhrqAANF+SuCnwHl3ItH8wf
         GCBP+D4y/JPS7aTs+7j+XHv/cdiEINz7cpPsS92IKo+vOk7uWQjVGcqYNNaFoGN9QbY2
         JdlC4iQnKaEN4KLyx+Jvnd+yU7ulCDtXA6SMdxTigTxX2LAmzUsYcj897A+bV8rtNg4q
         XnAw==
X-Forwarded-Encrypted: i=1; AL+hErGCUZPVDaSV0G4KowoaUTn9AvwbXhpu+FGCILanMLmA2kpd64SSaq4cTyNlVDKGE+Bb0wXz8MpBEfNv@vger.kernel.org
X-Gm-Message-State: APuU4Z963Qi3afoTIE8GbyUYcMtBUP/qzY6+8WnrTmfoy7Vp1ZXt3dZV
	uYl+is8fhyYH3l3Nfb22zipoBw5exa5K2R1CRWh/6Ju03BCtBY5Sf5Ca3ODHU/BzwD0ZK2jOOzi
	hVeEVHbU/DBImEg==
X-Received: from pgby5-n2.prod.google.com ([2002:a05:6a02:6505:20b0:ce1:6563:5881])
 (user=wayneyan job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6a20:4305:b0:414:2f28:b381 with SMTP id adf61e73a8af0-422f3531eb9mr5317290637.12.1797232350816;
 Sun, 13 Dec 2026 23:12:30 -0800 (PST)
Date: Mon, 14 Dec 2026 15:12:28 +0800
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261214071228.2916330-1-wayneyan@google.com>
Subject: [RFC] Interest in an MMIO extension for LKMM?
From: Wayne Yan <wayneyan@google.com>
To: Alan Stern <stern@rowland.harvard.edu>, Andrea Parri <parri.andrea@gmail.com>, 
	Will Deacon <will@kernel.org>, Peter Zijlstra <peterz@infradead.org>, 
	Boqun Feng <boqun.feng@gmail.com>, Nicholas Piggin <npiggin@gmail.com>, 
	David Howells <dhowells@redhat.com>, Jade Alglave <j.alglave@ucl.ac.uk>, 
	Luc Maranget <luc.maranget@inria.fr>, "Paul E . McKenney" <paulmck@kernel.org>
Cc: Akira Yokosawa <akiyks@gmail.com>, Daniel Lustig <dlustig@nvidia.com>, 
	Joel Fernandes <joelagnelf@nvidia.com>, lkmm@lists.linux.dev, linux-arch@vger.kernel.org, 
	linux-kernel@vger.kernel.org, Mars Cheng <marscheng@google.com>, 
	Kuan-Wei Chiu <visitorckw@google.com>, Wayne Yan <wayneyan@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi all,

We have been prototyping an MMIO extension for LKMM covering the
portable CPU-side ordering guarantees for readX()/writeX(), relaxed
variants, and IO barriers documented in
Documentation/memory-barriers.txt and
Documentation/driver-api/device-io.rst.

Following Alan's suggestion from an earlier thread, the MMIO rules
live in a separate mmio.cat / mmio.bell included at the start of
linux-kernel.cat. However, we still have to modify the original model
to scope SMP barriers and RCU to RAM operations, as well as to
incorporate the additional ordering guarantees into hb and
propagation.

The main simplification currently is that all MMIO locations in a
litmus test are treated as belonging to a single peripheral.

Before preparing an RFC patch series, we wanted to check:

1. Would LKMM be interested in incorporating an extension like this?
2. If so, are there specific criteria or prerequisites you would want
   to see met?

Thanks,
Wayne
