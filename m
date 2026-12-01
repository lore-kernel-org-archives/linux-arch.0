Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796123617;
	b=uhmteW21xB3O5/ezNNom/YJzO7W/cd4iPouabGfT3PmBgqVJ+7lDge5aC/5FmLIpcLlX
	 mxgdo7j9RABN7SrxLeKqXjVj+dtyeEa+oNMcKzq6X5aK+8crui8sOcDtyxc4E2BLwU9hn
	 0SGxmGl71R9B3ERdCtwBGv1QJzpH74+ZEmup3wrUe/08uZeMrGKH5ALJQ8z+RQ8SVl1M5
	 f6EZwsYaG99SnAVXrb43WT59nZpxdrKLHs8XpXqENhF4MpyWEV6IyFwthxhJsEREAbXva
	 KeErTNoGQXc1Cai7DcNJBfHIOZO9G+LF//WF6/epio339b7Tcr77B3zV6cE0mcElqYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796123617;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
	b=k2EyPJKxKYuD6qZGKvA4EBnEUq9+sPZlzg+kOjozLhLFn70d5waZT2+anFNCf07abLZh
	 uBfWSm5z+x96wAdSKKXKa0N/DFZqjepIfxfUvy3NC+9o094c/jN1uIbUdjl1DGqc55Cow
	 kJ9J+B+YAwRHg7lFpBC7kaVlnmY+wJFL3zPsAkWjOZvV2o439JR/WmAcj2J2xQan0ww3Q
	 Fs4UIiRYALJeH6cH/bTwC+lNfDGOsw7F36mddBAkFS0vwoar+CyqfSml5QnEUwenidb2H
	 9gI7D3Yw8eOx5SEpHgwMjQv4xRxlyhPyr/QALXJ2FQJUk+BrO4scsdpFhZ5tNcHiEMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY;
	arc=none smtp.remote-ip=209.85.221.52
Received: from mail-wr1-f52.google.com (mail-wr1-f52.google.com [209.85.221.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CF19606A697
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 11:13:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0CF19606A697
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZhxyI3rY
Received: by mail-wr1-f52.google.com with SMTP id ffacd0b85a97d-4ad6219f7d8so10593509f8f.0
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 03:13:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796123615; x=1796728415; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=ZhxyI3rYfK6NLinxd+DpvfGnAIH6gox5gyyZU7wepBblsYMSfAmo+6N4yHVQBqJ5uJ
         egspR5zGGyO4weOYZ64SWeqqEVjHqH13B6EaWCjLZiB74loungX/74pYrabzMX946aq3
         Vfh+1Q6tcUwdvQS1HrpSrY0sb11RVbqiJLtpSLPb2KxGd4JksaNm01VdaAW3fv4SJwIC
         ZOwr7X4l+mxfM7J1VcgbmczXrUQ2MNYbjdlG4CrYH5C4EqI5IgJs407Lfj35dfty9JIE
         mEcg/YCNPKvyK/NUupJReb4SE6DHixLCNpUVQcVBjvTOBV4Za7OdadfnfJUM/k8/8Jiy
         LXrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796123615; x=1796728415;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kBfa8paNeBC24cqCtrlukq7uOrWMPUl0r1k2wqRDM8k=;
        b=diBP6O/w9VlKuCfFU9SRchpxtz7KmSFHsBO3b0RSxI+iOPMLC52lBV6hnNhf9b+t6J
         baZ1QtjWBnEoq99IbaiicPTiQDGAZ9JIuApu+X03Mrx2aZHpyA7zmhS6jQn5t3JAVYR/
         y2sttqqtqgEwM7vKX/dDn2fBIwfr92F6fpJ/uLs2frgWhocx7lmFCJdXmUDKzYUYM8Q5
         ZUHA3EuGpm6tuSPSVOuhdpKQ91l39Old8inV5H0dFXajDD4UpJLFcVvJHOwcFC8LrurT
         8DHLQ+4GK3mgRUQ8pTpsFDMnmiqfRv2M6BcWUu+vDI5M62M8m9SF05G7FnyKVbxfpI6X
         zvDg==
X-Forwarded-Encrypted: i=1; AL+hErH3Axw07bY2Osnsi8o1g/+oNQNzGmojMlNxvM9HKKRcBIk5c17p0o+ZtLltkljuQ76a3/XFIPrHdf7i@vger.kernel.org
X-Gm-Message-State: APuU4Z9yaj0qKUObD8ZQ4dl8mVhtpQLgAx8+Zr8ar5d/DEIDAs9SFnKS
	JVq1rCjCMzWOoJ9yiiZ4U3elrRdWNFxc0cXSQtnYeuY47sNogfgPX+dy
X-Gm-Gg: AZFdTZeXx31XZfAwmOE+GXPZgN2AFw6RT7fj/08+d8emX10WlOfr3VJF84vyUO8meFA
	K5u6S3JifEd482K87DO1XwKZM4uRuhIgitESmgpJMi28dK7tB0ZMn24+FuVwQVJr2DEPAElOnu5
	ep/WknazhYB7kmoWwKerRLtewTrvVigF6xGNAhtXcE5k6QviifVLGzAVhhC3Ox1ijKGgwDgROzY
	I3B2NoL/1G6lKWkQYkAM2wETMP3VgLV9Kj0A9+EMsb0q1td7pEE5p8InZkFEAQoy1TEDv3JqJBK
	dmIOwLBW8ntH1zgZZefBFiTCP6WZkktfdyv0ESVy3KQC4fX9iRy5rq031f268UFMLgLAnrfpBSL
	Z2kQ8W9dJWiVCPW/lZtN/Azyyl4qaqF8ax2aaorC4f2Vig3eWw8F7QKWs6dDWszd/fBPoCur6j8
	C1SN8tvmRrr7xojgeeKzzefwdzBvIR8bESx1HnITuRbJ7kdJ3QRDNoj2z7hO1BaA48AkQP9rTHy
	5AAco56WQM8IMIHJ2s+LH5eGW8o2i4AfY+epJ03PmrKathGx/MFBx0dwddJ6yBUBuLq4mcn8jm6
	prlDHPNRYj0dOjHoe8A3bil90KVFk7copKGoyS3YmInUnBkfjvqvwg73xfZLUZOq
X-Received: by 2002:a05:600c:6749:b0:4bb:8508:7fb3 with SMTP id 5b1f17b1804b1-4bb8881c3b3mr666940575e9.11.1796123615226;
        Tue, 01 Dec 2026 03:13:35 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bb884b8429sm1584104195e9.14.2026.12.01.03.13.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 03:13:34 -0800 (PST)
Date: Tue, 1 Dec 2026 11:13:33 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 live-patching@vger.kernel.org, linux-arch@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linuxppc-dev@lists.ozlabs.org,
 linux-riscv@lists.infradead.org, bpf@vger.kernel.org, rostedt@goodmis.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 tglx@kernel.org, frederic@kernel.org, paulmck@kernel.org,
 catalin.marinas@arm.com, will@kernel.org, maddy@linux.ibm.com,
 mpe@ellerman.id.au, npiggin@gmail.com, chleroy@kernel.org, pjw@kernel.org,
 palmer@dabbelt.com, aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org,
 daniel@iogearbox.net, andrii@kernel.org, ojeda@kernel.org,
 kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201111333.2bc36726@pumpkin>
In-Reply-To: <20261201042201.3199928-1-song@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.38; arm-unknown-linux-gnueabihf)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Mon, 30 Nov 2026 20:21:39 -0800
Song Liu <song@kernel.org> wrote:

> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> functions"), every function marked inline is also notrace. When the
> compiler does not inline such a function, the out-of-line copy cannot
> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> be livepatched. 

That seems entirely reasonable to me.
Anything marked inline is really expected to be inlined (even if the
compiler decides otherwise).

David
