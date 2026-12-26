Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798310138;
	b=isdjfUAD/UDcdADS9mNB9Z8SSU9l3EM0mO8XZ/yTGTh2ua1Jv/ByMArrAJ0UCXwp/zfC
	 C/a0r5j+rU5sg6OL8a01mqt+gxnof8ldTW4v1wm+hEyXzucILcn60ugapB2wtDwgj+mnB
	 2xl2ZfZYuq7p3QL/eCkNtEAneR5t3Uaws1JC0ldPJKmOwwN1JpVTMJKWFOVA3Q8Yvnr5R
	 I6U3pLNP4He85OziOaRuTKSd82npsZ/H+xlGq1SN6roy1IErgkT8U5jY/6/wUa+1oAK4n
	 uINQM50o82d9OU31r6Rr0G3KWP67dt3YmOykfzWYJg8AZVcULlD4OLux/ZWygZ4KVOQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798310138;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fj363dUTD2YicLexgp3X8tDspSEe84RM1Bh3K2K5ACs=;
	b=X9gxHo9+K+6E12SWw17YQ6WKdmC0p/s4ZLlqpqBGeez/NB7WmFV16xuvvZWuwX6fjdf8
	 7YVsuVaaXfUWsPPDQH5o/c+/o1IfPqmFHljJdHLgVr0Nx9i79chSl4BGOtBVURnpBw1jk
	 2DVim8EntMmQSsob5jqJvPAXAnA/84Qtj6n0TbdXLkV8kGMy3m9mlTDuebGff+pqOLEaS
	 JXcu+Kj0k+uvhG+aIBLhfBnoEI7H9PoU702STpyZDDoBKDDJ9N5qh9dcnbIx9emMOK7EZ
	 PyGrwOf02BN5wSPuO1Nb51AsJIt5AIywAFWccdXq8kuNDiB6ZzjjYdnovTQs4RyiKzQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mcst6XWW;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92172606A31F;
	Sat, 26 Dec 2026 18:35:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Mcst6XWW
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798310138;
	b=c78ng9/zJaSH1y9l0rOdKw2vZ9LdLIq+gLim8hcW6WA9wewkA+w3JmzaapROmGuLBxep
	 HPIRcRYdDoiCg+UeNPE6AQRS4xB6Ljsv6SoUYNhEz2uCM6FTAz7uw2RuoTXTpZtKD+SCt
	 kiK1GrbuZky0GDxKzZJYUjOlBULOz0SMDhD/Px2JcpeGv9+05M9xJ0k9oTGQ8Lfna6Sh/
	 PcEYJgih74nNfQX/UKYaIiUOxzYVtoCIZgHSqqUczWSznrSKSWAhQ4+b52/apJhTf7DpG
	 mIu3+l3SDr29N7xsr3aM7mwkE/YzedBYZpxERfpnIHWkepvJHLSVz9r6Dyup01eALrQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798310138;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Fj363dUTD2YicLexgp3X8tDspSEe84RM1Bh3K2K5ACs=;
	b=abAWHmNwW4GYIHM6070Arrbki8gyd4ef9x8B/VaBzGNZyAgO1M6R7WYNvsxegWeqtgSX
	 taU/FGTZ5tucDtYSs4iCzKvIhDlCS3Jd3sDngqn4xl7BW2DnJPI62MbezIt3gdko9Duus
	 HgifJoxRG9eot6wA3xAuLZ+pFxs8NC6Oq7MjUAmmlWrcJ8KX8gUTLQokOmQ7/Eptw6GpE
	 1p1XmKHDAADN5t5gzmtroUF8bkPf1sAEsjCJMrdN3TzJc8adW6A1KqdOszl1NfmoihUFD
	 HzNxb6g7V0TGg8OUgpdeIr/oHcR/eG9N3uv1qUovC2sAXHdl5VefNSHfZqIZ9p4iXkw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id A409A1F000DA;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798310138;
	bh=Fj363dUTD2YicLexgp3X8tDspSEe84RM1Bh3K2K5ACs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Mcst6XWWd/ZvU+9nZzFER913FIvzJtyzcrVfLY5S9D4rMjf5nPmCzQzF/IhUHd3uf
	 zzXDawraLkFwAMNhUtq1Dl6Qv9pn8MQGC4XrEhqr049OTJ7p98o7IKjTGVYUq9x8Xk
	 dsVrzk+g1p7SlonhHjt8J1hlqAt8fji+XOYrA6pVPdniBm/f8mp37d/+SibfFsmA+z
	 AUJmDNkYktnKKPF8ZsDBN+j2glbTSaOiRHu2jY7I8pUVYgZ0uhhNyO63/1mVjX8MRX
	 N738qkn3QUTuraOFJYLrRquMezrYOy6WFkzUaqWRxGt1bgs01XDAZpA3RMkCxr+Ao5
	 VgypejsM+YKyA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 34B7F57E03;
	Sat, 26 Dec 2026 18:35:37 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:35:15 -0700
Subject: [PATCH v3 1/6] vmlinux.lds.h: drop unused HEADERED_SECTION* macros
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
Message-Id: <20261226-vmlinux-lds-v3-1-245fba1c80de@gmail.com>
References: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
In-Reply-To: <20261226-vmlinux-lds-v3-0-245fba1c80de@gmail.com>
To: Arnd Bergmann <arnd@arndb.de>, Jason Baron <jbaron@akamai.com>, 
 Luis Chamberlain <mcgrof@kernel.org>, Petr Pavlu <petr.pavlu@suse.com>, 
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen <samitolvanen@google.com>, 
 Aaron Tomlin <atomlin@atomlin.com>, 
 Andrew Morton <akpm@linux-foundation.org>
Cc: linux-kernel@vger.kernel.org, linux-arch@vger.kernel.org, 
 linux-modules@vger.kernel.org, Andy Whitcroft <apw@canonical.com>, 
 Joe Perches <joe@perches.com>, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798310136; l=1342;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=fmQ0B1pJwN6qsfaAoIvj0LNG94Ae6Qw3OfnLzi7T1Zk=;
 b=jyxJKoCtY0ycTUpMJkdlsUkc/1bqpHKTdGkJ6RfN7A6RNI9hZ3x5TdNyoEqCPd7VnZnLm2Tz6
 /PmmKJCWQwsAsrm3Tq+0yw57qIBmL6+BbSSu1ovWG1sBGBFlPQIHlEx
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

No callers of HEADERED_SECTION* exist in the tree; drop them before
moving BOUNDED_SECTION_* out to its own header.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 include/asm-generic/vmlinux.lds.h | 15 ---------------
 1 file changed, 15 deletions(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index ba2d8234aecb..40b465195d56 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -226,21 +226,6 @@
 
 #define BOUNDED_SECTION(_sec)	 BOUNDED_SECTION_BY(_sec, _sec)
 
-#define HEADERED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_, _HDR_) \
-	_HDR_##_label_	= .;						\
-	KEEP(*(.gnu.linkonce.##_sec_))					\
-	BOUNDED_SECTION_PRE_LABEL(_sec_, _label_, _BEGIN_, _END_)
-
-#define HEADERED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_, _HDR_) \
-	_label_##_HDR_ = .;						\
-	KEEP(*(.gnu.linkonce.##_sec_))					\
-	BOUNDED_SECTION_POST_LABEL(_sec_, _label_, _BEGIN_, _END_)
-
-#define HEADERED_SECTION_BY(_sec_, _label_)				\
-	HEADERED_SECTION_PRE_LABEL(_sec_, _label_, __start, __stop)
-
-#define HEADERED_SECTION(_sec)	 HEADERED_SECTION_BY(_sec, _sec)
-
 #ifdef CONFIG_TRACE_BRANCH_PROFILING
 #define LIKELY_PROFILE()						\
 	BOUNDED_SECTION_BY(_ftrace_annotated_branch, _annotated_branch_profile)

-- 
2.56.1


