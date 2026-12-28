Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427499;
	b=taIYalcDGlny+VVVG7pkT+hzPpK6Wjz4SLC6AvTYeLke3tCyd/hR4k4dbLumZcobi918
	 2nOmcOnUpKwBZ9dTPr3QqjmaTnmMJ6PChYpQhTm71HbEiQnFt4ISSKzaolcYsnAx1kkIC
	 ozZFI/PUMwOwYRnEGZN1xkZKJWSjITV7FcImVt2BfjGvwoFJI2WQbequjKsMEFrZ/AVHg
	 ZaCAKyX3hMk8bZXnX/dKPpJKv/12Zmpnuh94YPCo/62vuZGO7WeP1+Ed5DS/8xXT1GKOX
	 PmJrCQXBHZLKVXoawVoYPm5w8R/85HI4Y+n3VIhvt1480Z1uRNLQgw7fOzei/aiO+8w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427499;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
	b=rF+lqUvcDRhWPZvJ4BAefnyapEJF0ZeYP9u7Avh0R0aLTQjiJ7IAK1uoeUdqvcgcP4g6
	 /0lWqeWVHEksee4wGlOhgI6x3Hf3XozCyO4cX1aeRi6MagroL6gSFNMUADz0B+YGpFaM3
	 O/I1+6A2Cqbsx94CZpQqssUCXyVWm9PPnxLcItPfUOFKK37oZibOPxAzp4Ij5bhtRsKWK
	 flUIDL69500jbVqMINy5IpEumNi1eGoUN4JIrTpC4t7ptzBMRcjkgltRD9Td/GMWx/eEV
	 hZ/wlXJfCNjCkQAEb8l6yqKq3wFyiLiiy91J1N3jlfTfR46dhQuuhnF/wdJVsTtk5BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rowland.harvard.edu;
	spf=fail smtp.mailfrom=g.harvard.edu;
	dkim=pass header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB;
	arc=none smtp.remote-ip=209.85.222.177
Received: from mail-qk1-f177.google.com (mail-qk1-f177.google.com [209.85.222.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E245606A682
	for <linux-arch@vger.kernel.org>; Mon, 28 Dec 2026 03:11:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9E245606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rowland.harvard.edu
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=g.harvard.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=rowland.harvard.edu header.i=@rowland.harvard.edu header.a=rsa-sha256 header.s=google header.b=IIgFwuGB
Received: by mail-qk1-f177.google.com with SMTP id af79cd13be357-94c9138f7edso634716585a.1
        for <linux-arch@vger.kernel.org>; Sun, 27 Dec 2026 19:11:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=rowland.harvard.edu; s=google; t=1798427497; x=1799032297; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=IIgFwuGBjllecckXIxTrum0PYQAWjngFKvkO896HOtgtFT1LvHPiwUU2jsXR8iWoW5
         8zIw2Jgv4osD77PZKU3wh1be4+LZJcrKsEB13QYKcbh1KDaCc/IoSfVYbPlxzkHZmGQx
         BlfeiWmRKqvt+6nHbZZ49SAs3tw1HZn5XQDrhiFNLbvnMyZl2jDeG6/OTXtPq/5mMNUH
         Kj4/c7r1YybOgOUpy1k2SGZFhVzIBf4pdyuwZREJk0PV0lrnipEZsntgQ8/O/6WmEx7q
         XNP3H7md9cki7JYQa1CtiLnayfOPfqGHB4MhsD+PsH2nF0sqE9XN1eq/4bgDyOE3vtfb
         NdZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798427497; x=1799032297;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KwQ9iulr8z/YoJTKBPYMYTId8dHcvqZdGRx9rXFJuI4=;
        b=hatP+LyQaVlFq7D2y3+nOpPs2ng3ROA2jqiU/tIJxmruZuuheD1t1Y9cyoGwAkVsVy
         DBhqcg4qDP2i/PrEgE5qm724B5/aeypOlkgCfruneX9vGKWzO0s6dDGKLOKifCTon1BD
         +ZhMvDxgmdBMSCDEjhmGdpFL14uscNXS1hHzFY++N+IMFba+86E557KKDyoa0KTk152z
         4XunLb8QLlgaMWgEjqGQoTUX/ikYVke523tfyOpvHAcYOqjzvPy2R1JJT5VxtsV/N2us
         4alDWO9wQ5KWVUKFUtisHqnRr9hf2BGhMAcb3lSlgs1SnI0ZeKLAkFeXDOlo9X95waBC
         yFlw==
X-Forwarded-Encrypted: i=1; AL+hErFtFOIvpw0WKcbKFB1G/ywN1wIYejRNzvF4/oc3La1Fh8jpvzsPK6TRkzAu8g9NYpCUQ+D7lfmZFZ7P@vger.kernel.org
X-Gm-Message-State: AB4q+uGFiBpKz3vyFoo1m/dSFW7At/xbBqWw//csR0+ToMEf2i60gDe/
	oyqoY3MaZV2a1mQYWynAdVkDfOsN6S/50PuFgdQoqpChDuLL3bkITKAbJNUx3LfmHg==
X-Gm-Gg: AZFdTZf1hKNb5jfnvQ2nb0zYvwLLlf4bnRzpiH9oMwNfH85guK959mySk9P0MlUqzVF
	s7jXPAhAQ60/9IJZaKorf4oHhBGNaxcF7TZRBn7yXAdxibKwZE6K1QLpss3XB5qeRGEDGgS1Stx
	c6v2+sGER3BHjOe4Mv/DXCvGX99wp89v+jWZLl679ixxKxw0WReToiGLorFTAQBnEtD43jQcPzx
	PQVVURyRwBuwaOFhd/DxpqvxkYywqPIKULEgEscZVqBs1YGxZXtPF+P15qfk2fb5hCy+gdTPdpW
	5uzbpQ//pTpMcqQXvJpPulPOc29iY6TNi0SS4jIOPWI9hb9aurUF6WKrBaKy7xpG6qnfPjZilpV
	a9QMEaQdjquPTEDqD5F2cLktGxqgeKa4R1JMK531U98duv/UZCYvzMkbodOPj9Be8AorQ08PeD7
	gDIqdY9qTM4jTPrsxHq/ew80yOb2CRzFfIKc8urhEH4aEDXVQZwS+wo+GatU2IAfdvfV1IXjw0M
	M4ZlpVBHD+OEqBMH267X+IAr7WcX2/yVl4WdJqJoQNPKbJ4A+91/cVx4o8qH7pV/QxBcaNR93RU
	iYQO1+/Sm28o880y+QPwh8DLYwsCx6D6qT9esEw+092GsTBGUwk=
X-Received: by 2002:a05:620a:2a12:b0:94c:b4e5:a911 with SMTP id af79cd13be357-95627842395mr3151530385a.8.1798427497356;
        Sun, 27 Dec 2026 19:11:37 -0800 (PST)
Received: from rowland.harvard.edu ([2601:19b:d00:161a::83b6])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-951dfbf101csm2085666685a.32.2026.12.27.19.11.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 19:11:36 -0800 (PST)
Date: Sun, 27 Dec 2026 22:11:33 -0500
From: Alan Stern <stern@rowland.harvard.edu>
To: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: "Paul E. McKenney" <paulmck@kernel.org>, rcu@vger.kernel.org,
	linux-kernel@vger.kernel.org, Andrea Parri <parri.andrea@gmail.com>,
	Will Deacon <will@kernel.org>,
	Peter Zijlstra <peterz@infradead.org>,
	Boqun Feng <boqun@kernel.org>, Nicholas Piggin <npiggin@gmail.com>,
	David Howells <dhowells@redhat.com>,
	Jade Alglave <j.alglave@ucl.ac.uk>,
	Luc Maranget <luc.maranget@inria.fr>, lkmm@lists.linux.dev,
	Catalin Marinas <catalin.marinas@arm.com>,
	Mark Rutland <mark.rutland@arm.com>,
	linux-arm-kernel@lists.infradead.org,
	"James E.J. Bottomley" <James.Bottomley@hansenpartnership.com>,
	Helge Deller <deller@gmx.de>, linux-parisc@vger.kernel.org,
	linux-arch@vger.kernel.org,
	Frederic Weisbecker <frederic@kernel.org>,
	Neeraj Upadhyay <neeraj.upadhyay@kernel.org>,
	Joel Fernandes <joelagnelf@nvidia.com>,
	Josh Triplett <josh@joshtriplett.org>,
	Uladzislau Rezki <urezki@gmail.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Lai Jiangshan <jiangshanlai@gmail.com>,
	Zqiang <qiang.zhang@linux.dev>, netdev@vger.kernel.org,
	Arnd Bergmann <arnd@arndb.de>,
	Christian Brauner <brauner@kernel.org>,
	Akira Yokosawa <akiyks@gmail.com>,
	Daniel Lustig <dlustig@nvidia.com>
Subject: Re: [RFC PATCH 0/4] rcu: Order initialization before the stores
 after rcu_assign_pointer()
Message-ID: <33e532e7-3c75-4fc9-b5e3-b42369321419@rowland.harvard.edu>
References: <cover.1798403086.git.mathieu.desnoyers@efficios.com>
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <cover.1798403086.git.mathieu.desnoyers@efficios.com>

On Sun, Dec 27, 2026 at 03:32:22PM -0500, Mathieu Desnoyers wrote:
> On arm64 and parisc, the memory model allows an RCU reader to see an object
> before its initialization. The reader would then follow an invalid pointer,
> and could crash the kernel.
> 
> This needs an updater which does two steps in the same critical section:
> 
> - it publishes an object with rcu_assign_pointer(),
> - it then stores a pointer to this object in another place, without
>   rcu_assign_pointer().
> 
> rcu_assign_pointer() orders the initialization of the object before its own
> store, but not before this later store. These updaters do the two steps:
> 
> - RCU lists, when an entry is added and the entry before it is then
>   deleted: sctp, nf_tables, mac80211 and TCP congestion control.
> - RCU lists which are also read backward. list_add_rcu() alone does both
>   steps, for ->next and then for ->prev: the namespace tree.
> - rbtrees, when the insertion does a rotation: xfrm and nexthop.
> 
> Only the list users in networking and most users of the rbtree were
> checked. Other code can have the same problem.

It seems that things like list deletion have other problems in addition 
to this one (although this is a particularly bad manifestation).

For example, suppose you have an RCU-protected list containing A, B, C, 
D, and E, and you do:

	list_del_rcu(D);
	list_del_rcu(B);

Naively, it would be logical to assume that a reader traversing the list 
could encounter A, B, C, E but would never encounter A, C, D, E.  But 
the unordered stores used by list_del_rcu() do not guarantee this.

Maybe a better solution would be just to use store-releases in 
list_del_rcu() and related routines.  What do you think?

Alan Stern
