Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796682152;
	b=Pl7H4AprHnW3hKAliLknsv/gwQUOzi2H8XE5KG18LFx+ynC5p3lMEbWl+unKMQaJU/A/
	 gyEtxc83vEVuBsQiaVFBO31gIOtRE2GfvaZn3CUTdthXyAopcvds8yL2pQk8/BmIbDfeG
	 HLWOxUDQ6TGHJXdfEtPuzQiT2ze91g2C77Y1GPEDxOFkuPje+QJjhxL/VkdDUeaD+TUTF
	 BwnHaLqnwnb+E3kmSau8gpVGx6L62bzSuWuTZuFuySz6oBlgr2CYyLNGdqDVxiYDwNls7
	 9PONnBqkKO4t13DNjDaVMFBOJc6b7gEjQGCLxnAsh20FLNKu9We3EmHqPtKAFVO/zrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796682152;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:In-Reply-To:References:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
	b=PsnPPoQnBRQ78wRXki5yabPIVjlsJEoespcf9rnngd8SKbp9+bTV/Qny0b0TF7Zq3p6I
	 ImJ+Yz0RwvcaNFSTrwCfj5dBM3+TmBs+1EVXSJOMJVU28Yp04AKFPUYZuaBNZ8qVGn4ch
	 ivo4t/RYbgV+p3DXFbmROBfYLyYrnK/Sv2LmUmX68Vth0wwd3ePM25MvQAB2ACtJsZa9j
	 APseTmgbNlXxZXgUEfUIe2OPBkm6qiE7gLACFryc486VBokvoAS6CrgqugFtV5gQBQvo9
	 iRmbKRGq7gcsp/kNLAnhMaD38ov46265FlzNIUpZNVVpMxLSxagj+RCdG0lmxFJbIBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115BA606A688
	for <linux-arch@vger.kernel.org>; Mon,  7 Dec 2026 22:22:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 115BA606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bVtpEDEN
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c84abcb549so3254167f8f.1
        for <linux-arch@vger.kernel.org>; Mon, 07 Dec 2026 14:22:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796682150; x=1797286950; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=bVtpEDENLB7GacjU6J/qRcwjPB2Yv+CH+///AQe2Y/lq91dIWYTZMmAr4PthY1oBmx
         tZoh0fJoKMy9aRBIJT0C2swwFtCssMewFq64yGj1RL9ZpBpl4Pxy5BcjxXWZLMvMWIbG
         /gisaAN0mBlJ0I/yKeR6Jj0aJ2/6moVRfQ6cvNwElfGkOKVV1Fx+pmryJRs6IwFbYFeJ
         h6cKgAvN/xj0V6/xzsCsXUC7FHlWnY39/FFWigi3R2T4TsA3VuinsQzc5Ks9bw6wYsza
         tbMufrBZdiuGDx9WJyV7yyVHgodKfK4qpJmJLEkuQGOoInHFX+s4a3HDokrhhqr+tgfK
         IUzg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796682150; x=1797286950;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vqSvHJr9VxUkTlvZKWl4mILz3hlRxVcXYYPL3RSU9sE=;
        b=Ox7c9OIahgyJUCniDkz/VwEE92/6uCU1kcyO+4zPlYw9YHHvcJIbajiPvcuHA00jd8
         IfRetqnPSGQ3rhjZ0nL3pShrYAbzJnEsMeO+QVX7qNNILxQm2UNLjB0BMZtufZfMuCTw
         K6sOvHJy+xg+EHK/LTryGr6TCCOpbNbEYFnpP/Kj7b1rtFJ9GhvuC3EYJIuGllLUVLUR
         zwXOPnpeOTVx1KaO5aMf03y4mLADqQcwayXIvX4b1klpry64yvlNuiseITzKIoKJKJ7r
         sgyhqKZeXgiMncmmp1qTHNEYGig1oESVJFNfxuOgYxyq4lyMi9o2FYro917KdItTbesz
         F/Qw==
X-Forwarded-Encrypted: i=1; AL+hErFRBMg4tm8OwTw7q6zhogynVmSCqxH2+BFRQW7R9iXswmgVscIX4ZLsM8pmCL7B19qERuuNyuz0wRzj@vger.kernel.org
X-Gm-Message-State: AB4q+uG2bV8mki2UpAB2+rCEiY0m9+iijQmdstQd7Wt2W+Jb1ph/NKlP
	Wh+rT/I9WhLShaHvqg0dtWKit2dFPeug6okmJQ8eK9S1nOzGwrf50H3H
X-Gm-Gg: AZFdTZfDkckcYW/Zc2EWY0z9wVOrf6AtPr7FVk9VPLq/GmrWVGYyjhC68AHjaqDfo8L
	oAAa7Lr1kUuvLM5Me0+IrDcXqfUApXo5CYhIJqQahVqiOFrCTQznbvUyA5Be4fQIq1LEKtOYngq
	+Cz1SxQ0ABOENbXkiCdpNoUNK1ElEQbD8A3LenoBLaIfLuqmy5RSJ4kiSzi46oH+TIygRNR4gmM
	lFat0VSZ6G9qv+Gab1CTmn6DIy03krVQOH+1c+ML6UMEL92BbSS7BXyUuPtTUMyuxuNiqJq9jJe
	knC2h40h6ovST1RfXfLduob+8ojS2Yl62pbNKhZg4b7BBzH1rWwlg+penZFtbM9Z4t1VIXDE5Td
	qRsgXc2K1wY6rG9A0jdNs/TUDq5nP2VscVEa6TRc4hui5ElK907iX4hNbgrVnChh8EBoV5nUiZS
	slz160lEnHvTOVnXcVgeuG/I1zdX2gnzjvEAzQYpfCcpVNM9ISfQ/vRMJXnM/NEIJ+Fbj0gOmY1
	6H40CDwoGEo0Dj7vPvIGc+YKVLvk7HRSaCYPIxOIztkd/32GsSYQNW+yVOsfJX/QQVH5Sub2Lp2
	/thN2toQfVnJO7Fjv08LzvbIfX98rYbX6sLDnS48VLBiWqi+VhC3QtlukshGg5wZ
X-Received: by 2002:a5d:6f18:0:b0:490:88e5:92d6 with SMTP id ffacd0b85a97d-4d1ec63441amr22736891f8f.49.1796682150328;
        Mon, 07 Dec 2026 14:22:30 -0800 (PST)
Received: from pumpkin (82-69-66-36.dsl.in-addr.zen.co.uk. [82.69.66.36])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8ac3sm25251606f8f.13.2026.12.07.14.22.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 14:22:29 -0800 (PST)
Date: Mon, 7 Dec 2026 22:22:27 +0000
From: David Laight <david.laight.linux@gmail.com>
To: Mike Rapoport <rppt@kernel.org>
Cc: Heiko Carstens <hca@linux.ibm.com>, "Christophe Leroy (CS GROUP)"
 <chleroy@kernel.org>, linux-mm@kvack.org, Adrian =?UTF-8?B?QmFybmHFmw==?=
 <abarnas@google.com>, Alexander Gordeev <agordeev@linux.ibm.com>, Andrew
 Morton <akpm@linux-foundation.org>, Andy Lutomirski <luto@kernel.org>, Arnd
 Bergmann <arnd@arndb.de>, Borislav Petkov <bp@alien8.de>, Brendan Jackman
 <brendan.jackman@linux.dev>, Catalin Marinas <catalin.marinas@arm.com>,
 Dave Hansen <dave.hansen@linux.intel.com>, David Hildenbrand
 <david@kernel.org>, Gerald Schaefer <gerald.schaefer@linux.ibm.com>, Huacai
 Chen <chenhuacai@kernel.org>, Ingo Molnar <mingo@kernel.org>, Kevin Brodsky
 <kevin.brodsky@arm.com>, "Liam R. Howlett" <liam@infradead.org>, Lorenzo
 Stoakes <ljs@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>, Michal
 Hocko <mhocko@suse.com>, Palmer Dabbelt <palmer@dabbelt.com>, Paul Walmsley
 <pjw@kernel.org>, Peter Zijlstra <peterz@infradead.org>, Russell King
 <linux@armlinux.org.uk>, Suren Baghdasaryan <surenb@google.com>, Thomas
 Gleixner <tglx@kernel.org>, Vasily Gorbik <gor@linux.ibm.com>, Vlastimil
 Babka <vbabka@kernel.org>, Will Deacon <will@kernel.org>,
 linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-kernel@vger.kernel.org, linux-riscv@lists.infradead.org,
 linux-s390@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
 loongarch@lists.linux.dev, x86@kernel.org
Subject: Re: [PATCH RFC v2 46/54] s390: remove set_memory_rwnx()
Message-ID: <20261207222227.0c03ae0a@pumpkin>
In-Reply-To: <axbcpoFlFd0Rrliv@kernel.org>
References: <20261126-generic-set-memory-v0-1-v2-0-723f1e33c3d8@kernel.org>
	<20261126-generic-set-memory-v0-1-v2-46-723f1e33c3d8@kernel.org>
	<20261203104925.77590A0b-hca@linux.ibm.com>
	<axF9BESVLl_aMnLm@kernel.org>
	<3c6ff1c3-817b-4417-acce-90a1b3231a89@kernel.org>
	<axasUJOknSdOWZfc@kernel.org>
	<20261207154905.27838Ecc-hca@linux.ibm.com>
	<axbcpoFlFd0Rrliv@kernel.org>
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

On Mon, 7 Dec 2026 18:19:50 +0200
Mike Rapoport <rppt@kernel.org> wrote:

> On Mon, Dec 07, 2026 at 04:49:05PM +0100, Heiko Carstens wrote:
> > On Mon, Dec 07, 2026 at 02:53:36PM +0200, Mike Rapoport wrote:  
> > > On Fri, Dec 04, 2026 at 10:40:58AM +0100, Christophe Leroy (CS GROUP) wrote:  
> > > > RISCV names it set_memory_rw_nx() not set_memory_rwnx().  
> > > 
> > > True, but the essence is the same :)
> > > And I like RISCV name better.  
> > 
> > s390 would have named it also set_memory_rw_nx() iff set_memory_rox()
> > would have been named set_memory_ro_x().  
> 
> > But maybe it is only me who sees some inconsisteny here :)  
> 
> It's inconsistent indeed, but unlike rwnx, rox can be pronounced as a
> single syllable :) 

sphynx is a single syllable, rwnx isn't that different.
It also depends on your native language. Never mind Eastern European
languages, Welsh has crwth.

> 
> Do we want to vote? :)

Pink with yellow stripes?

David
