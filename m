Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796164074;
	b=SgRogBa+9PGIQAvM9zJiUiCtwtbJAXxLFcNYIzOoSio242+yXpQZiVV/3YJRVo5HzElJ
	 cIzZmZGVmgepBlfPkp+ta6JjnLSF88sWdNPrfxbivtUcaU/z2fphpsMpTfPOoF0Kjtiql
	 7IQAWH/GeIFyWfOaY4ACGJ3jjkQ8DrDNF+GTtdv+vuE5/wDszVztTFjk0HEwccOerPQW9
	 OhwwJnFcPY7CtaNy70hPZQ16256Sze674wQLQQDWc9F8iKFhOaFZCKeRQTUsZlNHZ+Occ
	 7XdWOD6zBnUT5MrMmeB7mvKrOan0akSOZ591/tWVeP+PeVd0uRNfv5p+d0z10ltXc2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796164074;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
	b=A6OkOG+DNdj3pYm7WCugTBfp/7ZckJs8LBzj/3VgmbXYG/9s6uVJTasO4cSg3+RnO7sc
	 WHX6SgN+KKLtda3Y4lCVaT3LJi8IUrVJW9T3zeJa+1jG7VEM2irAWBys5e7aRoaiKZCQa
	 odTv0HCJNBOaIYkLDPche9KJCe6KIRbtDjqTNArfRfm/arvTCr9/W8uXYeCuG8GNNqZ5n
	 APX6aVWpcGdR9Icd6ekEq+ONybz8bFoU6uG8wMH16GYQpQjkGeFVFHnAbgdK0SofGs+Hv
	 HPs3KVhuost5+AuW9so9LiR3n/YWK5I2lctic0+QeBa52ThrRDz8Xg3tD1UtJB5dkNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC522606A32F
	for <linux-arch@vger.kernel.org>; Tue,  1 Dec 2026 22:27:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC522606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=W7ateiUw
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-498f5fa4f70so10441220f8f.0
        for <linux-arch@vger.kernel.org>; Tue, 01 Dec 2026 14:27:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796164072; x=1796768872; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=W7ateiUw/FUsAdT4l8ZZDCo6yXOsUnbWw9sScsflcQXdy1sXI0letnYUT7YeUybec1
         Qis0kb6FLlE/+GAWEycv0ioDDrXdFY0UpG3LElk6bwC7910ksLvreHaubkJ/4WGte4Td
         Odj197C/Hpt3p0bbl1hkHwmizw53c9YAhaWlBfexxrbc+mCN0TimiVQC6XYxNW6c3T3m
         KFpRUSOmZPrGnMDl2hieKFxPRMsYIoDxSB3xRqAF+afmdAoyDx6aw1XYCWsra//o+154
         Oy0x559mw4xf/2Ywll3B6MnRmdW274rFzZN4jTfEZOiQyQngkcRbTRB3yD7NGRgjcaUq
         8Wgg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796164072; x=1796768872;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wbj5JqWWV4jdn+f1XdTY4XISElhgx/9zPO0xmRUXTuw=;
        b=pXg6oqeNpcPtBoqHtZKhHbxLkktA7zftr9c83beqYj99vc+3+a3ZrhlEAoUWBTeJmy
         o8d9hjiye2joI8T815sWmagwCOue6QoWBEo2+LSZbHG3h0JtKTRy3YN16IIedDmibnaE
         v1ZSBItnaidOfVyWrH55oJJ16YB41S78Rw8gqQlmQTA9iBcAzth5mzhD5seOXlA1SWGb
         VzHPg9FrQKBgUlO3ZKNmbiE1zdylamq27uJS8fikVE8raq6nlsM6YPMTcsZDtYBu81lG
         gpkDPDCCy6RIzTK1m75pyugYwWCs0MXxFPTSGgBVzKh8iNfL27iLsSmyh2IxygLpPZ0C
         vVTQ==
X-Forwarded-Encrypted: i=1; AL+hErE4DuOePTzjgbjELmEzEesd//fZuiL07IHa2mCPITsUEdZ3yhOBC2HEmp+C/cI0BtKjVQHS/Dj0TLCf@vger.kernel.org
X-Gm-Message-State: APuU4Z+qnSeepOuPmrAWhxdESnGujwH5A3xeH/76qPlz+OqSLx6nMtav
	LBKqci+NYR/d6lhMFwYfsN7C52ZQ9GIW+4BL+I0rbFlxEqFe50ksAdEt
X-Gm-Gg: AZFdTZdaj3yH/M412cc6Xn7d5U8JELS7uop38oSyl2zknTjYIKG7p2r9mBvmJy6gsr7
	suP+BJGXe5HJRZf9YXnotK/ehFZeLOxs/rnMQRuZsp7dxJNZUHdfnS8RkUePGHVXoEPALP/JPbc
	OXJaOQnnksk7KL3BZh1QUV6ZlB5mD7oMrnhBDKAho+TsxEYpKGF1c2KX4K0enQ5kjrn6nnDG+5T
	5c87Y6lsVXi90bAYkTKZE2omiVaf0u24NEzVmV1eD6vcGrnJC96hikyc/dbXzGxsLV9KOyLDjhm
	4IBSsYaIbhFE/vbcukYz7+KCu1huKrJ2FJP4CxWZPfKc0GixyLL2U/TFhAA+zplzVCP6XNFBOM5
	7rNiHfMlfyxm9+P+ZmClPu9JEN8z/lNLn8DX62GLozw4KD6wAzsqNcapoDJcjY9gGdFVIY5VOjZ
	aNX8zeUBcCFiIjJZGWzCdiHWHWlIpwinJCEdT+NO+IpSeQAvivLpAUJhzCmsZxIt9QW+T4CqQr0
	hAUhFMgNK8yfZ8QTNtibNBKwsC1G2XX6jCQZBPmJUBBt03X6tlQBjyhSKE+zgbPkU9mKnxVH+Vf
	WQ9m7/7mYurPM1L6d6YnYLWYLBTuNJ3CVv3xpPFg3SUkXSI7PbeAs8ZQtfFDeHCw
X-Received: by 2002:a5d:5d10:0:b0:4a7:f82a:7f6d with SMTP id ffacd0b85a97d-4abaa9769demr80962224f8f.6.1796164072148;
        Tue, 01 Dec 2026 14:27:52 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab6c61e53asm80687526f8f.59.2026.12.01.14.27.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 14:27:51 -0800 (PST)
Date: Tue, 1 Dec 2026 22:27:50 +0000
From: David Laight <david.laight.linux@gmail.com>
To: "Christophe Leroy (CS GROUP)" <chleroy@kernel.org>
Cc: Song Liu <song@kernel.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linuxppc-dev@lists.ozlabs.org, linux-riscv@lists.infradead.org,
 bpf@vger.kernel.org, rostedt@goodmis.org, mhiramat@kernel.org,
 mark.rutland@arm.com, peterz@infradead.org, tglx@kernel.org,
 frederic@kernel.org, paulmck@kernel.org, catalin.marinas@arm.com,
 will@kernel.org, maddy@linux.ibm.com, mpe@ellerman.id.au,
 npiggin@gmail.com, pjw@kernel.org, palmer@dabbelt.com,
 aou@eecs.berkeley.edu, alex@ghiti.fr, ast@kernel.org, daniel@iogearbox.net,
 andrii@kernel.org, ojeda@kernel.org, kernel-team@meta.com
Subject: Re: [PATCH v3 00/22] Move notrace from inline to __always_inline
Message-ID: <20261201222750.5f97992a@pumpkin>
In-Reply-To: <c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
References: <20261201042201.3199928-1-song@kernel.org>
	<20261201111333.2bc36726@pumpkin>
	<c031cef6-6796-47a1-8465-9dcf2198b479@kernel.org>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 23:03:55 +0100
"Christophe Leroy (CS GROUP)" <chleroy@kernel.org> wrote:

> Le 01/12/2026 =C3=A0 12:13, David Laight a =C3=A9crit=C2=A0:
> > On Mon, 30 Nov 2026 20:21:39 -0800
> > Song Liu <song@kernel.org> wrote:
> >  =20
> >> Since commit 45959ee7aa64 ("ftrace: Do not function trace inlined
> >> functions"), every function marked inline is also notrace. When the
> >> compiler does not inline such a function, the out-of-line copy cannot
> >> be traced with ftrace, cannot be a BPF fentry/fexit target, and cannot
> >> be livepatched. =20
> >=20
> > That seems entirely reasonable to me.
> > Anything marked inline is really expected to be inlined (even if the
> > compiler decides otherwise). =20
>=20
> Obviously not, see commit 60a3cdd06394 ("x86: add optimized inlining")

That is just because some things are marked inline that really shouldn't be.
And they are still marked inline, and the code author probably expected them
to be inlined, that patch just lets the compiler not inline them.
It has also forced a lot of other code be marked always_inline=20
I remember the sheer amount of object code that some large (too large)
nested #defines generated on the SYSV kernel - inlined bloat isn't new.

David

>=20
> Christophe

