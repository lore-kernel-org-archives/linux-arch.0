Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797399175;
	b=qTW7buWaFGGvA8LLxSvMqZ+0TC4ttOVk5j12aTz2OQ7Ue83wWXPKx+vmjkU/9oiJODuD
	 Q/GzgIDRREQZc4WiL4ktA6RZCE/ocp2CpI+LrVAKipiKPFgQ69wZcz493xTMeBKCQGtp+
	 ZJ3EUBqMX21B/SbQpf3SDu78MeyCoYtYiNV1k9bu0kXvVz/KFpo07Vd8UVnyXA2MSO4YE
	 m92UOGUe/o97w2R74povFhle8woj19e8mGXJCUWJHE8a3fiJVcNQZl3zYfMEtJy+OWd2F
	 hg+6dn6aROcnjiveBFqlFovvXCLUsMmXNia7gLsq5IaG7yg25jiEGXbEF629ViOqEfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797399175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
	b=5DrISGeCSrTtpzslcYobKw7eaj9xGyjvUXIGt4TEEc6Z/UqIN1qlKz720Lp15U8+DmkS
	 juiBPYSiTBhXUFJzYN6hAZnXMCI7rVNeAyed48brmL5o0hO2ZNtmNQx6Cy/euGdz+0pJY
	 seB2w157/Vqss2DfB9cDYs+W8TR5Y0oWwwmx21LOTIL+2Tw6wLrUaDAHiZRqsFch37dXA
	 BOVeE18b8y8siRnA0rlyxaUqJ4XDpWFagCJ40rPEQWUKRpJLCU8MGuPPDv47uWwT2ZqRy
	 TR0XKsockw0XcUcKD/tgCl6f1iNhq085/pB1+L4sbZyinlno/Zxhjfb+U2rbHWrEodA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--irogers.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYUlaPCV;
	arc=none smtp.remote-ip=74.125.82.69
Received: from mail-dl1-f69.google.com (mail-dl1-f69.google.com [74.125.82.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4366606A684
	for <linux-arch@vger.kernel.org>; Wed, 16 Dec 2026 05:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4366606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--irogers.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=jYUlaPCV
Received: by mail-dl1-f69.google.com with SMTP id a92af1059eb24-1b56c696405so4180978c88.1
        for <linux-arch@vger.kernel.org>; Tue, 15 Dec 2026 21:32:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797399174; x=1798003974; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=jYUlaPCVz4yR40eTNh7+/VyiqAq0MWxqbFK7SBsQ+oPZF2BN6cObfcej2TT0XmEx3k
         zOxxB6KYKd9SiPkVa5+cjwJACfWWv+3U3Tc/RB8vaOPKS+eeSullHVPruBIg9SLYHBId
         TRb1AmNG/RINLdMquT6ib3aoRVGzic7a9HL6jO2kCJdqqp23mjgVDwFSLFJIjW4295Te
         +PfOtaKnIUTr4SEdaLJzct4SPZ8icfLXGO/NHIki2+JQQutq6qR8oEZH0U7bx9zMwY53
         oRVMzsoAJjU2B25zofvx8viKr+ZycAXAO6ZCgbc0apKHsP1+CS1mzpQhdwGG0PKOnQhx
         IOTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797399174; x=1798003974;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sU0Qp+ykD4ifMrx2Kb+z4ynCadulu/9QJcV155dq+k0=;
        b=iZvOO6HQF4Yq/NZj02Rv8LXPXrQ2ZqhO7lrO5pEMMj9aViocZc1roMdpVl5DnQK6n5
         BP1q5fPz+AzcHWzgedsTuQZ7Cenv5JlsluqpFFUw0yiuYqoSk9Amin+XkASCsySmoVDV
         y/sLnZ4g4oclsuwLVwNyTBc/Lx64wl/rOuPkBAE9F1zjD7uyzNm4evFvwmybTO8qGgkE
         rZN45BdpgoaIy2w/q5TCR0gOc7LB7nahrKLf6RdE8FfgASWmzdrVu9ApqZlkg+T6uaGd
         op2zF8X48gvD8ZD19m4lA2FNfgMAj7NQCVCRP9yz7cBs4Danm3bH+X2uOUoBt85FtwyO
         iYzw==
X-Forwarded-Encrypted: i=1; AL+hErEPMRACkN8EqZMQSAKYybaaCIddzDcRmOI567qI0j3msZdJXaNwCamPBGBJvlCA8Dh9k9RBaEBThUxm@vger.kernel.org
X-Gm-Message-State: AB4q+uEi6D3LM25V/kGJysgl9X9xELBPTRFBP1tqXoi8MhGB6XX5nrGn
	pxT8edCZ037CvEnEt7EZPBF5uJgKJIRW73zEln/PCDX5osmyWbV6ov+GONUU4tSR/sJxCvbVIQm
	km1mRKkuX9A==
X-Received: from dyblf38.prod.google.com ([2002:a05:7301:a26:b0:38a:5ab5:64ed])
 (user=irogers job=prod-delivery.src-stubby-dispatcher) by 2002:a05:693c:2d96:b0:389:ef33:6483
 with SMTP id 5a478bee46e88-38a546e49ffmr2218867eec.26.1797399173593; Tue, 15
 Dec 2026 21:32:53 -0800 (PST)
Date: Tue, 15 Dec 2026 21:32:21 -0800
In-Reply-To: <20261216053228.145757-1-irogers@google.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216053228.145757-1-irogers@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216053228.145757-10-irogers@google.com>
Subject: [RFC PATCH v5 09/16] scripts/sbom: Treat objcopy -g and --strip-debug
 as flags
From: Ian Rogers <irogers@google.com>
To: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
	jremus@linux.ibm.com
Cc: jpoimboe@kernel.org, rostedt@goodmis.org, peterz@infradead.org, 
	mingo@redhat.com, tglx@kernel.org, bp@alien8.de, dave.hansen@linux.intel.com, 
	x86@kernel.org, hpa@zytor.com, catalin.marinas@arm.com, will@kernel.org, 
	mark.rutland@arm.com, linux-arm-kernel@lists.infradead.org, pjw@kernel.org, 
	palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, 
	linux-riscv@lists.infradead.org, hca@linux.ibm.com, gor@linux.ibm.com, 
	agordeev@linux.ibm.com, borntraeger@linux.ibm.com, svens@linux.ibm.com, 
	linux-s390@vger.kernel.org, luis.augenstein@tngtech.com, 
	maximilian.huber@tngtech.com, gregkh@linuxfoundation.org, arnd@arndb.de, 
	linux-arch@vger.kernel.org, shuah@kernel.org, linux-kselftest@vger.kernel.org, 
	acme@kernel.org, namhyung@kernel.org, linux-perf-users@vger.kernel.org, 
	wnliu@google.com, dylanbhatch@google.com, Ian Rogers <irogers@google.com>
Content-Type: text/plain; charset="UTF-8"

_parse_objcopy_command() lists the value-less objcopy options so the
tokenizer does not consume the following positional argument as their
value. -g (--strip-debug) is missing, so for

  objcopy -g vdso.so.dbg vdso.so

vdso.so.dbg is taken as the value of -g and vdso.so is reported as the
input. CmdFile.get_dependencies() then drops vdso.so as a self-cycle,
silently omitting vdso.so.dbg and the vDSO sources from the SBOM.

The same already happens for arch/arc/lib/Makefile, which strips
libgcc.a with --strip-debug.

Add -g and --strip-debug to the flag options and cover both spellings in
the savedcmd parser tests. The s390 vDSO strip rule switches from -S to
-g in a following patch so that function symbols are kept in vdso.so.

Fixes: a1a248adf1b0 ("scripts/sbom: add command parsers")
Signed-off-by: Ian Rogers <irogers@google.com>
---
 .../savedcmd_parser/command_parser_registry.py         |  5 ++++-
 scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py   | 10 ++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
index a48040b2c13c..82ca0f6d91f7 100644
--- a/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
+++ b/scripts/sbom/sbom/cmd_graph/savedcmd_parser/command_parser_registry.py
@@ -82,7 +82,10 @@ def _parse_compound_command(command: str) -> list[PathStr]:
 
 
 def _parse_objcopy_command(command: str) -> list[PathStr]:
-    command_parts = tokenize_single_command(command, flag_options=["-S", "-w"])
+    # Value-less options must be listed, otherwise the tokenizer consumes the
+    # following positional (the input file) as their value. -g/--strip-debug
+    # are used by e.g. the s390 vDSO strip rule.
+    command_parts = tokenize_single_command(command, flag_options=["-S", "-w", "-g", "--strip-debug"])
     positionals = [part.value for part in command_parts if isinstance(part, Positional)]
     # expect positionals to be ['objcopy', input_file] or ['objcopy', input_file, output_file]
     return [positionals[1]]
diff --git a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
index 93787a1cd156..1b0b4371209c 100644
--- a/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
+++ b/scripts/sbom/tests/cmd_graph/test_savedcmd_parser.py
@@ -234,6 +234,16 @@ class TestSavedCmdParser(unittest.TestCase):
         expected = "vmlinux.unstripped"
         self._assert_parsing(cmd, expected)
 
+    def test_objcopy_strip_debug(self):
+        cmd = "objcopy -g arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
+    def test_objcopy_strip_debug_long(self):
+        cmd = "objcopy --strip-debug arch/s390/kernel/vdso/vdso.so.dbg arch/s390/kernel/vdso/vdso.so"
+        expected = "arch/s390/kernel/vdso/vdso.so.dbg"
+        self._assert_parsing(cmd, expected)
+
     # strip command tests
     def test_strip(self):
         cmd = "strip --strip-debug -o drivers/firmware/efi/libstub/mem.stub.o drivers/firmware/efi/libstub/mem.o"
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

