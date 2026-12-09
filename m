Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825106;
	b=QVMLFpkSWApaOc69C2XrC9QLqX2PUKDbh7am2MZ0STGtxIUQxTe1ICpTVP/CO9yA/iPY
	 oDFppxTJoJDmn+1aQfangg9+CQM1dMDeNQNlBl0d0xzB00ZHFLZOGmkWdXAurSSNmu0XG
	 T+SGPInToTqpoGbE3s5++3D53Xj+8FvEip3+rd1zde6dHow8aNY8LKJPPiIlFvVNuKZ5e
	 aOxK2uDnBiOVW7w/tfijkvrt7OJ6osc4rSAfUqTRDBhG2c7gjCACtNXP9QBezsRDfAlg/
	 3ZdOuaLLVxU1g5No4GDRCdUgCJ1iy0mkP2xWl9ccONZ44C4lvUOfprJeKkAexDmzwDg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825106;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=O7VElbkQrHAXR5uHvbhUZC1BD2aixeeclWvFD8STlZs=;
	b=YhZoX4S3EyFdR1YhkWKrqBaWMYfUyj7RWLA9iQvfJICxtotYFdpT4qNd/XZxSC089gLx
	 CIuk+yDFVDFhJXjOtlNwe7vBmGuyscbSp5HhhPyoC+sH0hzYW4vHIbH2pb4pa68tlVhOY
	 bqzS14/uoRHvxm25+i84FkR0iSeGDXOKzc5yWk70TSfCN1LtbtFxXC7RqPgzanWxzSh0F
	 yaflVXJ/vNQMAC46A6I1pSiyRNtugfCeFwSdcOcjKVfacvL2SkniQ3tbWeA2+iuyXfty6
	 mogHGyi5WFnbi+MVSqHEinz0H9+ayXSi2rpz9dde3oxErpPqnkdBaZn6t/vnYSfsAvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=1pJVT3QW;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76EF0606A32D;
	Wed,  9 Dec 2026 14:05:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76EF0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=1pJVT3QW
Received: from omf15.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 30D71C0427;
	Wed,  9 Dec 2026 14:05:03 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf15.hostedemail.com (Postfix) with ESMTPA id E262E17;
	Wed,  9 Dec 2026 14:05:00 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:04:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Subject: Re: [PATCH v4 17/31] tracing: Make the tracing_gen_ctx helpers
 __always_inline
Message-ID: <20261209090459.74da6bf6@gandalf.local.home>
In-Reply-To: <20261208212023.2149318-18-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
	<20261208212023.2149318-18-song@kernel.org>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: E262E17
X-Stat-Signature: cqi4g5yc7bttenspd1qg4ckowxzgh6p8
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18VYIKeyUfz0oRMvHKLa8yr6ApAAw00HfQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=O7VElbkQrHAXR5uHvbhUZC1BD2aixeeclWvFD8STlZs=; b=1pJVT3QWvW2L0NpMIZXMTqNQD6ff1s1yZ8RtXbthRoueU26Ki5XTYftrCNxmsQOhT3bPx9BpcdPiTwRZKu/Fg9yWVeJCR4ByXVsFys2E9cQM9GbqFt/avfLFzH5BYcuu0ztbCbL4S4s7DfbmK3bOyt/EWtAIu1BJiTiFZ2mcPG4=
X-HE-Tag: 1796825100-7875
X-HE-Meta: U2FsdGVkX19dtu3BOf8VxFq8pGYX5YCt1UZnyGkeTEApLb16SQWg4MaU4auFAKS24bDirdSNZPWRXgeRnRs0Q+GOzNR2x+yfTKuGhQCkAEM2pcXSz5IEcWOi3yrZbxeJ6o/JUXr1cBsX74+fcNIOaIJAKTvSQsMJh8f/rnWWGFjRkkP1y5W6KrtXemExf6uC7l4g4w4jukl/u/ujtdYSRaVR6B7l7+FAFmKnn5dJE8WW/yDbfHptgn+QvZMGqqwL8v7ysyjME/stNBKj63fKjiQAWO63Z1Vky4DnOQu8xP3BW9GeLvcJH8/Qzb7hT/8l7S8FZRnEkHn5FyeJHqDmy6+3TkACnVWfbchejAGKj893SC7KKkqXRUiRF3ZEo3k1v/W9FBgiO760WbAf7fISuw==

On Tue,  8 Dec 2026 13:20:09 -0800
Song Liu <song@kernel.org> wrote:

> tracing_gen_ctx() and tracing_gen_ctx_flags() are called by ftrace
> callbacks before they take any recursion protection, for example
> function_test_events_call() in kernel/trace/trace_events.c, which is
> built with ftrace flags when CONFIG_FUNCTION_SELF_TRACING=y. They are
> plain inline functions, so an out-of-line copy is untraced only because
> inline implies notrace.
> 
> Make them __always_inline, which implies notrace. tracing_gen_ctx_dec()
> is not called that early, but make it __always_inline too, for
> consistency. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
