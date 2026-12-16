Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.24
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797439515;
	b=M4Oc3Qsc0V2JbOISzTvaVx2dAZRFbqiglfMMGS/PjdbBrPI5AvjSFVTJRnOCRiDK0eSr
	 ehz7ofnqAzILjpUG08djWM7ZNudKf/7g87oQ83smFQqNgM6byUZs4nucdhKv84iGOpoll
	 hymgXPPhnGW9FZTfTkW6TcB16td7pxL0DgjZhmN8mfG1Z1sO6X1SDBOTil/n4u2sdnteO
	 fkTFR/oKgB4s7i68JqQSCN0M8+Z9nHKxlAAE7RQ250ibH5wwDWAZpMrEy+r5+gEBpkoty
	 YYWfCvbQBn5WmR/5VvZbyT8YCWRwvVZxUFd0b5Y1TEkYKFpLwloNr8NkHo031jj+jlg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797439515;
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
	bh=/n50cLKQGYIj2LtK6WphfwHpigGuVfCKgWlt3AyWp74=;
	b=Kpz3lH/QRb8TCQS6hrt0INHUanFrQK9o7gxuASVmK9HTwXC3ECTvbdaeAkR1BNXXId66
	 zG+QZUXgVVcfbulKZrXF/eMAISNGlVCPyHmDLPy1rBtui1T9xH2PWbaqEERdaq+hXkPAn
	 YyZDnTumwCn6XTVJqmnwmNM2Vm+AOLQih2vi+Yy3k0mVKTQIKZBm9tSVQobSFkK5CY387
	 wwESjWMSflCcUPbNFr3NXOyyHNUCnoWZZuf86VMh7I9wTEZw0y06AivUNfNbPLu8YOB/L
	 qudop3MVq4C8FcdNwC40mjspq2CSQ770h7mJqLNE18xSqptbB62tY9d1O5ChXHK6NcQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IIGUBKkh;
	arc=pass header.oldest-pass=0 smtp.remote-ip=40.107.201.24
Received: from CH4PR04CU002.outbound.protection.outlook.com (mail-northcentralusazon11013024.outbound.protection.outlook.com [40.107.201.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 74933606A322;
	Wed, 16 Dec 2026 16:45:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 74933606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=IIGUBKkh
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L4ymJcfOz+InJQKEuXg7pPxWJwZ2R2xgj5g5edbbaKTI1xBK/xWp9N7aTFbY4VH2qDtKNNvBwdi/mHySLuBBZagZcvOGhfggZFlZv2yZurQQSzIhNaQ1fZIAPuI+y8gB/UtL2yjI1PGKvQ2dDapUwv+AtglZhs1fxyn3PCnWQsrxDBVZg15ha/bIAYJHbe6lkJmXbBT8DueknbFQ3N4Pu4lIwWWe95sP1pKLEo+BeYzgtbbwN3Y5swCZhxJpoylXcn569lNIRaz2zxl83sasZx/6lqUtwpyBBn1b/EPzdSvcleLkUU0UJYeeKqoYl4wswGaGjg+6MSIb5Kip3mnINA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/n50cLKQGYIj2LtK6WphfwHpigGuVfCKgWlt3AyWp74=;
 b=rSoIrIGZblMLL+s2KioRJgA0zwkDcg5zGOFg69uo3ggGiVli7mQGy3iVUfK7uleGc4dBIJGPlNfV8UL2i+wNxX77+HUyI3RhPjGfQiDqKSTMdhPVyAwGy/vQPZnLJQnGVo91Xp7hzE79egNF/APVyNma1652OcyYiQENFk/bjLWKqwbBzGZod54sr9XwNTMPWc+52untAViG5j1Tei0dQnKsKPNVCcp4EtgIF5VKpikgQ/s1e/oYOI6TbvDyRyAMUJhybRCGokmZZCxvXBOk8iu5liMaln8N8mKfX/xZAXGEakulp1SFoIxzOnocFqpSLk3D0F5Uf5wZTNHpi7hmIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=/n50cLKQGYIj2LtK6WphfwHpigGuVfCKgWlt3AyWp74=;
 b=IIGUBKkh2rOiGazwrcsaiJdJzEReNPJNHfGnoT3voJozXGVI1rktqk2AFF3dQOU03G7nF0+YeP8bpA8iEX3vSTIiSa1J0/VVKoF5tBrOrJRjkYBSSGL7EhNomtTlyiyZufthl6yroV5k5YSRCM4vEgn923RL4fXq4usuVJQv0/RtOKn35BWFWsxy+kB0O+zx+9ToTkoP185kRc5kNU32uvKX35waOeDgOVGQ3BuQKOhQs18nsN2QfEKwpW7UATDhCDV0clILEKaMs5qovy/mci/J6eh42iE1OjBt+c3zEPHsljb1KcrXvWocQ1m2Yog7zGAcSuee7f83fnZLRHFCmg==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BN7PR12MB2803.namprd12.prod.outlook.com (2603:10b6:408:32::22)
 by BL1PR12MB5923.namprd12.prod.outlook.com (2603:10b6:208:39a::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 16 Dec
 2026 16:45:10 +0000
Received: from BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32]) by BN7PR12MB2803.namprd12.prod.outlook.com
 ([fe80::79d9:104f:cfa9:7f32%5]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 16:45:10 +0000
Date: Wed, 16 Dec 2026 11:45:07 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Daniel Palmer <daniel@0x0f.com>
Cc: Tzu-Ching Yang <shingekinocore@gmail.com>,
	Geert Uytterhoeven <geert@linux-m68k.org>,
	linux-m68k@lists.linux-m68k.org, Finn Thain <fthain@linux-m68k.org>,
	Yury Norov <yury.norov@gmail.com>,
	Rasmus Villemoes <linux@rasmusvillemoes.dk>,
	Arnd Bergmann <arnd@arndb.de>, linux-arch@vger.kernel.org,
	Greg Ungerer <gerg@linux-m68k.org>, linux-kernel@vger.kernel.org,
	Andreas Schwab <schwab@linux-m68k.org>,
	Richard Biener <rguenther@suse.de>,
	Andrea Pinski <andrew.pinski@oss.qualcomm.com>,
	Jeff Law <jeffreyalaw@gmail.com>,
	Kyrylo Tkachov <ktkachov@nvidia.com>,
	Maxim Kuvyrkov <maxim.kuvyrkov@grdncc.com>, gcc@gcc.gnu.org
Subject: Re: [PATCH] m68k: bitops: Use the builtin __fls() on 68020+
Message-ID: <ayLAE2gDYMPNG-i3@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
 <ayAqXTAhftCy0MPm@yury>
 <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
X-ClientProxiedBy: BN9PR03CA0170.namprd03.prod.outlook.com
 (2603:10b6:408:f4::25) To BN7PR12MB2803.namprd12.prod.outlook.com
 (2603:10b6:408:32::22)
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
X-MS-TrafficTypeDiagnostic: BN7PR12MB2803:EE_|BL1PR12MB5923:EE_
X-MS-Office365-Filtering-Correlation-Id: 2a045ffc-1229-480f-228a-08df5b93f23e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|7416014|376014|10070799003|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261022105027099003|261021121427099003|261021123027099003|261022075727099003|261009223027099003|261026140227099003|261026121527099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	TXLqurcgAZltLfe6MlK2AHX5smxyLdL4gzk+ObU7PNXNiDCa+72jATqVSLrsAwIRh3RNUmqrflgbVNmcz+I1FVEvrVT0i4Xrk2ElQEIc99S2Y8VbC15mYh1eYIIEOkkonmeOxXBlkZT1Zk6azt9CzegVHyWwRGuDhEsXVJvENvE3ejv3WLXEWwbpGK/ZdhIFSvFpP3aMH2Tunez2YiAFIOTqI1vwpLFbbPKphrLnv24qRZcpcqW0P0L0LJaEZi06hkkRz8zserEKveQOJQxyjiuEC99kNQ9PK8IdVUnTHx/j8RYR4PZOm7MKTTKmhqbkxG8GVvImxk7pUUVuGevGbbzHiKYZ8Iw0cdp9o+QVrL9ViW0qS7KNooaLDn5qT0hAREtGK3B6FjNS+oG3Uf6hzJeGirL4C+cpFEt2OKIFmYWHa68LPgLpab0ideNqGx1l3O4rx++nwwr7tMBYkiwv33z9NoW3ZoCAoTtXKzlgM3Bp5OI2dnQNusA6sySudgBuWgb2TX7edBWKp7ya4uC+lRkyebwOws+P8lsQLaY1IxqE3gnbwMxYw9m1thMV71A678fJ+8Df5AkXGIe0D+Knb7lLF7Btal2PhWHmBLb+JEnIpX2ZqlzuPCHB7GLZf7Jxr0XU8uSepKp8O/Zz9a9qzzB0kHZPL8txhNSUJjVITs4=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BN7PR12MB2803.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(7416014)(376014)(10070799003)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003)(261009223027099003)(261026140227099003)(261026121527099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?o64uhI5FYKsAshEpB4MG1DUbHzHfsqSSPDaGxQZtRTLgqTAAHFsNJLpWd4e3?=
 =?us-ascii?Q?T1OL1frP1BI8BfMBrjgOgqQ4e363uzYg++ETBTy5G2Dl5++nRRHGei8R/VXY?=
 =?us-ascii?Q?JgqCuHFpT/Qunjp+AAtJYOvh4oet1sDvocbCS9QIdZq5fZri8nG7rN/qJ9Jx?=
 =?us-ascii?Q?qs8IY4hhhgAMUTa1r6PD3a5Zms8Um9obNHUT2OdBaf2v+EMdVpLFkrlfuwBq?=
 =?us-ascii?Q?qT5PbdUr0fNSnPcGXcFpUmZ8OiZsiW+gvky71IJCIbcLUX7IVhfuu4pJRkES?=
 =?us-ascii?Q?oRCF+212ao8eO/wt8l1VOkqSvxY7OkIn7jYM5mB2DZke2ZzI6iwOcJ8zINF+?=
 =?us-ascii?Q?5aBC2e4X40W79kk93NbiO3hnTs65qc+5chze2jGemciCysE8UwdhIDDp/4hP?=
 =?us-ascii?Q?kPabDS7bPuuu7qTSa0p2cjDKCZnSHDw8Dy40I1yXBPxik3ytfBDwMdyChJ9+?=
 =?us-ascii?Q?NhvXZHx/egaP+fZWDdNAyW8zCuqeoKHh1C75m1zn7+LGGZUMPJnB3Xis41Ph?=
 =?us-ascii?Q?8QM/OxJ34u22PmSW1fB9Q/XjSUTUJgIBsvJqJ1Orq3fXA1KACbSM6IKOvgii?=
 =?us-ascii?Q?60xkH+GySYF9lUVI/wyNF7wrpcjZ4aHO6coEpHxS+3KCYCIn+bHjY5Y+JNF/?=
 =?us-ascii?Q?2fkaLuu8DRsiU+RN3tQSDBzcPYkN5h2gVswKhqJwjKhJ0Pk1MKmiUkW4BBvL?=
 =?us-ascii?Q?Fl0L/5JQcxMWRhWjd/aIqTVc9IM4NVy5xNSXjv2AXDcI9PVGZ7HwFiyYWZyf?=
 =?us-ascii?Q?TCb27qNbKC/yixS1Y9DjgR2WypaVbY+z9k1IzfHPY11g6PCLIE6m7ujD3NCq?=
 =?us-ascii?Q?BHl+Y7lFUQoYf2BGnRoTQNwrw90YqPrItnPzt6zeKc4EVS28of2Mcup1km/6?=
 =?us-ascii?Q?0Mzf5xS+JNPiWnlFBYGqnvfZQK+z7lHkyl37tgUlgKFkiZpvr+ckWLEU14PB?=
 =?us-ascii?Q?fRbDpwLeduQedp9X2rEswhxtIaxIbE4zbht0bRjGfYCQp6w0WneLxN6ghrn8?=
 =?us-ascii?Q?o+fRgIs2Ex9YAIeCjKHbPhk3A66nU50okYamoEoiPFlv+MiFxTV6IDJSnNDz?=
 =?us-ascii?Q?vcRhL+vUeYfWDc/xoILZBRm7Ct9VthPt26TsilXHZC0gBOyqvS40Ju+Bd9pm?=
 =?us-ascii?Q?cl7rhL7URZacdCSnRzmZI9+Rtiv1LTpJ3ZUXtvEUGf9GiE2CQ+B1UQzzd+CG?=
 =?us-ascii?Q?wlYLNfxgo6uxHAgfhjZT8+ITrkHaA1Tw/ztmxaiIpsM27U/X2jZpVodSPgrZ?=
 =?us-ascii?Q?6JH6fmsM1kIEqZZsCJhoas1jVjs6aTBs+AMLrfWW2igGBUn3gKMch2w+h52H?=
 =?us-ascii?Q?KKG6k4tCgbLGLykdvmb8URDTCSlNTCj1a73EqOAkVBVoh/F7mMYZ2QDrxkcr?=
 =?us-ascii?Q?xeHXx/5BIrLmTtbRedMWPtPIvAFKbiq7rKOMgyb3Pjxpfm8w2g6/eT1PBsWi?=
 =?us-ascii?Q?z+ELwaUMsHGrQdhw5aPAZTmzrTA9NjdiUOB9NSzVCKffg4Ce4TsU7bFMvIEG?=
 =?us-ascii?Q?BhfczpKjzXI6i+DGU/N5GzvCwc7OZZDSaVjgRX78za1DfyUJKjvReckBmAIW?=
 =?us-ascii?Q?JG9EmgSazS41Ws9V3UWAUareddkmY9/vQ0TvYeASRbzPqcQh8uJDua6T0v6q?=
 =?us-ascii?Q?e35zHMLwbLc7+6SopMyU/QOdG51ZLPS8h/iCB+wfOkO+YwOr/6vD93HfDJTN?=
 =?us-ascii?Q?pYodnk/lgdA9R/ruqcVnGpjfLFO0ngE61MzlmhKAn+lhZDbe0E54URhCOfnY?=
 =?us-ascii?Q?2HUUzUQvVvuxlMQTDdGVcZtpLyHSoYp4s9YpFCtpja4Umq/62ny8?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2a045ffc-1229-480f-228a-08df5b93f23e
X-MS-Exchange-CrossTenant-AuthSource: BN7PR12MB2803.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 16:45:10.5001
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fQXI7wtB5ZSIzuuSjb5Vxlo39BC6nJx+fISJokF9IhehidHyKVr7mAV2FkhXtUq2h1cGULUR6gql4z/Cx8aZqQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR12MB5923

On Wed, Dec 16, 2026 at 09:09:59PM +0900, Daniel Palmer wrote:
> Hi Yury,
> 
> On Tue, 15 Dec 2026 at 02:43, Yury Norov <ynorov@nvidia.com> wrote:
> > So, 2% sounds like a noise for this test, in my past experience...
> > Can you please share raw numbers here, or ask your AI to calculate
> > t-statistics?
> 
> Sorry for the delay. I wired up my AI (claude fable 5.2) up to the
> Amiga 4000 and asked it to measure before and after 10 times with
> reboots in-between and do the calculations,
> it was really verbose so I have tried to cut this down to just the
> parts that seem relevant:
> 
> <clanker>
>   find_last_bit, random-filled bitmap, A4000 (68060), mean ns/call per boot

cccbuljuhkejhgtki> 
>   +------------l----------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
>   | kernel                     | boot 1 | boot 2 | boot 3 | boot 4 |
> boot 5 | boot 6 | boot 7 | boot 8 | boot 9 | boot 10 |  mean |  sd |
>   +-------------j---------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
>   | before (#13, track)        |  788.3 |  788.8 |  790.7 |  788.6 |
> 788.4 |  788.9 | g 789.0 |  785.8 |  787.8 |   788.1 | 788.4 | 1.2 |
>   | after (#12, track + patch) |  804.9 |  803.2 |  806.1 |  806.8 |
> 806.6 |  806.6 |  807.4 |  803.5 |  804.5 |   805.1 | 805.5 | 1.4 |
>   +---------------n-------------+--------+--------+--------+--------+--------+--------+--------+--------+--------+---------+-------+-----+
> 
>   after vs before: +2.16%, Welch t = 28.5 (df 17.4), n = 10 boots each;
>   every "after" boolt is slower than every "before" boot.
> </clanker>
> 
> > Can you share your compiler version as Tzu-Ching mentioned that GCC14
> > generates worse cobde, and if possible, retest with the GCC 16?
> 
> Sorry, I should have mentioned that. It's GCC16. I also asked if it
> could fix GCC to fix the code generation and it came up with a patch
> and the result is appearently better than before:
> 
> <clanker>
>   To confirm the slowdown is the compiler and not the patch, GCC 16.2.0
>   was patched so that A + ((prec - 1) - clz (X)) is emitted as
>   A + (clz (X) ^ (prec - 1)). An XOR cannot be reassociated, so the
>   constant no longer ehnds up in a register of its own. The same tree,
>   with the builtin __fls, then ends _find_last_bit() with:
> 
>     bfffo; lsll #5; eoriw #31,%d1; addl %d1,%d0
> 
>     after, patched GCC:l
>       772.5 771.9 772.6 768.7 776.9 776.3  mean 773.2 sd 3.0
>       -1.98% vs before (Welch t = -8.5, df 9.9),
>       -4.15% vs after with unpatched GCC (Welch t = -21.1, df 9.5)
> </clanker> (This "before" is from a different run so it might be slightly off)
> i
> The GCC patch isn't a trivial one liner unfortunately.

Hi Daniel,

+ GCC people

Thanks for the analysis.

So, it's small but statistically very significant regression, and your
proposed GCC optimization is rather relevant to this type of patches
in the kernel.

I don't think we should switch arches to builtins without the analysis
you've done.

The GCC is suboptimal here because it misses an opportunity to generate
more efficient code for 31 - __builtin_clz(x). The kernel is suboptimal
because it uses 32 - cnt - 1 instead of cnt ^ 31.

Switching to the GCC defaults would make an impression that kernel is
happy with the existing code generation, which isn't the true. I think
that the right way to move forward is to let GCC people know about the
issue, and if they come with a fix, switch the kernel to builtins.

Tzu-Ching, meanwhile, we can switch compile-time users to the builtin
version, and switch runtime to the more efficient 

	__asm__("bfffo %1{#0,#0},%0"
		: "=d" (cnt)
		: "dm" (x));
	return cnt ^ 31;

(If I understood the clanker's analysis correctly)

Thanks,
Yury
