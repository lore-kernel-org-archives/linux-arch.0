Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796139935;
	b=do0BRrajXqtu6B1+4CoBcfFBH4y6QVZcJJqWPSFH68IzX0lLGaTf4buTGrZmJXAcZLST
	 tQ5OHZSdw1i0UA/blQtzdOOw2bsFl6qPwZzpnK1Up5zfhTe1n1I4fQSC0qGHvxCW5FdeC
	 ywfJUrTcWcTYrnJI0ghewdoU20ipHlUnq9Bxeh0k8jENhDGjJHMp84A1TExlnhAG69Mge
	 r2MqZH+CcqvDaYKQ7qseFvjArm7mzUoNG2AFpEWe6V58K/roEP6g6dyCCCHQRg0ohgw6O
	 pmUVSrw8k8julmJl9sygnXYjk9oFnpuCKZtiRiElk5ZrucACwpqw3p09XtCtAid8fZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796139935;
	h=Received:DKIM-Signature:Date:Message-ID:From:To:Cc:Subject:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=/frlHG0+qCCcPheGsDGnAmLuwT1uNAEU0HLvCL7J9fw=;
	b=YiGI/AL2zyCXIl8yitRTDtXyyrCnS8ehoU5rB/ZFDiuK7icGAbLE4cfb+YKFJkEORgxh
	 /8AJn6KVye4qnqLdO2joSRj/PtOH1mXEzhBNVPeFG+xjdgZLavzWRYvytZR/+Yoacp8Fg
	 3aUr5wngkZSNR4M0SEGduQgnSkwhzaxaNOKt2vzHyGNnTzhxVgLXzLTMtmVS784fgLCr+
	 j7UlcJfDVq7IovRuQeRk3U7I3iJO6GuV32gKcuPHG/5ebBHM7Asd+Ub64tOjUjXpokvSo
	 CtK5vJjdD3iuWLiKhvZM2t9YX7DQ5lkdnmaLVsBmHZqgdKUPFEcTTOFWeAunAmku6vw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVUs0406;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0BB0606A31A;
	Tue,  1 Dec 2026 15:45:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kVUs0406
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E28461F00893;
	Tue,  1 Dec 2026 15:45:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796139934;
	bh=/frlHG0+qCCcPheGsDGnAmLuwT1uNAEU0HLvCL7J9fw=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=kVUs0406bejcPPp+v0fkh20LNNWh1jBy17d3IShC8gTqDuqUm/aYqM6fwtpsjErS7
	 QPlt5PElB6sVTqSO2l75gCwhWRHEPIKk3UIS54oN89S6kNZiX65D2pwjNd36Rx9egC
	 377y0XIJI/EG3W3lQkhIx5yME883R51gYwFIiQbhbzrQPseZpVlMJ7XGRQe/Np4Zre
	 1Ed/PcchV8e1e6+HhWBaOc5+7vuM+awOLaV1XuJ/OKqWGAM7Em6XMbrhV4Z8r4pJqR
	 28sC5Wpq3QAv/92H1LJkkKr5AVZBmjvKz7alMt9+QfXbw1XbwDcaRHy+pdJIguWrIt
	 osx0GJUeEe0IQ==
Date: Tue, 01 Dec 2026 05:45:33 -1000
Message-ID: <b9ac3c605d744707ebf12e14ce07223f@kernel.org>
From: Tejun Heo <tj@kernel.org>
To: Cheng-Yang Chou <yphbchou0911@gmail.com>
Cc: sched-ext@lists.linux.dev, David Vernet <void@manifault.com>, Andrea Righi <arighi@nvidia.com>, Changwoo Min <changwoo@igalia.com>, linux-mm@kvack.org, Andrew Morton <akpm@linux-foundation.org>, Mike Rapoport <rppt@kernel.org>, Ching-Chun Huang <jserv@ccns.ncku.edu.tw>, Chia-Ping Tsai <chia7712@gmail.com>, Dave Hansen <dave.hansen@linux.intel.com>, Andy Lutomirski <luto@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, "H . Peter Anvin" <hpa@zytor.com>, x86@kernel.org, Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org, chengyang.chou@mediatek.com
Subject: Re: [PATCH v2 mm and sched_ext/for-7.5 2/2] sched_ext/idle: Skip nodes without CPUs
In-Reply-To: <20261201091829.16311-3-yphbchou0911@gmail.com>
References: <20261201091829.16311-1-yphbchou0911@gmail.com> <20261201091829.16311-3-yphbchou0911@gmail.com>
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
Content-Transfer-Encoding: 7bit

Applied 2 to sched_ext/for-7.5 with the benchmark paragraph dropped from
the description as the numbers depend on patch 1.

Thanks.

--
tejun
