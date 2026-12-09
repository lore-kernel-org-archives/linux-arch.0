Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796825786;
	b=vYIH9xeWc1Etz0ApvG3wFF4hIMsmTdd65Ck9WxtJikr4OxOQeC0C6zHUeVfWBlQ/rOTP
	 xW8UaXzKuJIb4rfJURuMFm9rYWy2dHvwp+n/HfYAVInDdsFEJYSsWJT78s5mTEz+vHlom
	 d0cf7PwA1nUdEhRuPZ+YGF570Wc12G+hkcz9aszi3WMCM6po1ZYLhprL7BukfLmtA0jFt
	 2A/x0Y4UPpzI0R0WV0JfHgtO8Y19i85AuDqiWkSCXdYwS2pSI+2Y5woh0kjOoyt3GWfcs
	 38w6ew/uObKhTKz7N+JZ3O3WJXJCl5mloBNFNk9FwePL0B/9SC617+K/AuB71qtSg+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796825786;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=710FxVJgONJ5ZqO2JKHK/9x5gVGgzv6Q5J9K5OZA50U=;
	b=iYWWtHa+9la4UNnSR01YpaGyoool9knQjMn5NLmHMrtBKDm8rbc8/OzBNWeQdaui7MR7
	 /YDQnTs2s9K9x5FWmxCg0EQaePrEpcLCpGk/XyjLyJFoY5pogZkqa2G8yzJWCE9uMIfOn
	 cAbW8hqXjO1HZhh5lYO6ctUnFPvwXKe8Ev1VUzCi7qqErShJtB8ldRae1HYgJWcIoZzzl
	 1+DQ7Dsnnlx+2ZvUlEyuSVl9/pIBLTgwCH5giNOFsNc/RtCLNqa+uz+nHT/eHsZiNydEB
	 PkwdSFCN4kKyxaqRIy8RPuvoMTR6Kv3gbdJ6YOfkwkfX0PFTZqnKRgm+29zdAqWpzow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dWRG9+eh;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E10F606A336;
	Wed,  9 Dec 2026 14:16:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E10F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dWRG9+eh
Received: from omf10.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id 576C51203E5;
	Wed,  9 Dec 2026 14:16:23 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf10.hostedemail.com (Postfix) with ESMTPA id 1DB6535;
	Wed,  9 Dec 2026 14:16:21 +0000 (UTC)
Date: Wed, 9 Dec 2026 09:16:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Subject: Re: [PATCH v4 19/31] ftrace: Make function_graph_enter() and
 related helpers __always_inline
Message-ID: <20261209091619.53be45af@gandalf.local.home>
In-Reply-To: <20261208212023.2149318-20-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
	<20261208212023.2149318-20-song@kernel.org>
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
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: 1DB6535
X-Stat-Signature: retbx5hg1qrkaibdf5xnmfyn1zkuhuhk
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19PK4Kg5UXsCnlIRQJAdRZ7TjqI5dVH9Q4=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=710FxVJgONJ5ZqO2JKHK/9x5gVGgzv6Q5J9K5OZA50U=; b=dWRG9+ehbLi0KVLbmWhH/KyVBWz9ZrcB/rPzP6HcE+HpOhDTHTD9T1pYAG/+M8HptET4qqFbrqEbgjYN2ZNdMIuzn1oUHH5VMdR6wIudsOlLnCvmyQavip/jECczHn2J2RPlR3+oCwXM9RtKmfS+3lqK/x7HJQ7oNvUTO4ccDyI=
X-HE-Tag: 1796825781-343404
X-HE-Meta: U2FsdGVkX1/tCx2AzT8xOO/atf5YYB9UdghilsaNVEs7YP9+Eh9DKdR4UGEFMVvU/5sXc+ds+dM1sEjJsXMirPs2+e1zn9KrdJHn9Wallml2Je+FjDQRDd5Jw/nJ0iChFO++/8q+MXZK6d7PtQiVaUoZ+BSdNMBYIi8O3YGYH8R/vCwbPA6HYhemAu11cEgJiNDiEwdTBbJq3pFfzMQ5JKXKbbephpCifaUcpIWGYVv+f0fZP7olP40s9nZIe8RKaviR84md0zVu2z4NSaG84OlPIFBs0sgo4bRULwTTDK4modJlHDxqW4q5UzJ+gXgWG0Wej71jN6q1fFCSwNA2iUJbWS2wW6cP4orDU/E4LnuPfUN4+2FeiDWQ5nMgDfgBQM3rlXQy9g8XAZPwAn0mtw==

On Tue,  8 Dec 2026 13:20:11 -0800
Song Liu <song@kernel.org> wrote:

> The architecture function graph code, usually prepare_ftrace_return(),
> calls ftrace_graph_is_dead() and function_graph_enter() before
> function_graph_enter_regs() takes the recursion protection. Without
> CONFIG_HAVE_DYNAMIC_FTRACE_WITH_ARGS, ftrace_get_regs(), which ftrace
> callbacks such as kprobe_ftrace_handler() use, calls the generic
> arch_ftrace_get_regs(). These are plain inline functions. Most of
> their callers are in files built without ftrace flags, but the
> function graph helpers run before the recursion protection, and an
> out-of-line copy of arch_ftrace_get_regs() in csky's
> kprobe_ftrace_handler() is untraced only because inline implies
> notrace.
> 
> Make them __always_inline, which implies notrace. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
