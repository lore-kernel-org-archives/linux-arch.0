Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611158;
	b=BtJiQsmCX8TuSOxdk0DmQIlYaltm6o3tdXXfM54sqVb0QBunrXKf+/bwYSK4FBJcdEzb
	 FwT/AgZhQF6zYfJC5ryJcWaG7qP9Opzegpllkvr1daSKQzwFyGN1pQ7uMSp8fduMDHEXt
	 Ih0Jv9Z+xegVRF6zIPfSzqZDtZUlUhmxw6yvalAyamDBvFXN6Lp28QcGEK+FJUEcLmY7Z
	 VWSyCDBGumxIud8RdPozYX7KOhZ693pV4WfztcKOtfAQYX1caxVefnX4ONaLctFogZTJ+
	 z6RU5i9U6XdFcYvxnqjeAHQdG8g68G91rzdwksF29CoLHY66d/LvOpvV3ZKX5ujg7lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611158;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
	b=cg5H90mO/lGNmm9NC1QJxtOQijkQ5qywLCLZ2RGYrotNxS3JJANChcyq4TZMMQZw/PhC
	 p5VL3aDsfg+IMlRRI0YHpQy9CekwqZFqzPZLR70hKbaDMKVZxfRIT9UtFVNAmAhXfFiM0
	 A0Mx9lk/PtShxBndRjtFNwesA5Wgtsix6sklU85SbwDFnuapZa20TbOU/qnFgnMJYZwoj
	 jGCZtJuAvE4sQm8bqtCypVCrCovB/F8RP7IZlGR2zgDXDZPFvEyXd1+T59h/x02tu/iIc
	 ODCgrUhQW8XPTkZB/ZFP2xUiyXVvPb/+Q8FTBciTddBtDXJf5Un2plXIjMb1B6MPfTQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ;
	arc=none smtp.remote-ip=74.125.82.44
Received: from mail-dl1-f44.google.com (mail-dl1-f44.google.com [74.125.82.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC96606A321
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 02:39:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC96606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Ah6YsvxZ
Received: by mail-dl1-f44.google.com with SMTP id a92af1059eb24-1a2761c69fbso108447c88.0
        for <linux-arch@vger.kernel.org>; Sun, 06 Dec 2026 18:39:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611158; x=1797215958; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=Ah6YsvxZ3gF0GNbV6/52qGz7qSJyFWc4WCJxxxzPOqSkOa0pc0y9hMg8omPrebsSEu
         2i565tOOTbuODGFtoXauyScnUCWECxgGbdeNIMAmoCsOy97GY8/e6vyDSOtY9Mxp6j+d
         pob4V6d4Koq0s9g2xcCmH3XaVoMYmrNJxDEKiEr+Qu5cBC9o5jT1SvRzDx0NPreNNBSA
         cNK2WZ6iGvXYLJ1URemuCIsOTWAS6vyYtjV/9cuPS4EtL96kutFTbVDVq5CSWxAuDA4T
         K642QYgJ/7G93nhrCjXpj1bHS2916Uyzr/AzH+oLQKDKPw3B5Bx3BRrKTF3GUtSQO6Rk
         K3KQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611158; x=1797215958;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=fBWC0Qj2xatogLPccIvah1GhZNBdWNLHS7523e6+g7A=;
        b=fLVupl5v2xvWhmRi9prfTPVfdYREEF6/GCMeXU87l46OkTn92HbdAsfMHa8n3J5xhe
         AsOEdSd2UoZQnkPD1otjs0F7m60FRpjGoQ3nWTK6RVNCuc5NPZmze8DPcowvdoO0A+qi
         WQotAwhJKksroY0OsUYzXVyrSEgvF4t7qdM+MNV0B0XdBkp/GI+K+VZsZ1E80TtnI+9+
         N6IO9wqD5EdFL9g6HMFJelJTX2bFNdxwrXm+tlgpXg9E8XI66lEInZ+S4gIxGlglRlyK
         M0N3CGVz2CXasJm/dz9r2tfeceKKbGOJASk82Yyoq6UaeGEdSRrKA8nTg96Fwf71ve7C
         r7eg==
X-Forwarded-Encrypted: i=1; AL+hErE/lb4wpySxSmOEhS8e/LZoM60INs8Q9Z7uWEs9ak8AzTilqxWt6uKUECTkDKr3e8MLg4V11VTIwi5H@vger.kernel.org
X-Gm-Message-State: APuU4Z/MYhgO08ZJelQeh+kejTglKj1XSPVTv8fIz1fTlE8mN6OWuUIz
	i53icZCTxu1X5R21YWmH+2kXx99mMGA6L3vB1j+G7XgQsa9/bpoyhSiw+QS6YE3FdwU=
X-Gm-Gg: AZFdTZdiVzqaYGy3/b6QmXqBqLTC/jw5+PYPLLsNocm50PRWHzptsISOq62nb8wVVrT
	YjdvWHr558kBWeR584GeBEWM8JLP783jhohQq5cdI8DIaxAXAmw2Gioc6Lmfdvttq7yDXc22PDk
	GJ7vtGYbIs6NRqFUaOvi5q1IV3qn3vcXUtwCc3skAmzITRuRj+0FIw0YE9oIXlMj1HPcWVQOMv+
	X8817pTMLQrj4dX8gra1V8uS4SZNcxE4ATIzU4+4cUWOgYb5uyGnsbZMGzj9YK5dPmQuxB/rB6I
	gvXtOQ8EHtOTZgZyEy57wd89gZ8DXesvqpiDJWXV+m8T5BAwJ90kpi+n2hUVrXc0HWH8VbKFJwn
	We5AxnfG1Je/CCmKXIwiOwppQKF3PG80mJhytOuwjWJlufZwBDAryOSe9E00Ec1F1LvxWHe6Ut/
	/n6xIwN/C2PWewLvzc9d+xkVAlD9GgOOLZNjtrysuI1HgROYUpHiUBUbhF1YuXLp4SkFmgvC9pR
	ZGSdILe3kcmX5MCulX6UzDQ2DsiK8K0rsVCq5O23yUCRoPGn9yPxceVfIF5bzNjBoYE7nngq4gv
	Xi/G2uN0XvyXR73cYnWbtXL9HyR50i2cobS61JCbMKP42nZfS0yCE5PWR9daChCgyiwe
X-Received: by 2002:a05:7023:a4d:20b0:1a7:78a3:bda8 with SMTP id a92af1059eb24-1b5d70f8d2cmr8782114c88.27.1796611157603;
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.39.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:17 -0800 (PST)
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
Subject: [PATCH v13 06/10] riscv: implement preemptible this_cpu add_return operations
Date: Mon,  7 Dec 2026 10:35:49 +0800
Message-Id: <20261207023553.4591-7-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to add-return operations.
Use the common add helpers and value-returning wrapper so void and
add-return operations share the same atomic implementation.

Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index b31bcedbf55dd..cda5c143a7cdc 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -286,6 +286,17 @@ __PERCPU_8_16_OP_CASE(or, 16, .h, |)
 #define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
 #endif
 
+#define this_cpu_add_return_1(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_8, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_2(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_16, pcp, (__force unsigned long)(val))
+#define this_cpu_add_return_4(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_32, pcp, (__force unsigned long)(val))
+#ifdef CONFIG_64BIT
+#define this_cpu_add_return_8(pcp, val)					\
+	_pcp_wrap_return(__percpu_add_case_64, pcp, (__force unsigned long)(val))
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

