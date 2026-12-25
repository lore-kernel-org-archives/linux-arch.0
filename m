Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.28
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798174646;
	b=5JWlgzthWw6i0SCTPrtyomhfWM1vBcU6qZQsGuioZiCCmxvRlHotftarELLKAk1HSrvq
	 aqL4ykSHIIaafPXnWv62/7TUDQVpbIKE5V8Iasp/GXPhB7q4dYZsu4PU6lBDlxTR6Z51L
	 58vBKlO5K1F5/hyN6oXCNFsSHYamuCsV2g3AfO0xQzhPztO6yDkVKcgiTz7wzXKg0wBAL
	 uYWC3noiCMtqPxTp4Z5los2GvTNt62eEViMOx36hEd8K3D+o5sLWI16bp83f7cYKK0FHN
	 lSvpX/5C8HGc43LtdlxHdpwQ1g5I8ocriiGr6rtusTp7+PlGmF+A18YCQlfcslNvXlw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174646;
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
	bh=f/D8O5HlribRfFAZnmED+fjdg22ADI6q34cMpZVKrXg=;
	b=Qu81W1KP8AA/0tWVVt5UP6o68b2/6BWtoYWRK+IPh9ooTcu7uCaqgMp4KtJpnd/yICUb
	 EdGtjxg5jNJrOagBBnJlX9o9lQFxQc5L8YrKiz4Qukohdw3tF6GU/VCIBYlkEfDbB2qSY
	 A0PyPfhBLYIf4CBIGmyv+ABsy9MmPIQj7ryaqgLw9tKMg2YRcMmQMk+9DHrBHUHFo+Ne5
	 fAIdlvEkZJ02puxqFgFtWtmQp0i+haJJ7kvpOjETFyYzr69YTniYPfWteVAyEtuudv4o4
	 KP9uXsq0YPzcc+XUarOOavnSh9C9LGxMaGcV+WxrTIGVpGs0cWUqPIHPxUJKzN8CMkQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=nvidia.com;
	spf=fail smtp.mailfrom=nvidia.com;
	dkim=pass header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHLCPi25;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.53.28
Received: from BL0PR03CU003.outbound.protection.outlook.com (mail-eastusazon11012028.outbound.protection.outlook.com [52.101.53.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8294606A6A4;
	Fri, 25 Dec 2026 04:57:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8294606A6A4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=nvidia.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=nvidia.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=Nvidia.com header.i=@Nvidia.com header.a=rsa-sha256 header.s=selector2 header.b=EHLCPi25
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZcOYJTHP4lWtq4Iukl7oqC8liteCikoghOJ3Ea4bML1obzwC9oxJ7pgHCA7xpEhtbBrWHTsvVQxkRkDRrZvBuii9qBwwqWQgLK6FvEkrzvDbD0svah0axFDLpKS8pumiyO/p4NTEF7a0Ig63F4kVI3hTDZxnTac9jJ5LaUThI37An/ncOQkMqdWu2KY2cn9hROshDMKZ0qae49kLPb+wNWZ/NAjfViu/VGrmk0ovPwIqsum/zbgzz3gIpwsX0FhTxUC3xvKY5vgEgKWGWwE9073AebFA9M50RON8M/sYdqfZe+B6y8wAhyzXqK6HwuCV7cwQ9v9idpMmEF1T7rb5Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f/D8O5HlribRfFAZnmED+fjdg22ADI6q34cMpZVKrXg=;
 b=gM/CgrOLib0K0GaRpAHV/i+BxWaTdwEdYsHuSvta56S1JiriyglBqgGIvErtNEkNTFkxQ23aQ5g+qTZ48v8JOUWZ6s8KgZWgf7VWkd0/lyBJbOfb7aJdi7v7hi+GwPYW4nGNFpATjWl7mnqNjNz8FdXZuC/d/jX9CWNwa3oH/eC7fUsnmIirDBqSlAcHuffdBeoFUuEoGxD7n6YVpCfMIaGI93Ft5yLAdxUSYJVAun4yKyI6Xni2vCy3TCCPrrO1BR9RZEANZ4D/+zDmEoWt1RU8NHEJugmQNMc38WOg4F3yCGw60yPfG1KrOfkqeYLJQ9xTEtUKJL0AfraDKm7X0g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=nvidia.com; dmarc=pass action=none header.from=nvidia.com;
 dkim=pass header.d=nvidia.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=Nvidia.com;
 s=selector2;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=f/D8O5HlribRfFAZnmED+fjdg22ADI6q34cMpZVKrXg=;
 b=EHLCPi253K5HsNN+gVOMm1krDqth/xFEDIomCLinAFCIx1k5e8cqFhv5eNEGw9ayEOdsLg8/O6hodx3q5bOKONs5xpRBJO9brkLG/4NMMuSxO4zvaoEiEKwEF0YYi3lFH2V7suC/DRbsBFCtB2BP3t71NhqsQNUPecScp5A/Q1XyMrIWRitaM2Zrmz1uDMe9g7yAk465Zdj4UsCU68+IJSUdKPrdenYNKhA6TzOB5lXe1w1iTndbCDZejACD33fmhduCFjVN1Xqa6NKOP90iUWU6a/5G6sIwm5pV7+WvzOWap7kghKA7YUa0a4Jo7iVfJhiT2+U+YI4CKuY/0rHfEA==
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=nvidia.com;
Received: from BL1PR12MB5705.namprd12.prod.outlook.com (2603:10b6:208:384::5)
 by SA1PR12MB6727.namprd12.prod.outlook.com (2603:10b6:806:256::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.13; Fri, 25 Dec
 2026 04:57:20 +0000
Received: from BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4]) by BL1PR12MB5705.namprd12.prod.outlook.com
 ([fe80::9f7b:f445:12f2:f2b4%7]) with mapi id 15.21.0731.005; Fri, 25 Dec 2026
 04:57:20 +0000
Date: Thu, 24 Dec 2026 23:57:19 -0500
From: Yury Norov <ynorov@nvidia.com>
To: Tzu-Ching Yang <shingekinocore@gmail.com>
Cc: Daniel Palmer <daniel@0x0f.com>,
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
Message-ID: <ay33r94LUFrwI6gE@yury>
References: <20261213072819.2694518-1-shingekinocore@gmail.com>
 <CAFr9PXnWc6HvDyfL8MVpYNWAidGSqe_BcjNzs_FXdkXAw6aO7g@mail.gmail.com>
 <ayAqXTAhftCy0MPm@yury>
 <CAFr9PXky6SLjhqLztj3LrQKvP6Zbz2fR3QO2S9tHAfJ3WjQLEw@mail.gmail.com>
 <ayLAE2gDYMPNG-i3@yury>
 <20261217103218.2626381-1-shingekinocore@gmail.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217103218.2626381-1-shingekinocore@gmail.com>
X-ClientProxiedBy: BN0PR02CA0043.namprd02.prod.outlook.com
 (2603:10b6:408:e5::18) To BL1PR12MB5705.namprd12.prod.outlook.com
 (2603:10b6:208:384::5)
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
X-MS-TrafficTypeDiagnostic: BL1PR12MB5705:EE_|SA1PR12MB6727:EE_
X-MS-Office365-Filtering-Correlation-Id: 86c45d1e-248b-4253-dbab-08df62438e7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|261223233116899003|366016|23010399003|1800799024|4143699003|56012099006|11063799006|22082099003|18002099003|10067099003;
X-Microsoft-Antispam-Message-Info:
	vmepM4GogJKce5W5KammQrWpn9Td2LkpN3Ky61sano63WvJ+PzVh5wkoomFCK6oMOsM1s2gKLVE6oZhQQd8ewHFKWGygqJVshwpTcrsuIOIjAuJ/4sTuhdJtF5KrQ5/UR7/CIyBcEoXEkx8buIZB3RUUUk1zAuNa9TxZkA7G4T7KkiVpUJ0U1eBRo4PS2iZRlr7WHO2UIjk+Q3UtZlstnRJmLVYgHcLgm25vRUqfQCqo3jhOP/XF9MNrHq1AqCBnNxuDmYd7opEAYxxVpxsIvwwFsqpUqR18LQxVJoUa/BdJHrTvRs3XwlXISwlNEz5N9UvlQtyTPNJYOP8K/AbTiuFI2HLfPRKY54e3Simg4zaZ7GCMmFO6AUIjqd4XgEXMvMRo940hUhZIsMtjq5DrtU2ciz2/mXyJM5Vwfb7UfUl8DdEFCTxwa8lSbdaNUzbOKcVeqfswc1dCRMRJzsexXQMYmRTkRZvVPZaG+2AmrQXzLb+mefejEbWPExPzYuDbOZ0VlIjvUgEksF4ww+MrsUgx7OMIYx3DZWPtO3JBjZZGKvJffGCGaZlO8ASWNBVhExAVjUSKSSWmHNxT0rK1L+XAmfOQb7q8MOXZ8JXi1Q9+oPQeK4I1l0MF3D+78xxvVQBwyAF7Dp0hq0ZoGUVdOgTx86C56Own4o+23PZui0E=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:BL1PR12MB5705.namprd12.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(261223233116899003)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(22082099003)(18002099003)(10067099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?IAnuKFrwDmdxJ15cVUX7s0rpkbTHEcDenREWDwnjfajguFkVjIk0EYMO0PX/?=
 =?us-ascii?Q?TqSw1JU6j3Stbf2kIvyplcOhf7DGMT0MU+TtaE7+XFNNHRt+DIl8u3jhR7C+?=
 =?us-ascii?Q?vAyQxtdBVz3VersOD/57ZtpJCpGA304MKcAqpHW/wgwq3gtn0Y6IzoGzYIj/?=
 =?us-ascii?Q?B/UoPJGbYW3PpKzy3ywPTL86YofBXz9F8YptVIeHqhLWvRrpGPENwEhUzzdf?=
 =?us-ascii?Q?ljlOuRJ73fiIJ/ME0b+4jh6XTMwJuI++wX93USDpGigTo0CxKLoNZvX2Ytr+?=
 =?us-ascii?Q?4FNnfI9zT+LHvyQ34uDqbdtUWXOfAMWdmJbLyzgKo/NYpMcjMg+MQbmqRFCz?=
 =?us-ascii?Q?uZq8BjyUyfo1IuwU2Z7lxMy5wcqHoxkvyXhvtIeTUz5pY1+iWzCAxwpGY9fQ?=
 =?us-ascii?Q?S+HCbvlVfL0zn0JIO1BppQhtbuv0Zh2cWlbwWwYixYSVujQJttmQa+PoTIOi?=
 =?us-ascii?Q?elCJeK/Fq4qqlOao/6IVoM8qMxnVPcmT+PTCuWvzXUDjNcLTAznKAiikGW6h?=
 =?us-ascii?Q?lWLCnOiFQCH/WePHdqZCrkdftPlxxe1oupeK0A2JcaIvBsMWt/GgGGFjmbyj?=
 =?us-ascii?Q?e5OsGa4UdjRspxbq4ePtEEDIM163Je1ojL6sJoMSMOviMgLPyQyjD/jLfrMD?=
 =?us-ascii?Q?QmbfOkztM2JP/F9HorTDxW+gxw8lNNDJY9HVFUL6Z5Ya6RytcQVvRXNZ3Acl?=
 =?us-ascii?Q?lTx4GvwAVTqZ6+OmlTYdUKUcXgF/kb9oSOzwgSNqnTx0SCnd4GtNNOiKS9A8?=
 =?us-ascii?Q?nAJSr4cqLFDWE4LMIvlN0CtF8uoWS8SwPgldNHpA2VSAH2o+38aAgTE0ZJqH?=
 =?us-ascii?Q?H2HQCvdzd7Z+b6V2w0jXxUWIKL6mFfJUDVB+yq+O/JFbgB8x44OTkJSbpAHl?=
 =?us-ascii?Q?YbfYZ7SVQnSUBAR1BiBSFwd9kTC8TKsZQs43EnH8x3miSddWwKKaSAkupQ7+?=
 =?us-ascii?Q?PfudgNM5aecmFKcTLFRtU7KTiRYT6+bneZ8eFN5sEeLeRD8T1oE6imZPmDvj?=
 =?us-ascii?Q?CZ3N0YIGPRzoIyRt/ygeF7Q0upZL/llu0T+YWlnWwcJtuSXvPYFu4gjAYIV3?=
 =?us-ascii?Q?6U3JQiGfawA84cjDYCkSWwezlltF0YJl42az04qS3ZQH2vrbXYVh4W/GrkXN?=
 =?us-ascii?Q?Z6MkWU30WWHZOBWl1y1WLkJ0zKO7CtsKyMLVBk/kR4+r6RM0+4yGk0whqp3+?=
 =?us-ascii?Q?wXFxyX7z7/3eua9Se0FXrMRe6sBWW0jmpoiLI/HurB+KzS7lir4ZbMnYIMoF?=
 =?us-ascii?Q?CMDsZWpi8p40pqxJZo6WF6KBbxUx1D/uEC5vCNUq7GmyHEImO4bkIfdAfXtx?=
 =?us-ascii?Q?9qqyyFiUwqHQVWOWrNzhJemlbP40Uelt/5NyM3sb9B/rkuJyHhRhW/UJpP8p?=
 =?us-ascii?Q?qB4Extttr1RRvExpBoqgBNNCpExa703XGi2wpbCVQvGeYeJLTnkcPYg4F9cE?=
 =?us-ascii?Q?vH230CALPsJCO0QybH/PqNjdE7xDmETOLOYqdG+II5FxsKdxidUOaJSh910l?=
 =?us-ascii?Q?FfmIHNI/zUAKtMPkg3uzpxM1fbFK4b8/Ckr7g0aO9U1XNyDyexeQbZsq+O2i?=
 =?us-ascii?Q?NGCMPKskGg9hCtmAr5McT6iPszgibMaYmjjEdp7IMcbVdN8iwb6hu34Ptypr?=
 =?us-ascii?Q?EQGlmpzvDBnXonFevr/KL0NP8yXKAExe4bsyPOd+H90uXyjhchSkgWub6Q7f?=
 =?us-ascii?Q?tQiDS6yvM/IExuiF5DxiupiTkyZWmoOudoIqZl3F1A5jI1MrAtouYscoj78A?=
 =?us-ascii?Q?mlUdjmPzkQ=3D=3D?=
X-OriginatorOrg: Nvidia.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 86c45d1e-248b-4253-dbab-08df62438e7a
X-MS-Exchange-CrossTenant-AuthSource: BL1PR12MB5705.namprd12.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 25 Dec 2026 04:57:20.4381
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 43083d15-7273-40c1-b7db-39efd9ccc17a
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NF57cV2yWp3+eMcHs1Po5ocd8fX5RuwFcVDRR5zd1x1BA7rYDt+XjJYPNLf4OPEGfatpHTGlSv+WB3Crp2w30w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR12MB6727

On Thu, Dec 17, 2026 at 06:32:18PM +0800, Tzu-Ching Yang wrote:
> On Wed, 16 Dec 2026, Yury Norov wrote:
> > Tzu-Ching, meanwhile, we can switch compile-time users to the builtin
> > version, and switch runtime to the more efficient
> >
> > 	__asm__("bfffo %1{#0,#0},%0"
> > 		: "=d" (cnt)
> > 		: "dm" (x));
> > 	return cnt ^ 31;
> 
> The builtin works with the xor too, and covers both cases in one line:
> 
> 	return __builtin_clzl(x) ^ 31;
> 
> GCC 8 to 16 give the same find_bit.o as with your asm.
> 
> Please let me know if you agree, and I will send this as v2.

I didn't run the compiler myself, so I have to trust you. Please go
ahead with the best solution you find.
