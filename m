Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.44
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797270229;
	b=QVWvBFF+OuuM6RtsjlEjCQHgC8xn0iQiHEMenbPURppOC2y3+7TltVl5g5kmPPUYa1l/
	 T09U2/+2H4M/CLTws6nGI8Nc3f7a7mgWohwdHJk7OpzYXJ0kw/agOdNvqbZbw2g6TQjY3
	 FIgc+k60Mv3aymaB4vF7Zt8mL7ekh71FFdDXlLx5ikyDk/+FUGd89CM9mhk4ulWQoVWAi
	 LQk+8gJG8EjelIO1Bw5d+hzTEWznfCA7EDg45Y++lIVGqvpSg2C95+HcDu6njq5GBW+/7
	 cQazimQniQ24Byiu23U0fFX/08BPa34QNmI9RoHN9/RNZIIET+cQojK6MRFs/1vifSw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797270229;
	h=DMARC-Filter:DKIM-Signature:Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:Content-Type:Content-Disposition:
	 In-Reply-To:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=H+HhJa85Nj1bbauzZ8jFjSs/yMPGkhhuz92u781d420=;
	b=kiQlfLaqT1LT1nFEmtqrw8ZZhNCJ46d8ub5Uad2oHzt/Wjljbu33DNDG+AkSwI7EnCB+
	 ys4ta8jn4I/uvuFKAzM0WVA+yB4vivXCdaWfoDzuFYuUdlZPkR7FKcg9YxZH14mNuK2tE
	 cUsK2XCP3ckYigCUS4m5u3VgGB5fsI3qA5Rbb5G5iKD6clg+ZWHOQldjx4I8bjElqLWhC
	 zh9VQsJDuo+py0VdWpOnYYlXsFwXylC8mnxd09DPZGrTrfpOvf0zOWRfrCjx4v7B0Dgl7
	 T0nyMzIFb4IARsIz76WUpSEScKA6pkedh5rU37l1dIxbU8s31OgCVC049nk6tgPojSQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fECepQOt;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.48.44
Received: from MW6PR02CU001.outbound.protection.outlook.com (mail-westus2azon11012044.outbound.protection.outlook.com [52.101.48.44])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99B85606A327;
	Mon, 14 Dec 2026 17:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99B85606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=fECepQOt
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DCJNu1I+stBhAV+xJ9TQEh0roGVf+wwH6186dtHy2c+Oz/9suVz3x4iY7BNtT72lSnrTSBx3B3BIrVY3oHWdJJR6vq8h9MLFvnMivuo95FgIv/VLSkLUdVaaF20U2xN4Qawdfd79bSGKfX/COvthgqmYQyTrbvaUerhDloJidyIab0J9YGjtgFUa1lnKgZH5TYGRIsZJrZVnWxbLMzIkvW/9AMRlcn7IlBXzFrXvexAl/yaZNpfaWtnFNmZbyiLVqB8BHX6SpQ0PbYRXF14gqzCCZ5Y2ZDbvhhPR96dNsnGNyJVwPURsB4/nPi27ooMEnB3oXtW/eKE4zgAr+MPDow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=H+HhJa85Nj1bbauzZ8jFjSs/yMPGkhhuz92u781d420=;
 b=FXioR7lFj4pRuD1ciaFlNyCY5012eB0xZHn3y+pyipq5sE6GVLpogTQINVJfxJBvcasU/R4o1CfGlk1wtwDZY/Je+XCHDJ5dzmb0jsxAvFXlIeWRM8TAQqIsI3pVyAbAZJncVj4CSY2ZHbEEFqh+cBb9s8yEs3pKy9fOc6hXZU/DALrmprp7M3tfr3LfPypz5ODCl53oWnrCvaNs9SJ3l5CXC1g6O9BLCgnWoXWUicCdV8yVip2hUS3PBw0r3tCJvxS80lhS1pQ8gKGeWb82PGs6Ilh2UF8nc1IFvjZqjOpzod9msrWfLdUOGuFUKRybV29L7KXYom7tdgOizc4C8A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=H+HhJa85Nj1bbauzZ8jFjSs/yMPGkhhuz92u781d420=;
 b=fECepQOtbZjGDNbX+mPvhK/2FaR/9sVpudkn+dTPekNu7ub65gYnakSULvfMXKP4hG+9R+djLe9C/pmug+PUZzGyKWvA2BKEJjMLZuzKhpu6qz+lL7H2TC0MwBOZ7SP+wxfi6JLMfMsCZKn5ElthVVvVUpGfvFetHGKWDzWrx+Sq7MtD7sdA45BfU/Dl7BqVyb/So8qTXD9OxSdTqf7z4HXCgMFmY/j89AJJaAZyPUllHnpPVRydk7r4sgMFq9898gtQF3zeQqutKh8y73MPk7cdHR8tV4TwysHjXcqKCayiQrCh8qIjSOYTDzb3hjKn7onEAmzAUofw3smzk7Z23g==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from SN6PR12MB2814.namprd12.prod.outlook.com (2603:10b6:805:72::33)
 by PH0PR12MB8030.namprd12.prod.outlook.com (2603:10b6:510:28d::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Mon, 14 Dec
 2026 17:43:43 +0000
Received: from SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59]) by SN6PR12MB2814.namprd12.prod.outlook.com
 ([fe80::9a18:413c:9702:8f59%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 17:43:43 +0000
Date: Mon, 14 Dec 2026 12:43:41 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: Tzu-Ching Yang <shingekinocore@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org, Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Message-ID: <ayAqXTAhftCy0MPm@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
X-ClientProxiedBy: FT1P222CA0026.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:170:19::35) To SN6PR12MB2814.namprd12.prod.outlook.com
 (2603:10b6:805:72::33)
X-Mailing-List: linux-arch@vger.kernel.org
List-Id: <linux-arch.vger.kernel.org>
List-Post: <mailto:linux-arch@vger.kernel.org>
List-Help: <mailto:linux-arch+help@vger.kernel.org>
List-Subscribe: <mailto:linux-arch+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-arch+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-arch+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: SN6PR12MB2814:EE_|PH0PR12MB8030:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f42f30c-2565-42e2-7b72-08df5a09cb90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|23010399003|1800799024|376014|7416014|10070799003|18002099003|22082099003|10067099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	375G5xCjGzF+iZ7JIVIhbJHdy+p5YxrZcMqalHZE71HgU4xpbgauJ7y/ASa8ZqIW2FG87XvAwTlxbCrAFTTh5TgnhjNi2CBOqzxLrTD0Ly7amaU1XTeOy0DLnjJ9V7zU05VY3078N/FxDxyMrRpH0u54cPKeL/5Cekw5GBPsHJn+EwgO3FZKj5746zCESxmBw8j/n+EYl8QErmJGG5aKeleKMhrGbWVRgwdA62fL1b0HmKRncciyBRp8SWDRi2IYw+JFppap+KKgyUWzmhs7ogxt8WB2dv/qBbDZDQ2BI9s/UQUUSst7u1ZKPMWns+azatbI1Ht8WvQntpftCYHuHGCQDdH111PoyL+Xvq0A0+Y4CYIjI1T2pA7tNmLzgyiTNgV8TQBARSEdOAuqvGMoVNTQvFk153Pmyku+aFMfiEv8wFbZoVFWtNgLO/Ml6/A0jLWVN6pbcJDOvFE8rv1pV7oVAPD3wz5x8nlU1rM/4R7F3/d4iqJzrOyos0m3OfltSOTER5cxNOPod26N2RS2wAEq7EeQwoQY1tIx8UwKInOT2GZJyS4VkZE1JFltzEFugvFY36vh9BqU7pamFydMjK04vRFV5Jr4zGned9jm+OO2CpuNcyJ6FfKTYNAB93o3TjET3ZmrsJsMn2ONWH08uw0I538oWXz3sNR7bqZo62A=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR12MB2814.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(7416014)(10070799003)(18002099003)(22082099003)(10067099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?1xKA9P0nYe2UdT5YpbPAy5SMdeRZzlysUhKW9YWtYxT4xO7ET0lO9jddmrl4?=
 =?us-ascii?Q?HP1xcnN/tSCH7aGLxSqGZbVKxwDWp7qJm+4YifwL8HGW1DJcai39q/GvqfT6?=
 =?us-ascii?Q?ob701ZOY2iginOELhyHJAT30Tq3uMSpkyF1Q2DynBhIne3s8RkX/wax3+3YH?=
 =?us-ascii?Q?Hz0pQNEARfl+/OwVxJ/jJRnK8vw9hXObzUQCaW4yyFPTQkWeTCBfgdU8r6W3?=
 =?us-ascii?Q?DtjMF4XeX+BaAOrvXgSS++dDmE/KRjdplkhq2bNu0B9Wbe6vonEzgndWbhT0?=
 =?us-ascii?Q?chP+dWX4w82AQ1Pcej+dnNkQ95RgYfjEylkZfRcmIerJVgI0djhMXKM5WVne?=
 =?us-ascii?Q?LXdQogSmv13NYtjwFNAdOsmSvxj+4HtgH1Rois6OvbwsGf8qXOJcFeOu7v1a?=
 =?us-ascii?Q?AMr13yGnOIpDbK6/w9nRXWjLu88qbHnsIb5sMPWI9bwz8ZOY3QwYQKx33PWi?=
 =?us-ascii?Q?57cWtX5cM5aJixj5TQ+PePUfEYrKEt7gf3PmaGg7YljKiJyuYbWiH3IYl1PU?=
 =?us-ascii?Q?9WobTxfCbDjRNUTNQRMQ4+mzrXnP9PXcaP3UMXt9eOdWU7u5T5Sg9DSzLhOP?=
 =?us-ascii?Q?wth+muAeYQP3FDTWpKPaGWO+ETjIF5HRO7xrywTf2Fkn8ECCevf1Kr5MOi2o?=
 =?us-ascii?Q?0h6sExbLoexD7fDueNeTra+LOaS6vqVlDV/F8f7h6WF9gGoJAQaGJmhYwme7?=
 =?us-ascii?Q?UJhfqwU9jPeSxRAXYRmeKoCSjR4FTsJjl3snl+c9SFPovxstCDhHfrBcbFnK?=
 =?us-ascii?Q?zUk9IfJXw2zzXCnACML3yL6Df1drlLpmPNxAAPGmuY2+MNOtCy59VV+ntxx6?=
 =?us-ascii?Q?J+cbg794Cd8mM6eP3Oc8ZP6Ov1HnCPUKvjHbMK4PLaUZ0YDGc2GU0pC9RcIy?=
 =?us-ascii?Q?wlXZSPkwGqRR8jbyJcJyoDRNFuCKOF9IiSQ3oyH5JMpUCjyEoioW3O+eM6Gc?=
 =?us-ascii?Q?QyiQBxNp7N/0K46KSVPOe+nFj58HKVn3pprgHth/uOID9FpFV7gnZxh//phQ?=
 =?us-ascii?Q?5dIXTN2LjwKqkXOx0KFFXnPoS1W0z1buMkeqopOaB/5yxRj0hpAWJYB5InJ9?=
 =?us-ascii?Q?Z54viD9I4rTDm9WJToqylCnVMaQ6SqXlLp8k3A5Yzov2ObCzGhO5Eq6X+Kk8?=
 =?us-ascii?Q?pWYgQI2+EMFfXdq1sPvJ0xySm/ewLubcJcgfxv+z1HcViwRC2xt0YHx4+5K9?=
 =?us-ascii?Q?t/sFrZP36H8xXHL26i6bc/Mxhtl3t9jODwLlrOwUg9zfhwDbpIop/a9KrMkP?=
 =?us-ascii?Q?QwRVWhvXc1Q52BdmbRv6iUtYZoHLqwVZRedQKKt+fiamb0pK4XTqB0jS+jtw?=
 =?us-ascii?Q?UHeQbxXwLZ0GdXIRDwoneY7t4gDyriD2HTdg4LeMzne93taGiNphKHtNiPDb?=
 =?us-ascii?Q?AVjlL83+bShp4cTOOakNPKFWhiNCdaiU0fU8Nl2/xmA9UUepm+s2zS6LP4OR?=
 =?us-ascii?Q?qnBAwPWg5I9mHbuVq/dHid//Db3LFgrZni5GBByvJ6D0Ej6FO+5Y4+C2CvOd?=
 =?us-ascii?Q?P+kRk5fiWd3FQnqbNh+xnHbjZgRZ/wSTcYrftDpJccHDYHWCPwdrk9p4a7WS?=
 =?us-ascii?Q?oePJ+h93zjHucHz7luhFc+B+bAwNGi2GDLTs3kFq881IG/PwENMOdeYcDJ39?=
 =?us-ascii?Q?FiLeHKNVLKcVe4mTV5rzQd2HDcHWpn8iQmKCh/6G8AXDoazSQmcjxkdbCvDG?=
 =?us-ascii?Q?HKSubVmbph0OqEIrzzEYudmzt8VwZs6aIG8S62uBaOk724NjmXjs3PFyrim6?=
 =?us-ascii?Q?f6zhIjE/1xxqQBM7iIo5UVccUOGWIFMBQV0DBIutd5WzQfFxhOua?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f42f30c-2565-42e2-7b72-08df5a09cb90
X-MS-Exchange-CrossTenant-AuthSource: SN6PR12MB2814.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 17:43:43.5855
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rKxdfJ9xrKGyocyqBnEWhXItINJmxYCGVZb1wvzI9XdUvzNzhZ2KJA17yfZqs01OgvYU1KyIa4cYXSQQ6uUSfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR12MB8030

On Mon, Dec 14, 2026 at 07:40:20PM +0900, Daniel Palmer wrote:
> Hi Tzu-Ching,
> 
> On Sun, 13 Dec 2026 at 16:28, Tzu-Ching Yang <shingekinocore@gmail.com> wrote:
> 
> > I have no 68020+ hardware. The ffs and bitops KUnit tests pass under
> > QEMU with GCC 8 to 16. Finn, could you run them and find_bit_benchmark
> > before and after on one of your Macs?
> 
> I boot tested this on 68030/68040/68060 and it seems to work.
> It is a tiny bit slower (measured on 68060):
> 
> Before:
>   [   66.040000] find_last_bit:               129455001 ns, 163993 iterations
> 
> After:
>   [   65.960000] find_last_bit:               131886874 ns, 163324 iterations
> 
> (I did this a few times, all of the runs were close to these numbers)

So, 2% sounds like a noise for this test, in my past experience...
Can you please share raw numbers here, or ask your AI to calculate
t-statistics?

Can you share your compiler version as Tzu-Ching mentioned that GCC14
generates worse code, and if possible, retest with the GCC 16?

Thanks,
Yury
