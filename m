Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611143;
	b=J2W9g+KoSl1Md2jMyA/aj7d7f6JhGBgpr6f4fdo5KFDSBlP+bkfNw2wd5Q/EIlcPBHph
	 wVrYosRAOfDW03CFJyhQ3wngCod4MWYQFQHeO4OXyAFjTIDb2XAjWepHVVSrknA0y7nua
	 ZC7LWaVgAoXBKjjZWVdLaYNt0gV8hSu7wDl6O1DbafKoCWjsgr3LBLgwJCvIqVX2ykyJl
	 8/NaizrTA0/inRHIOcXeKuetg6v08InK8Qpoi0npbvaIuB0uUT42sfxhYVVbkX5knYSAX
	 L4DtqakYlb6qgJyEb0zlGvW+bkQyLv8ZmyykBKs5DyHZg1OVahVFJpd5RlbZEoAhElg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
	b=n2Derjiv6b4lFzxur4A1RQGsMME0m3UKK6mElALj+WM0HInWvBamqK4cd5oZVKq3JmPR
	 EE7SYb3b+A6WCWcVuVbreL+NIKjk+VghRbCJVBBp695p0RuMF5OJXAO71N381deV7xhwO
	 M5gfa0ox1pNI57rS03EtAlEebeq1ccPWkyDmac6LLY357NzLTlLYnwXvv0rmQ3S7VQ6f+
	 Y1oiH5ICn+/v3+kVIBVtL/SjMefwh7lIo98tlP21PIFgyChd3KVtWjOUa3y2TuzBTX1hT
	 jkxrLCLF2/jo+zcBqJeYr8Lp/K92uFGdprGVTi2mow4WBldYxJcquJcmaix9tfmGEnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5887606A32F
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5887606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-3874cf36e63so4335046eec.0
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=Eh7sES1veA1Q4/Mg7K8f6hRUD8Ve4R36PNRsSmAolqoWlvxBQ1flya4gWRvEPPwF0g
         OZgcdFvPPUuh+XqpuTU4U/KTpFrn9npRmkwYl8fwRLHQcImdVtIu+Fw61E8ql6k5tmto
         O1MAr3K0BGuHeCHHFRnqnszgccRsSKQKLrE5vQmuHlWyjiWgQDZhvlECLUI1pOEav31/
         Nl2Y8E3IRUK4KSZuYAOJlqZ+ifiUo9/O9fs7aQ6QVXKqSXPaJ3F8uSnDJfYfMavpoDKG
         NZDP/8cubCg8B5OXrp+keDHjKiPY1noPHSxgCYW3kDrNqXUAm4vdOaVXsrcuelqqs+6I
         S42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=f5BFIUxfLX08rnZxda0oaJuwlKkfLEcDIO+oCKC1mEbA0tVDSwdHnCoP4TMDFY86U1
         43tSxUvZndP1Rv8d04x6dK1164hT0sixuMbkKhERg+1KsdJXgAH+4x2u7QhxAAd4odXM
         A/BtS7MLuQM7J0qkgduL0/O/68Dk1akGCh2x2IaOcB1Dp11Lsi8v9h+dSr8DF7WuB/rL
         uETZjisSzln17JTaN0KeqTqhpxP9FUqLbBTQmHNR1J/1DWPfX48xCMprLXDFsrLFGV3E
         SWZfHqwDCCWllYWVq2YK7KXXqIXJdszqXeZVJblWU3BzQt3R6ZVRg0mbmu5afz0BRaZc
         qoOg==
X-Forwarded-Encrypted: i=1; AL+hErEcMh93nYCPlwn1drGhSXyQXZmPJmnVRKTdjqXRNJQygvsff/JzDmw91y5K9ZEZivkQcGOhqwN4Rorl@vger.kernel.org
X-Gm-Message-State: AB4q+uFQA4JfctxeX5x07Zz8UklTzy/OXALbn5wbN4o0uZVwQLtHiLnG
	MUrt87eBDv/3+Ax/OrgiBoBYFdTE8pbtAJeysVxezKmBSrbZZpYYeTr1uvyJx1pMutM=
X-Gm-Gg: AZFdTZeNMPO42eBw7ID1KT1ecxB7/4nbWdpE8NRy0fxHFotHjdex0kwxql7cgziBM0d
	+KyDclbp63wdx9felqNsMvppfiN6bYxtxBgulJPfk7RG202WboVywE8bM56q6jMTrK5nx1QvjSR
	O9FEe0dUyTQqRo3UGiL1BvXBgeg/gdeQu0eS6oCD3hhneSDZKFarzjk6z+H8Pdm1AhSyUZheox4
	RyqyambeI0M9VbX18MExefRUjEjFNEQn82UC1r2bOJf9/tg/oGamrAmsP+kiinpuCAkMK/UeOO5
	EpTEbUX8o0joGP+ZLnXjPxRVFzKRXILi0XWMlZNiXquixWBVDqpqFnU/qGOGV+q6Nw+sc8MmtzO
	xz+K4C5WNZQHfl0z4FrOrBowH3dsaf5VxZMThNHDkC0M8pgDeCMXZK+K4uRKIm4ntF2AQBZFCot
	9CUww50ziAOWSVU1CbsvqCRsIlzx5KCitcq6IfDdw4Bp6G2/X2QE5TY5YQX53GlHD2iPZtfzJxL
	/XFWKZEMxbRROndmSam9aueQyC1cqPVs5nYsV27ccFsAvf3SN9sBb/VwQHuCrLey8O68i1yw58n
	5kCAoW4ov2XLApg282oiX6VHrb/fBBvfJW1BYNsO80qYdjh9zZGzG0xm/iZGezxm4uMc
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

