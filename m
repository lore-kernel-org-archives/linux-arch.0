Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833703;
	b=nbLzx27Yj/AA1adtgfhiSc4xlZPgIE2Uk3GU+obbPfIE391y3iioqdl6DGxGh5NcX3eS
	 mER//uR8ZsO9cfwcy1M9lm34oAzCr8OvT0D+j6KXIIFDdyc5Bc+f/pxoHCYYyPBQeEfYh
	 k2ZG+1wplwfZc2bIEebxGbYGlNlG2OJrXaM7VPxYwbrKDaxA88hT+OczVg6LIl1YCj0Li
	 RJFeN6aXLJgAthk23JgsDXeBj3S1JFilsqnIjnZFBCPTiypUV57I6QSoejxAtJcU6ccPK
	 tugq0zjCLxU401lZjI7Twj36aoeaTID9VOrpvPxKjLZkOMBmLQd9HjjfJemQyhdtCjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833703;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Rspamd-Server:
	 X-Rspamd-Queue-Id:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=DS6z522xrRyz1WOdD+6YdQMZ74a0BCxj1GnJtwgIXmM=;
	b=sXNR/nwwRFT/4bdKqd3JWu1woAYkqHdgEicOuDO6usYotgj+a9Nrnk5U+rY2ds6plNzy
	 6sAtwty2ZvLqGw/p112ukVdkf6gnUTvYMPq+dhAK/MIz1DXh2ICbtt43kBjnJbCFErmiA
	 SpfVxRhENScU4vNLRtavO3vMndRomks/c9jWAIPdy5OwSAPHVzWd5Xi8oPXNN8fwWydQM
	 BzB7tcryiPeL/WR5MwC1pYgyhU9k/N41tZ7Sr32A8S8UDaVdNfrQqk+29GoGAYuFfEJx7
	 ZDaj4yyEFqqafnFILBSV59rPgjNMsbozey+V9oGTHj85O82fbPE+YVjMhxK48biAQ3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=L4e5jvPL;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D1A8606A32D;
	Wed,  9 Dec 2026 16:28:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3D1A8606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=L4e5jvPL
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8330A40466;
	Wed,  9 Dec 2026 16:28:14 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 37AED20026;
	Wed,  9 Dec 2026 16:28:12 +0000 (UTC)
Date: Wed, 9 Dec 2026 11:28:10 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Song Liu <song@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org,
 linux-arch@vger.kernel.org, live-patching@vger.kernel.org,
 mhiramat@kernel.org, mark.rutland@arm.com, peterz@infradead.org,
 ojeda@kernel.org, david.laight.linux@gmail.com, kernel-team@meta.com
Subject: Re: [PATCH v4 11/31] tracepoint: Mark __do_trace_##name() notrace
Message-ID: <20261209112810.023c2c0c@gandalf.local.home>
In-Reply-To: <20261208212023.2149318-12-song@kernel.org>
References: <20261208212023.2149318-1-song@kernel.org>
	<20261208212023.2149318-12-song@kernel.org>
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
X-Stat-Signature: hympwf5s3zxejk95btupcttw9w5ngnse
X-Rspamd-Server: rspamout08
X-Rspamd-Queue-Id: 37AED20026
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/gH2v40kF8lkSj44bDamG/4JX+9UAL39E=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=DS6z522xrRyz1WOdD+6YdQMZ74a0BCxj1GnJtwgIXmM=; b=L4e5jvPL+jslm4dohSIBkrOe2DLFejacMUemUS5VderB09FARGDPHkQ1pNsno6unSqFvsDAIIjG9Ux1HDHoRWNdDJGRF6Jgc7eOlhaW++oGikOYSLhq768YM1FPK6NaE+eOx8MsTymSlXE9sNLA6moH2TRHMHHdOW+A+wbAPl8A=
X-HE-Tag: 1796833692-263545
X-HE-Meta: U2FsdGVkX1/DNYKp6vudyAWeVhfvtUz6iO9lyx530h5OmYf3Nz1XbrqTmTyvH5Iisg0XL65Q8mo9OXzzLfyM8jS8eohvP6k60dC9TTD2jhGsQA5ARW+tyG03FA4AVoCmhAqewrZDjE4vRnxVwMWAkqp0SgZYVt5U3uEZNRjTRZU0mWWLN28KIwIpNFdH72adn3c8gpEJGf8s/rfUYahuHn74f7s+sp1sJSWOVFs2UNYhVN83pg8D7Hf+cnqlPYC/7Q48C55W+reNBAUYOFtQZgZga0/oOzpgm6nzt2GuZT2dbMORfgwaS7YG8ZkqHAFUEf9gVqVT9bEO2V/Kf1kPnWQkPgFCFWsT

On Tue,  8 Dec 2026 13:20:03 -0800
Song Liu <song@kernel.org> wrote:

> __do_trace_##name() takes the tracepoint SRCU read lock and calls the
> probes. It is called from trace_##name(), trace_call__##name(), and the
> notrace rust_do_trace_##name(). It is a plain inline function, so if
> the compiler emits it out of line, that copy is untraced only because
> inline implies notrace.
> 
> Mark it notrace explicitly. No functional change.
> 
> Assisted-by: Claude:claude-opus-5
> Signed-off-by: Song Liu <song@kernel.org>
> ---
>  include/linux/tracepoint.h | 4 ++--
>  1 file changed, 2 insertions(+), 2 deletions(-)
> 
> diff --git a/include/linux/tracepoint.h b/include/linux/tracepoint.h
> index e0d838c9ce93..1cd18b56c0a8 100644
> --- a/include/linux/tracepoint.h
> +++ b/include/linux/tracepoint.h
> @@ -308,7 +308,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
>  
>  #define __DECLARE_TRACE(name, proto, args, cond, data_proto)			\
>  	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
> -	static inline void __do_trace_##name(proto)			\
> +	static inline void notrace __do_trace_##name(proto)		\
>  	{								\
>  		TRACEPOINT_CHECK(name)					\
>  		if (cond) {						\
> @@ -332,7 +332,7 @@ static inline struct tracepoint *tracepoint_ptr_deref(tracepoint_ptr_t *p)
>  
>  #define __DECLARE_TRACE_SYSCALL(name, proto, args, data_proto)		\
>  	__DECLARE_TRACE_COMMON(name, PARAMS(proto), PARAMS(args), PARAMS(data_proto)) \
> -	static inline void __do_trace_##name(proto)			\
> +	static inline void notrace __do_trace_##name(proto)		\

I actually do not think this is needed.

There's really nothing wrong if this gets function traced. If the user
doesn't want it, they can simply add it to the set_ftrace_notrace filter.

-- Steve


>  	{								\
>  		TRACEPOINT_CHECK(name)					\
>  		guard(rcu_tasks_trace)();				\

