Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764961;
	b=CHz7MdptXS9lyZTlI5huRXV+r/EQtOAuBNPntr4Svn8lXOUkADU2W/Mbk1Cmm4Rk51QM
	 aDYszNbxROper6b8YvAiUaKn6FKTztolwC5HsbZL+rAChOPQEjBs0FnkPvQlczu9VVVGs
	 wMikEjwAGB+piojnKy/Z4M8tRkMJ2Bndh61u7GGUExW1H88eAVcVDSXnnofr8huXclNbL
	 cjxwBIxsflNf9s0YYHulXwEN3EamA3eY3m9JBGCj/nDEq6+dR1NRFVzlKrJON92wkPZU1
	 xoyB8P8JO5JtoP3zmxUM4zaadi8Uiss1ekiAnQcdHzjG2J6dbrccEtUW2UkhBkI0xuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764961;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=EYTCfqOYeQ07h3a9OIGU8J36KHEvy02egogV97MvUeU=;
	b=nPnAqTNT8Yj7cW04fbT08Vi/eKAC+KEbMgFI958V/CT4mXlVGRTnZ0dN11fNQZMTuiSp
	 0hdfhcoKFun1LLfu1HGxjrYMJPdUQ4Cvn+Ge5Y87/64NvorNl9BUsqc6UoGbyNJDNjLD3
	 5Thd1eyc+tArPviBtsbKxpv/QvPryZcl4klclmPrWlh4Y0lM5fqMTxtUgP7PB0SQ3xwXS
	 GGD9RbhA/g9mCIlWdPsoJd9RXKOBpMlyoOCzuu3s9xsHTJwj4VvWenljv2tmpIftBF6K0
	 sUkF5pxgJ8d+7O+zsCDJNZ/QqPfhqn//Eh5nBT1OmSqP04kzAcfJWqNvzusvizD8wGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfZ79n4+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1D13606A333;
	Tue,  8 Dec 2026 21:22:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EfZ79n4+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D7D31F0092B;
	Tue,  8 Dec 2026 21:22:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796764961;
	bh=EYTCfqOYeQ07h3a9OIGU8J36KHEvy02egogV97MvUeU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=EfZ79n4+SJDevyeBAgPPHEOJukd9lgoEGIOegkZPzMzzcAys1DJJuGxQFyVYXwtCO
	 Xod9ruzclQLiC5N5LSOLLMfrTUGYt+a5TqhqwCzizD+mbfuMNTmfBZtmKOC+NRN5RY
	 WuvJRjwlImvQHFtA1avVeBYgAR7C5LXCqY9b2MWOi+ChJHH5W5NfRsdAHs/XAZe9Ld
	 1ku1f6PXP5ExIRHhSyI7xX77wGF7PoiRCzCUKgv2I/P3GxUfm1XeNwDV6bc+YsZ26A
	 kaFAe6IqcgQ3wqzTZCdxTGXZUL36bMWqlkcgaBEYEO8vRM89x/LExBWL0daTW+sxlx
	 8bRPRjF4CGaeg==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	linux-arch@vger.kernel.org,
	live-patching@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	ojeda@kernel.org,
	david.laight.linux@gmail.com,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>,
	Thomas Gleixner <tglx@kernel.org>
Subject: [PATCH v4 22/31] ktime: Make ktime_to_ns() __always_inline
Date: Tue,  8 Dec 2026 13:20:14 -0800
Message-ID: <20261208212023.2149318-23-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261208212023.2149318-1-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The NMI safe accessors used as trace clocks, such as
ktime_get_mono_fast_ns() and ktime_get_boot_fast_ns(), are notrace and
call ktime_to_ns(). ktime_to_ns() is a plain inline function, so an
out-of-line copy is untraced only because inline implies notrace, and
tracing it would recurse through the trace clock.

Make it __always_inline, which implies notrace. No functional change.

Cc: Thomas Gleixner <tglx@kernel.org>
Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/ktime.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/ktime.h b/include/linux/ktime.h
index f247e564602f..beafcab555cd 100644
--- a/include/linux/ktime.h
+++ b/include/linux/ktime.h
@@ -75,7 +75,7 @@ static inline ktime_t timespec64_to_ktime(struct timespec64 ts)
 #define ktime_to_timespec64(kt)		ns_to_timespec64((kt))
 
 /* Convert ktime_t to nanoseconds */
-static inline s64 ktime_to_ns(const ktime_t kt)
+static __always_inline s64 ktime_to_ns(const ktime_t kt)
 {
 	return kt;
 }
-- 
2.53.1-Meta

