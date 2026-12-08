Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691901;
	b=yjS7valvly+ij4tH9raQX2CYu0+rGfAzBIvJrfIKIzufEG2B8ZsIi90NQhLuNwX74ied
	 btjc5Lo9+iBE0A/vk59nd4HgR0qjvfVFfmFIFmXsHtV+xbhWhkDWOP2qzPAn+G0SBCu+w
	 YTY5q9nTZ+YgYburMJJJ1ohEorhynXYEzRj/s346/1NHYnBmCO6jC+zhDsa5W9+dj2E87
	 V69RWHsgRUJ6svIOau/rhLbi7p62iFZqFUfKTMiToYhu6hkmFhBNjM0BX7/NShdzPsYue
	 60g/12tQyQJAqhJbyR622dw5m3A3tY3Zbu4XYS2MbaIqkio4xZnXXnwqlkXBOlOeqMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691901;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:Content-Transfer-Encoding:
	 Content-Type:X-ClientProxiedBy:MIME-Version:X-MS-PublicTrafficType:
	 X-MS-TrafficTypeDiagnostic:X-MS-Office365-Filtering-Correlation-Id:
	 X-MS-Exchange-SenderADCheck:X-MS-Exchange-AntiSpam-Relay:
	 X-Microsoft-Antispam:X-Microsoft-Antispam-Message-Info:
	 X-Forefront-Antispam-Report:
	 X-MS-Exchange-AntiSpam-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-MessageData-0:X-Exchange-RoutingPolicyChecked:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount:
	 X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-AuthSource:X-MS-Exchange-CrossTenant-AuthAs:
	 X-MS-Exchange-CrossTenant-OriginalArrivalTime:
	 X-MS-Exchange-CrossTenant-FromEntityHeader:
	 X-MS-Exchange-CrossTenant-Id:X-MS-Exchange-CrossTenant-MailboxType:
	 X-MS-Exchange-CrossTenant-UserPrincipalName:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc;
	bh=oWX1npZnDNkuXxrNEfiMu05EBw/o+COO0nrtycIF9ck=;
	b=yxVBmV29tsvj+W2P2AcobnGA+lA4bvM2mHCMlAkOkqSkuqnRj+2IxLFdTme/1oNappHX
	 HeGRmRSzG6nXP00A7HdsfJ9PktcNVzIXXKmhuDuIZQy9BuKmjtFvZiDo5Hf+mg6WSq0ZT
	 B4IfP52QlN1NCS0i0ifG68BrUYabxq/07Qfy7Tt7wDF18QRPoe5eYNyY1bzf0S3b42sbK
	 G9f8ujyMx605IRy3m5MhNra0GMgcmMwXmdsdLFS3Cm0Bqq+HVboRlVwF3N6PLLpqlH5FY
	 YAEwoTqoLMtt5ZMsBnwDCCmDbb5UhsRNLDlNli7AU6aa5N55IQQf4FxxzV6gYFhGLDA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=W0S9DB70;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Fc6Vh9j7;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76C3B60A263C;
	Tue,  8 Dec 2026 01:05:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76C3B60A263C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=W0S9DB70;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=Fc6Vh9j7
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JpdsN2802749;
	Tue, 8 Dec 2026 01:04:27 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=oWX1npZnDNkuXxrNEfiMu05EBw/o+COO0nrtycIF9ck=; b=
	W0S9DB70XG2DqxxREfvtd11goHqtResmKZNjFV11aBA12wAkXRSigMSoOzJ3A16I
	wg8kDMIkkN1Pc31GZY1ZWSVNmcfdO7hr+ghtZHPtDtlwiGsH4gzHqkhoWq40XDzK
	JHUryKF/B5t/wKxA2AuPm+Gumev1EZ9hvRt1bgz1n4O98ba41kbLKdxHjjbk4i+a
	j0RL8/iqx0u/SofwB4rjiu6hf276F8x233oQchSo6Fal3xJs7LHkndxRm26AdEaq
	3Jg5MWsTvY8PJpVv/9abmZDJ9bMgfUDjmfAN5/Z+m46ns6SdHodlyc0g8p036rbz
	P3J1xqHBxCMrE+xOXJX0oQ==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0ku53-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:27 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7MsdjN2656435;
	Tue, 8 Dec 2026 01:04:26 GMT
Received: from cy3pr05cu001.outbound.protection.outlook.com (mail-westcentralusazon11013012.outbound.protection.outlook.com [40.93.201.12])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je3r5q572-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:26 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=EVBvwJrw6vbP1ntRaMtYAY563CtF3AWiaZKfVYJQSUBQrZHTlimcFKYqUb0WicI4f/FGJ2bY0qZG8TiiTuMFzqO1E5HllGyTQGOBz6fNkd/TEel5jbcvpiQxwpcp4vYU6P4LF/F3a66HCsOnlNfAsbCF8CkiQVA0ctTrUU66M3HvfVjgLg4rSI975cRoEhyqPLqv1y6NS4rZ5LmN/uR8y4Hxq7M5G3GwYA4qz3IjjzVRwdXKRW5DVb10v2AwtTcliA6HRCMXJqR8S143AHIyyfG3mjFrawmSjxfyzf572WI0YRwGDvrsEZRjUzpin5ju6DMM/sCwzKnYaBj1YEEXfg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=oWX1npZnDNkuXxrNEfiMu05EBw/o+COO0nrtycIF9ck=;
 b=uihJRmFxv86jGbzmzmqvZZQzxud1NSkjs84XPbfbYWz85ESl1BJeQuC8J3GMoxQtPaCbAsWO1vbZHmcSZ+B4jDF4PvYueQHrh1p+CDN6J9UziDk+52VDt/NATMkw/Q8uu6vFQpP8huptRQRMbbTHxkUdN7RTKGJN+lXZi38Th+Ii0WbptWKFeaQYP5yVaFdUm6q+ugf3JG+sP9d4UYLeutYbCadzIW7zXVNvhQpxLQRZupl4Dr9ZAKzCyInqysfm+nhcTk1tjP/HxHniMSynvqg56pSs53QEb4GMNBMvPG+aV7BZNvuOB4CIB+aSO+F6SC3KFczjx//ibRnzwC07Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=oWX1npZnDNkuXxrNEfiMu05EBw/o+COO0nrtycIF9ck=;
 b=Fc6Vh9j7vC8yk8X0/3RvQeRoZPWgWrgIVTX8SMVtwr+Vspbk2qDwDC1g9q0+Ia2lUAPNxsW5slEQue3zTwK84808XZS7nleZ0+f6/VLZzDjJ8nacqS/hUyvKj8Y8L7jWMhCUFp3/iYxkuzYFd/xl3ZwHWSFJiFYW+kwpah6NeYE=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:19 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:19 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-doc@vger.kernel.org,
        linux-kbuild@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-kselftest@vger.kernel.org, linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Jonathan Corbet <corbet@lwn.net>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Petr Pavlu <petr.pavlu@suse.com>, Randy Dunlap <rdunlap@infradead.org>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Shuah Khan <skhan@linuxfoundation.org>, Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next 5/6] kallsyms: Place generated rodata after other read-only variables
Date: Mon,  7 Dec 2026 17:03:43 -0800
Message-ID: <20261208010400.2462647-6-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH8P220CA0043.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:510:2d9::13) To SN6PR10MB2557.namprd10.prod.outlook.com
 (2603:10b6:805:3f::22)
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|DM4PR10MB6743:EE_
X-MS-Office365-Filtering-Correlation-Id: 098040cd-8868-4a72-24db-08df54c72ff8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10067099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261009221227099003|261022075727099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	XXqrQVn4PmPYhzXNu3qLmIBbsnjD/aKrKS9O3kwGkXSbEBTP7aGaeYMt0XjMdySp2GXeFpq04ubjwIvEOfvAb1/lszfoPF1A5EETZ8sehllhmUts23tLqS0N7XtiFpxe1vPjNw5Ev5MlV+WUGdNmtFgRxy+T1ZnT1bEC6UdVkaLexH/Wl/6WZ73jvp9oiDKkVFP5/SRn4MUXOlLevUlUcpWYALwF6EVV+gN2kHNgL5ZosQUPVa4T2Jl28Zp3bGmJcNY6SuqRGxAYN9nDV1F+HPmtoQHg/xcGeyJUOM8/6bE3d9gPlwnZMGechhrS4K43rRLPltDQuXEIlpGYjqSLxnzE8Lqypyi7HVYKcTP6pmTUU5eSTz7J5V/gZgCKi5/Qt3n72tR8gjBFf379ALyERER1QVDVzLQK621TbafuDBID6whgKT3BGHfNaBN3nQjb4VvPh1JrBJnzau4KRxSzx4tQn2mK4dUrQcomSsTM5EgQEBLmcIUaQ6G1nyOkq7B/khNsWrOYt89J6PAxZXIgYDUcOJfrAtopIgqGOVsOzzEE5V6TE50pe74n2z1TujOrbIJLADOj5+cyQxDk9kfMaIXVtMcaKPgCbUpSRapKJqI5wnV+3kM96Z+Kox0WnQy3iq4FI0nYD6AIedWLl3NFoRj54HVc+oS5Pz0Le+X/BPY=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10067099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261009221227099003)(261022075727099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?KafA0E4YT1Q3JFUKCmbYIFfF1ore843t9kucV5x1jmHqBpF8//ob/sOSTiPZ?=
 =?us-ascii?Q?DS3OSglcMfmii6j49p48qseWb4AlOyB9iCGnc0oTF98sQIe67xE6XJTBxty+?=
 =?us-ascii?Q?kfIXeYqOCo1ATh9DtszJBMQe5xdAOuDYcjCNOhJosk0OcE8NaZzPWjBrwB30?=
 =?us-ascii?Q?LGsZabUEVUyMTFFsirrR/cRJE8Kcv1na65eLbJmdaeIiCekx/bmEcF+iH2nq?=
 =?us-ascii?Q?X0252c8AAEbCLMp2o7C5risB0fetrSOLe07dBazNaDYkFcFTbAUll6b57wQf?=
 =?us-ascii?Q?tf8K/WDhDwQ1kjt+LadLA/lyQlHKUjmVKUqOL/m6snEOEFK+eGheAXv/TiLd?=
 =?us-ascii?Q?XOexlzv6l4puZV4Kacm+8L5XOlWO1OfH97UTd0cs0tRR7Tq+YMT0I/hsdqhc?=
 =?us-ascii?Q?e6eledlS4Hd4++ueLdsD5MzsXlLe+EBLN0xnIK7CQOsM+AaWGLZ0/mXprCtk?=
 =?us-ascii?Q?NocC7Nh8CRb+4h2uqqurq2XobUCEajvfhx5hEsgIcvBkxwnZ8BNUh7TjlKRM?=
 =?us-ascii?Q?Mpl58iuKM8J6jhtOs/Mf0NFUcdVIICs6g77PRjIM+LYYHVKQoTjsuHxJhCdY?=
 =?us-ascii?Q?INd0yxpobfnVxe0OwQ1tTYZB3xRkkVGcMTGEKNG6MTpx7vkXE2mbF32ctU8L?=
 =?us-ascii?Q?miJRMrXRLGK/2dfZ/njNQBOL7Mw8TkImSXC0odoW8COHHNfj3TMTods39Bnm?=
 =?us-ascii?Q?Kt02yuNgp7iqU9QHFgKsU9KeXtrE60sUgM+ZelOsSn9BX31ewrGQFHPleS4a?=
 =?us-ascii?Q?josHpdbEWrxc3l8WDugIISqO5RXwQRAl4yOJmJ4AMULLT4KBJLobLUY7doOY?=
 =?us-ascii?Q?yclhKVxNn4y0TcPy8Z8nVK7pb3z4mP2Hzk1jYY23R9QhSctArX4/97SKKeKw?=
 =?us-ascii?Q?hu27kXlhxFvo59N1uOQN/5L3OTAfAl6sOdLjaLskx0NUkIDf9Tu2e7rdKaMi?=
 =?us-ascii?Q?aZDrrARasc8/PmbRjjYhLi9D+irsPo3zzdw7LHoFJbYHLL29gOuobbroMte5?=
 =?us-ascii?Q?Qv2l46yQBVd8Vv00vDycQY3SdKQsIWljSjDA1HQOKAUwgp6ME1KgWeEH8Mdn?=
 =?us-ascii?Q?W5Gpg/fR1WGT3nBTYssqUJC0RfeqgDbeT99nVXaA1aT7tp2VxsLg1/miAf0D?=
 =?us-ascii?Q?NOTOKDavRgOI3sddgxtAkuFesYOm1sTJxAnO5GzrtT4b7cGAhLv3BWa/we4H?=
 =?us-ascii?Q?LRYoS6Mjqy+8RrR9WSzgZX6lpmGngiw/iKq75TWsiI6Ra0MB2yPBOCfduDBC?=
 =?us-ascii?Q?LPFQYVsMLxjXlZwzJUt++Tz7NnX1IhD5a/qmsHuSl1ZKuiRstSkG/PJAT+Lo?=
 =?us-ascii?Q?3zyGvGRa70T/NJxFYirCc8kZDfGzPmpR0qCy/B7Oj1d4aU0VgZXS5HxJiQ3i?=
 =?us-ascii?Q?uwGpg8xypqFJElu9QzYp/nEcIg7D6etZBj1SaHVDrmYZrqNCHoY2kZMRrEop?=
 =?us-ascii?Q?PTjZl9CUJLImjK/P4u7JIwa4SMX8OWdfwoIhM50riSC/aG4tLfE6PmQYyhHo?=
 =?us-ascii?Q?Ln562HZRvTGchyT6eCJtyDgut4plF/DzHbE6B2ND1spVN7kYlErSWtX2nftG?=
 =?us-ascii?Q?DqD5tXe9pu619yLKEi1h+nvjSz2IiOcBftELYLRLnU5Ua3tYjXJOVuqX0z7Q?=
 =?us-ascii?Q?Zw5htMq4vW/vI9VB4Boom7qCyCH4qFgtZ6fYGWUKkWVExF5+2iD4/BXqgAtf?=
 =?us-ascii?Q?Hy4df1lyBPCFM0gtE2z/FNhZxmDOyEszIbjLmEgTBgvvHunYkPLP4k7Dszj3?=
 =?us-ascii?Q?0ONXYRqiIw8b9ZngqS7OO14HHjFkfZk=3D?=
X-Exchange-RoutingPolicyChecked:
	nloZQ/AWdNyb7VlhU6QUYH6KEmKasPdoqsriRtVpAd41J0WVXC9lOFS910xL10sEnOIxI145bstpmC7+yF7S+TvYDpb/2zFbavSMYwPvdDcxKh74/cQN1CtSzHulu0hPKkQg71pXiS+ugRbtPss8ZLlg35RpzpRuoUM5o91vkEmdbVRiUQcC7qvYMQcGgX6XniQ7iCs6x4OWJCcwDcqpRooeTBi/fAwGX7lz07k/6V0LI1KMNjBO6pgJVbWyQLvRNNkDFNt0ltd2u+8iqjrKWu+xREzVXuzE72I12sqw3WY/YbV3mFgzH3sqXLjy0EWi04c0+ELmM8WLuFsXQLEFlQ==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	N6erE2r0KMgGojQabw16Ng+5373qK8EivCyG2glI7V6aix/d/YsXovaq3ANXhWJso96YailMCeCUAyYMJv+BQdkUcVRP7IHOZn9V+D5+T/A0KDQrgKeUbVWBjyn2hqYTGcCdGlCp0IEbDLsQ9Bvbawk0J9ClBVFhJ5VyoMQLDAkTbLHJDfLlZRWUvXnD7RdvuTc0XhnEfVVLcU+fhV0mXx7kaDBEijSF7xRhECKMwAokEXipMlBXIJvXOprnFvP4lde4mKrXM4Al8K21/T143DRwX9tnEmsemo0rogoI7PFG61haPeSVFTVMpS5SUI4lykiOF5fSmjzQuBc3d+HjJDXXwdKLmbsdXwwYcXnCkt2xONrDn9qvUQMOgwGM+cEZxw7UlkFfrYs2fwXciJpobaFPqxoD3sDhACmTPw9NRago58oLsm7TorUD407KL+K1+WWOA9fGJQ1TdxUPkoKXeSCKQ6GM45Ka8i/whRL0DO++hbkGwRQ4WpAzdefL/oxl53zVziNLgksemMgLHzQnr8cPBwG71jBOf58hTEGp/rTKxfFfdaNN2+H/tFq0p6yfweCTVbz8xkkqJAKpQQ8mryqqgDhcQFK0UICGl7R0TEA=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 098040cd-8868-4a72-24db-08df54c72ff8
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:19.2248
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sduZ9L+CaFlE8aUGovCalKzxniipIywMIb3u7ydRFDuBiu0eOYv3mAxudHcAmPevCyw/pTH6Utz7z+ryfJV0D2aoMnIdH49dAY+THtzyKEg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 adultscore=0 suspectscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfXyQrJzZ7t58hj
 ojCeu8WfwB9le8TnwqBL4zO6LXwWWDVWrj13qpJv/h+oVEfzO2jLxfk0mRHKs1MsF6l80magyc4
 PSDur17L+tz7C3jUr9i7cOp/eqmp/TyMtDt0OLOHMEYMNQ75ACQB
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b17579b b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=KdvQrUVXbUPMZC5vbCwA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: 1m37eRI6W1SCA_qFwdDiy6IfFCCxwSE9
X-Proofpoint-ORIG-GUID: 1m37eRI6W1SCA_qFwdDiy6IfFCCxwSE9
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX/QCDabpgw9Im
 iK+IL+xYCzravGUfV4jS6GUMb4Gnco6/p+0P03G7pZeFFD8M7/QGwsPfu7qSmqzROnEAsHwwOhf
 qSle+lzBOZ5s9p+8FVlAxMp0AwP+CAFfaaJOOr05DnY0wphp4wMH887wxf15wzC0Ad0NipFJ07R
 hdq19eV2L7IhR1UJKrzDT8H5bFROHElcmxN85maT+ZkF34iO+Hf2NGd+3ePadSNaFy2hyK0Uhc1
 T5vDq5LMf1iHfHX8nWZNha3mnK/V6fK+Ov5Kp1p3IRw6X/cdRkSyypb0XFrCEKgqTEfMxDtoHhI
 QqEL/50njYETSfLCJtxz4Y+onqJBiBAKY+xs43f2FoGdMK0wEoDMGZKITAAlfiTgl9MZJcG5q8z
 yN5sk4rDPaDpn+4f3Gg7kBNK/ee1xc1W0kAFVGazMwO2kL7Fm6xyyiTmrLYwGsOZQoRu7B4+VwP
 MbAMZNUQddUTYdpH7/w==

The kallsyms tables grow between the initial link used to generate BTF
and the final vmlinux link. Their .rodata input section currently
precedes the scheduler classes and read-only-after-init data in the
output .rodata section. Growing the tables changes these variables'
offsets within the section after pahole has recorded them.

Emit the tables in .kallsyms_rodata and place that input section at the
end of .rodata, after the other variables. This keeps their recorded BTF
offsets valid across the kallsyms link passes.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 include/asm-generic/vmlinux.lds.h | 1 +
 scripts/kallsyms.c                | 2 +-
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d699..41a57914838d6 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -485,6 +485,7 @@
 		. = ALIGN(8);						\
 		BOUNDED_SECTION_BY(__tracepoints_ptrs, ___tracepoints_ptrs) \
 		*(__tracepoints_strings)/* Tracepoints: strings */	\
+		*(.kallsyms_rodata)					\
 	}								\
 									\
 	.rodata1          : AT(ADDR(.rodata1) - LOAD_OFFSET) {		\
diff --git a/scripts/kallsyms.c b/scripts/kallsyms.c
index ecb444078c1ca..2de372b7e7980 100644
--- a/scripts/kallsyms.c
+++ b/scripts/kallsyms.c
@@ -400,7 +400,7 @@ static void write_src(FILE *out_bin_file, const char *out_bin_name)
 	long bin_start;
 	char buf[KSYM_NAME_LEN];
 
-	printf("\t.section .rodata, \"a\"\n");
+	printf("\t.section .kallsyms_rodata, \"a\"\n");
 
 	output_label("kallsyms_num_syms");
 	printf("\t.long\t%u\n", table_cnt);
-- 
2.52.0

