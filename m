Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796099169;
	b=sytHZGWFxZ/JLNsQ1l40RizzuPgXNYvM2mDBgTz5zAlRKyIV9sr+OIOgZVWItkdWAsja
	 KEjBtIRWrtxb6gfD+r3hAGL+8IL21YMZ26fGLIlgQWpMBLT/fJCnF2IpcF/1WuQvSpefU
	 yn8ZWiUXP/Sb8HhRBCQW+I3P1Ohd5lwq25cnpbFDDG+1j9pvqAcAfWru5Zlh6gGbueLL8
	 wsCA/jLpgIiCQqGNqkWX0k+Esj5yeLHOCbSGj5HCRGyZvbVFOcI+n1sAgGOB+LcBK14b6
	 FXVgmVqBVA8kCIZhKuAUfVaeYVZ8eqNnrMCSuZWWEPQEu4pMvM+U8222Ty6p+/UNLWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796099169;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=I+lKjXDBr5E04ix4I0XeVVlzftppHLg0sMgoagmTcZY=;
	b=V65psW1Fte2sZjn41s9Ktwr+JzT0ku3rlhdPwYMNNemGyaPdsClcEE5DtEMAXoc1EWbu
	 paA/AWvOEB9IdenAasRD6ISwfqEf+ULPz7hNFDPOGIlGAiuKTXR0QrmS11Autl5irW0Pk
	 k0cix/20nihid+shT0MvVUWIUXBu8hG3O8eJx8AYIxmJfcMRT779JeOJ5UMioy/V+A1Fh
	 KB8o4AkNHuIFRc/BIbZDDT3XhSYp1/VB+nEcu02nuHvU0ocDKpe1eN/V9udmLGQcKjZ6S
	 vdmuqw4VHmB5TMhmNduXcLUgBL71/Ho2XpPVZS+N1puveOnRgGwNM0H2hNPZqC7iixw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRGsyQW3;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 294DB606A329;
	Tue,  1 Dec 2026 04:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PRGsyQW3
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1EBF91F0089C;
	Tue,  1 Dec 2026 04:25:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796099168;
	bh=I+lKjXDBr5E04ix4I0XeVVlzftppHLg0sMgoagmTcZY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=PRGsyQW3p1/mqKL/DKICBmNU7Tvsl5Z6gwsj//MO35Sm6ZGLieKu2XxtPqxiMKxQp
	 dusUh58nYBRhgRrGlgDwh0GiVXpeSUqJBfnDog6hn73+g8ACrXZw3Q/ETVGMRasbT3
	 t+IHFBcB4WgnH3MeQMJwAXEpUm5cF3ltPE/xG7Yj54nEsevRs4Z6J95UI9Ip2wI/1F
	 ReJkyO2ZLYMPwr7q+9ZtK+aj8dEX/3rs0dLTJbmTR/ESA/A34ZfnalMgCEcmRzh/2j
	 KAwTa/SV9gRQvcQioSBpCTv3SGsWoQbIOdWTpRLI95E79uSNj9yDBxow5lb8ox6EX4
	 3YwP5srNKeaRQ==
From: Song Liu <song@kernel.org>
To: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	live-patching@vger.kernel.org,
	linux-arch@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linuxppc-dev@lists.ozlabs.org,
	linux-riscv@lists.infradead.org,
	bpf@vger.kernel.org
Cc: rostedt@goodmis.org,
	mhiramat@kernel.org,
	mark.rutland@arm.com,
	peterz@infradead.org,
	tglx@kernel.org,
	frederic@kernel.org,
	paulmck@kernel.org,
	catalin.marinas@arm.com,
	will@kernel.org,
	maddy@linux.ibm.com,
	mpe@ellerman.id.au,
	npiggin@gmail.com,
	chleroy@kernel.org,
	pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	ojeda@kernel.org,
	kernel-team@meta.com,
	Song Liu <song@kernel.org>
Subject: [PATCH v3 13/22] ktime: Mark ktime_to_ns() notrace
Date: Mon, 30 Nov 2026 20:21:52 -0800
Message-ID: <20261201042201.3199928-14-song@kernel.org>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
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

Mark it notrace explicitly. No functional change.

Assisted-by: Claude:claude-opus-5
Signed-off-by: Song Liu <song@kernel.org>
---
 include/linux/ktime.h | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/include/linux/ktime.h b/include/linux/ktime.h
index f247e564602f..ed56774f68ea 100644
--- a/include/linux/ktime.h
+++ b/include/linux/ktime.h
@@ -75,7 +75,7 @@ static inline ktime_t timespec64_to_ktime(struct timespec64 ts)
 #define ktime_to_timespec64(kt)		ns_to_timespec64((kt))
 
 /* Convert ktime_t to nanoseconds */
-static inline s64 ktime_to_ns(const ktime_t kt)
+static inline s64 notrace ktime_to_ns(const ktime_t kt)
 {
 	return kt;
 }
-- 
2.53.1-Meta

