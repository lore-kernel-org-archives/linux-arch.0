Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=34.202.193.197
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438721;
	b=Ff1x3CrzYB2WX9dbxWMasewco9CCkdTNqyVq0qpprSWQDjaU0xsyRh5N4xc7ZVYzSYV3
	 DvJd6wswcwlSgn9C0Ksa4VKO07YiuleTqon7EOS0ZPyUoqSWHFGyyBA4NxVoE8EuI2KLE
	 3jlCipk87wy3T7dTARrX0U9vqpzfCF85b7hpVXpsoYUNK9Ay0qt/2omrvrVbcv3DGLZTm
	 J655eFlUqJbr4SVIh/sSxXPLfrYXvULOr6FOo2sjtxSQpq2yyt/jeoO0xFCxN8prEDWjL
	 sIV1+rtsP9XGBDBaeq8PIWI+w/0wc3b4b/jTY7j/2JGdeIqFwzPJcKL3b0CxktIELMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438721;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kZN9tC4kcRu6/E8YWG+CSRt11wn/FeVBBpn+kRr7KAk=;
	b=Fc3PRlsRp6BoVU2XWOnwiUXflZFYjqczfAqCSpVpSK/9cF5ke1HSwmGeBIEMJFcKKUKB
	 qt55ndJXFT5RwH/ya9cUb3pelG/FEFHVMo6r/iVcb104Q647arX43vRtRo5ftmYGpo2m3
	 6sJU7LGjiGdNrxc+tnL6/Q4vUdL8aG1fw3nFaRWE+3tMh8hhToTBIsfE8uR4HHiHxfPcY
	 dxVJYneDsdTg4cVhH5jv0yDONsObWnw/X5sdLCOzDQ22N9wJ3VjpKT5dK946pebaShqaL
	 lmMqQIH/5F2IuqRmZIg60L5Dk/9Akev/A4uRgJdXgrCjG6dwy62tjH3GlXQ55A4t1Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=atomlin.com;
	spf=pass smtp.mailfrom=atomlin.com;
	dkim=pass header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=bMujiros;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Lv6T57RR;
	arc=none smtp.remote-ip=34.202.193.197
Received: from sendmail.purelymail.com (sendmail.purelymail.com [34.202.193.197])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5F00606A332
	for <linux-arch@vger.kernel.org>; Sat,  5 Dec 2026 02:45:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5F00606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=atomlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=atomlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=atomlin.com header.i=@atomlin.com header.a=rsa-sha256 header.s=purelymail1 header.b=bMujiros;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail1 header.b=Lv6T57RR
DKIM-Signature: a=rsa-sha256; b=bMujiroscUihf3NEkp9ZxGCIHHdc7Fe7dJXD+u5YxMNMUjp7bV6FpeGgrJVcuYtPR1vNOqPS+JpGU8joPnoQjIq6tkGM7lwsXHCJZLh9eGOkbexyQ0Co1f0V4n4WSGC8+cqpE6gQsse/LdW3DWU+z8yR8TA3q0BdWe+uxRulaldSgc3jcWZYsL2hS2trasy4Bpj35gXNxA9ZwlPXLP/chZRnBQWsz/ixUzgDBxgzsYozdjDJbZUjPMLS3S7bmzwU9m2+Y4fU3AvJm4Q5CNT/63ksFTqIwJN4qrzY/rDQRlYD4uwzOLwX+qCxWW3SVPBbqIAyyEx2J1jVmjOmSW5g8g==; s=purelymail1; d=atomlin.com; v=1; bh=hMs8du287DaWThqx1y9U7r2f7xTM6ze7wHw+zc52Qs8=; h=Received:Date:From:To:Subject:Message-ID;
DKIM-Signature: a=rsa-sha256; b=Lv6T57RRKFsfWd2p9cnMfbe9TkteL+dpsmavsrhrKKITgs+gnnfMJoA2eRlejAka4EvUX1unJizSwaf6wbIR1IFhmP5wd2Gd88dL8214UFnw2PFpj3SmiPgM/hyNCVx68VzFz8A+kJNTAGBzMlf3DKbdJ4O1/HO6fxMilTrhAbW7M8VNFVPlRBrhPuSu4JLfL9FEv5gSV8cwMKu8qO45JbhVMulscQC/xkFQ+7CT9Kv+XDp5Ab3WhCLzJij27gH8rKe5QkNiPx8yjOxjGVo6YR72G1aeeKR/4IM2uGiKHrAG8z+vMitygD+i3/LlopBAUW5lWNBMYe5tHjpKkGCA/w==; s=purelymail1; d=purelymail.com; v=1; bh=hMs8du287DaWThqx1y9U7r2f7xTM6ze7wHw+zc52Qs8=; h=Feedback-ID:Received:Date:From:To:Subject:Message-ID;
Feedback-ID: 1802931:67223:null:purelymail
X-Pm-Original-To: linux-arch@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 1769384614;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Sat, 05 Dec 2026 02:44:30 +0000 (UTC)
Date: Fri, 4 Dec 2026 21:44:29 -0500
From: Aaron Tomlin <atomlin@atomlin.com>
To: jpoimboe@kernel.org, arnd@arndb.de, mcgrof@kernel.org, 
	petr.pavlu@suse.com, da.gomez@kernel.org, samitolvanen@google.com, 
	peterz@infradead.org, ojeda@kernel.org, boqun@kernel.org, gary@garyguo.net
Cc: akpm@linux-foundation.org, gregkh@linuxfoundation.org, 
	mhiramat@kernel.org, boqun@kernel.org, neelx@suse.com, da.anzani@gmail.com, 
	sean@ashe.io, chjohnst@mail.com, mproche@mail.com, nick.lane@mail.com, 
	linux-arch@vger.kernel.org, linux-modules@vger.kernel.org, rust-for-linux@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH v14 0/3] module: Extend module_blacklist parameter to
 built-in modules
Message-ID: <4jn4wweentbrpxjcac62gubxhsk6pirtxhf5g47oiqo52osejz@mxaj2w5ib2ga>
References: <20261106164521.116168-1-atomlin@atomlin.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261106164521.116168-1-atomlin@atomlin.com>

On Fri, Nov 06, 2026 at 11:45:18AM -0500, Aaron Tomlin wrote:
> This patch series extends the module_blacklist= command-line parameter (and
> its modern alias module_denylist=) to intercept built-in modules during
> early boot. Currently, when a driver is compiled statically into the kernel
> (=y), the parameter is silently ignored, precluding administrators from
> suppressing problematic drivers during boot-time disaster recovery. This
> series resolves that discrepancy by mapping built-in modules to their
> initialisation routines via transient metadata that is freed post-boot,
> providing a predictable and consistent administrative interface regardless
> of whether a driver is built as a loadable module or compiled into the
> kernel image. Below is a detailed breakdown of the motivation, operational
> rationale, and concrete use cases addressed by this work.

Hi all,

Following up on this series posted on 6 November [1], as it has not yet
received any feedback.

Petr, Daniel, Luis, Sami: when you have a moment, could you please take a
look and share any comments on the current revision? Also, Miguel, Boqun,
Gary, Josh, any feedback on the Rust and objtool respective hunks in patch 2
would likewise be very much appreciated.

With regard to the earlier arm64 allyesconfig revert on v11 [2], the linker
log showed "file truncated" in GNU ld alongside invalid $d references into
discarded sections from unrelated sections (__patchable_function_entries
and .init_array) in kernel/kheaders.o immediately after pagemap-headers
triggered a kheaders.o rebuild, which suggests a truncated or stale object
file rather than a defect in .initcall.modnames.

Since v11, this revision has also fixed CONFIG_RUST=y build issues for
built-in Rust modules (moving struct initcall_modname outside #ifndef
MODULE for bindgen, adding the Sync wrapper InitcallModname, and allowing
non_upper_case_globals) as well as handling __modname_ symbols in
tools/objtool/klp-diff.c. It has been built and runtime-tested on x86_64
under virtme-ng with both built-in C (kheaders) and built-in Rust
(rust_minimal) modules, verifying module_denylist=, the legacy
module_blacklist= alias, and hyphen/underscore equivalence.

Provided there are no objections from the module maintainers, Andrew, would
you be willing to queue the series into mm-nonmm-unstable for wider
linux-next build and soak testing, or would the module maintainers prefer
to carry it via modules-next?

Incidentally, patch 1 ("module: Treat dashes and underscores
interchangeably in module_blacklist") is a self-contained fix in
kernel/module/main.c; I would be quite happy to split it out and submit it
separately if that is preferable while patches 2 and 3 are under
discussion.

[1]: https://lore.kernel.org/all/20261106164521.116168-1-atomlin@atomlin.com/
[2]: https://lore.kernel.org/all/d930924e-17ff-4b3d-82a0-7220abfd121e@sirena.org.uk/


Kind regards,
-- 
Aaron Tomlin
