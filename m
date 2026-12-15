Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797377636;
	b=Deil54Hen3F9gjH1NvXUo63CarhzkZmRR0e3nCqc14HaQRqzx+qneSIVpOWrqmcHEUKK
	 LpQVO/MpgG0z6FZdKYirojQZFmvpH3Zl/KKKAWaus/IpQWv37p0oRtoOPh0hG94NhpzFm
	 Mqbur5R0Ti54ThCN5IIFbIqEqR2k+Ll5jQUcJL7oGOCcZp2IAGQoGBZwPFHSpLGtvUFrw
	 /0MU4dXGiP05uqdBVOiTcVvsmUu8lTm0bdWf81mYylVY8nnUKaoGD+nKtVOyGvTabRZKv
	 LDQVngFfW0aDVZzOfkhUJegHmHiqNGDHDjvVEi1VyU0xHEE1E8LC/YRdJdGXgFWNGdw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797377636;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:
	 DKIM-Signature:Received:Received:References:User-agent:From:To:Cc:
	 Subject:In-reply-to:Date:Message-ID:Content-Type:X-ClientProxiedBy:
	 MIME-Version:X-MS-PublicTrafficType:X-MS-TrafficTypeDiagnostic:
	 X-MS-Office365-Filtering-Correlation-Id:X-MS-Exchange-SenderADCheck:
	 X-MS-Exchange-AntiSpam-Relay:X-Microsoft-Antispam:
	 X-Microsoft-Antispam-Message-Info:X-Forefront-Antispam-Report:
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
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info;
	bh=kSQpdT9qyuJLwEwLQXv8i6gWRSAhP/RgbD7ieURmuk8=;
	b=uzvLEpABVD+FijD6u7pwLFJVzPivrYLrZZOExrEKNsdfZDyOl3fuL+axrsxjDVHie36r
	 doVBG+tHkpUQcLP0qXlc16Xnars6jHp3QbG7c+8ETClewk40jnLAdS/AEpv4Vn6Bwqhhe
	 eU2hhHk30+x44wDF4uRpgYMoEyomirM6L4w9L+V7fw9ZglbLGMiPV6CQias0With85UIi
	 XDVr9peHiQn39upe2WzmHp8xy4lmfGr1i2PbUbsl5hsHML/TBiiPLKO5/AMXx9pHp3Z9N
	 iDqtuFS+zJ1827YNXRgx3KecJl83y72JKhATzUXHCMXBy9aEF3DqwarAnhqn5WschDw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=XvtbSGlK;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CArdiaGi;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.165.32
Received: from mx0a-00069f02.pphosted.com (mx0a-00069f02.pphosted.com [205.220.165.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F17E606A321;
	Tue, 15 Dec 2026 23:33:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F17E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=XvtbSGlK;
	dkim=pass (1024-bit key, unprotected) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=CArdiaGi
Received: from pps.filterd (m0246627.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFJve6u3949722;
	Tue, 15 Dec 2026 23:33:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=corp-2026-11-19; bh=kSQpdT9qyuJLwEwLQX
	v8i6gWRSAhP/RgbD7ieURmuk8=; b=XvtbSGlKMrQHbJ8pLQ1AJWC4YbE7mOS3tw
	8cv4NhEfOs3tIIvz5k74aarl9w8Fn22Sqdn6yn4LBR1rCTHkCdPywtL85y7WDZu5
	oOdMilNPRqNfMiaRlq3EJw2cELB/YD5lZ8H+RlIWmg/3u1QC7to1BaEfMV+/nN4p
	c7q7rgWTPFTymvkHGUrnd91V4A0n8PqaaHNKaDH8vD72b1CJbRy7eHJKEiw2zm5b
	F8xXNjcHMkQi1+QKr7fKXxe9X7xUV1ukI7/vspkHyj6kDITvUuY1nxj2n7YxC3HC
	3mIImG1psIQrnp6XOSCSp7hoRBKgP2V9FihgEqK1c3SGEVMTcZ3A==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgygb51um-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 15 Dec 2026 23:33:24 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFMh57s282441;
	Tue, 15 Dec 2026 23:33:23 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012070.outbound.protection.outlook.com [40.107.200.70])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4jkek9157g-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 15 Dec 2026 23:33:23 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sORceBYgKzX+pDzayNU4jfhvrQnvbS71565vrxk5eUov0hBAyg5AKkqqdNmZ7c1gTaLNrybV1/wVbuDGyeRYxWH8Suubf22JMqYD+ZvwTsXp79tP8I9RVqr0WWpbloojC9jDJuVUHYF8sb4lU8QDzoxF5ZUrr8aob1341wUYuiwulDHBkzUsrR4rubeSzO8g8/XWFTerD/zsz2KqWdjC+n37aXnbbAqbNoBVvLFS4mvCWk94idTj+nSpoKeDUobBdnwNzpsdBFfVEDwN3OOanhDrOGzExxuLnBxNc7qHZsMu6xto4p3NHLNa1SSXLfwrI5WUKM+Ji5Dsxnt3ritC6A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kSQpdT9qyuJLwEwLQXv8i6gWRSAhP/RgbD7ieURmuk8=;
 b=mDrl/nnhWgKHxUpPGKAaWTWHSKSqPb2cY8nasLXxliUMipayUm9HoHzVfUWAuufndphY67rYsg+wR6Vd1NzZzqQWq6iME6UBJerA1bRNo6OJ0ngzRE1JyyvjuC7Z4Pb9br5kl7wfOM6WiCBSoLvDjaiFVisRenQCvIcMfjeihRgC3F3ESwzfSq8rm9Ao6KfwsDk92QZHzc47+EiBoomM4y7qUAGkPxjsq5zRFYdmWSKrS4AbVjBYl8xS4IkQHDD53tJEbypb3L90ZrJaUjT5jt5o5B2/snzu9+igWRpRzYQ6RBiwJeXXQWBaxY3GeWmKtul1wG/fFsrTCb7p5I+ArA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=kSQpdT9qyuJLwEwLQXv8i6gWRSAhP/RgbD7ieURmuk8=;
 b=CArdiaGiX9M0ppOm8nA8BFPBH3bC2cVUCGdL8exO00u0sXXp7LX0b8MaLCJAZtxdZxSmc4UuTiSYLUaIAvPOlHbN1AGRjzH862rxJYIwbIswIEtaOW5py5vLaNdUmDFK9Z5tMhVIP4qb5YArJ+NaAQ/xfBRCX49ImhCS+PXKAm0=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from CO6PR10MB5409.namprd10.prod.outlook.com (2603:10b6:5:357::14)
 by DM3PR10MB7910.namprd10.prod.outlook.com (2603:10b6:0:b::6) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Tue, 15 Dec 2026 23:33:20 +0000
Received: from CO6PR10MB5409.namprd10.prod.outlook.com
 ([fe80::3c92:21f3:96a:b574]) by CO6PR10MB5409.namprd10.prod.outlook.com
 ([fe80::3c92:21f3:96a:b574%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 23:33:18 +0000
References: <20261116082437.66739-1-ankur.a.arora@oracle.com>
 <ayEWbuFOE1_TBwcx@willie-the-truck>
User-agent: mu4e 1.4.10; emacs 27.2
From: Ankur Arora <ankur.a.arora@oracle.com>
To: Will Deacon <will@kernel.org>
Cc: Ankur Arora <ankur.a.arora@oracle.com>, linux-kernel@vger.kernel.org,
        linux-arch@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-pm@vger.kernel.org, bpf@vger.kernel.org, arnd@arndb.de,
        catalin.marinas@arm.com, peterz@infradead.org,
        akpm@linux-foundation.org, mark.rutland@arm.com, harisokn@amazon.com,
        sahilchandna@linux.microsoft.com, cl@gentwo.org, ast@kernel.org,
        rafael@kernel.org, daniel.lezcano@kernel.org, memxor@gmail.com,
        zhenglifeng1@huawei.com, xueshuai@linux.alibaba.com,
        rdunlap@infradead.org, david.laight.linux@gmail.com,
        broonie@kernel.org, boris.ostrovsky@oracle.com, ashok.bhat@arm.com
Subject: Re: [PATCH v17 00/16] barrier: Add
 smp_cond_load_{relaxed,acquire}_timeout()
In-reply-to: <ayEWbuFOE1_TBwcx@willie-the-truck>
Date: Tue, 15 Dec 2026 16:33:17 -0700
Message-ID: <878q1q6rwi.fsf@oracle.com>
Content-Type: text/plain
X-ClientProxiedBy: MW4PR03CA0178.namprd03.prod.outlook.com
 (2603:10b6:303:8d::33) To CO6PR10MB5409.namprd10.prod.outlook.com
 (2603:10b6:5:357::14)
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
X-MS-TrafficTypeDiagnostic: CO6PR10MB5409:EE_|DM3PR10MB7910:EE_
X-MS-Office365-Filtering-Correlation-Id: 46650546-8481-44a0-e420-08df5b03cc8b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|23010399003|1800799024|366016|7416014|376014|22082099003|18002099003|10067099003|261009223027099003|261022075727099003|261022105027099003|261026140227099003|261028144727099003|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info:
	g6LGI+cfigeUNW+7ntTMmp5IaYOzWhihgDgVZc8GjJsantDI8cYFmTCmJnAC+bY7aV+MmsIuvrwWmF3iyjH2TB54cHnT+tQVp+GX4cnRJOjwqOyb3Y3Y5YxJlX+CUckj2jI8DilCEAc47wDD88voHTBcG1CbMEJ4iBmN2UwVmMFNBMAMs7/qqkPxvP8pToJBbMB6c+GTkb+Z7pksBF8gbCynBC//BfSgJmEkLHuCSsSrwvnK8mGl5WK+bgc0FaCmlmT33dp2tLHursU9+YteHpUg07c6qaU9+CktfccAFCfIYMm3Wqm7t5OGYtmEbgySWfho9PcTmIfMwc7RnnNmJVLKcEGdEIaht1K/KOpIXl5gMWRrIwINObVxTI71mBehpIadD3FZyWJECbN+ILi/bLyp8JIIjFYbjlUV+dyNzQl0+GMsV8u8/wvcrFchVxQkTtpovIcWVUROYI54FkXwMgowzw3exQ8YZB7MSfUX21FZmxgZvmRKk9jgB6sH81JDIZvElWUJ9/on4vb//tqLnmEEJBzZeMLXEo69kwSazr+QoKbXmKCCsQqdaJaO1OhB/ZZ2wG4bhJub6adNyIwRSY68I0flzX4YnZO0ly3y6bS8JOr51NCqZfHuJMMeitgXQ/QfRULefCZPCdlsjkFC+pIsN9SBhf1saAoIlKuE9Hw=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:CO6PR10MB5409.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(23010399003)(1800799024)(366016)(7416014)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261028144727099003)(56012099006)(4143699003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?DuVFM3Kzy811TogVZZtiiHHSByj+gsV6hzvD+LzX+WfMTFX4J9+Tp0hXi3eG?=
 =?us-ascii?Q?/GvHoWZmfUOLa/h2pKMLgaJ/NXNP9p2ZYbDGvMnKdBy3EH80eEBnL8vkOUXf?=
 =?us-ascii?Q?vCzPhslGdesQ9RFdyaSRNV8TbPFnvRYqlTWuHwzE1D7q1nxNJC9CRG8x71km?=
 =?us-ascii?Q?T/L7l4+ZvSTKwAlvyp27bs9GIcrNcFgtFKomRjZ/ODrxYk5YaTT/X0Jh1DJS?=
 =?us-ascii?Q?17OsurriVrXdlU2W02rFfgu+blY8S8lNB4jlPsiVI4IezcmqS+LN3UIFZM68?=
 =?us-ascii?Q?PKZpl0ntlXZWhduqIh7fWn3pNe7NOeW7Kbx2OG50xXxfKDXtfrXc/fMscO05?=
 =?us-ascii?Q?sjtudOMC7ayYZ4bCYHl82Cym0bQoWq71pjvNC3IZXgzKSX3SMrza0wk1up1U?=
 =?us-ascii?Q?1bfxU5DuJmUaJooZ7W1OfZcdFZwGCWqZrZN0geXhsed8ivnsl7TfENQiOKyF?=
 =?us-ascii?Q?e82Q/i9isQIaqpM5T7uhJmVL6OEOkgWZ/xVZKUypk89L8w5ADj5hw0oyLAbv?=
 =?us-ascii?Q?MnYUTCpUvA4++F9H7gknQQSreyhnWxl4VzWFL+Arrkeon6I3efcoSoksZ8ey?=
 =?us-ascii?Q?7FwVYnNHZ1uLBfsPF0HW1+BXfit7OUsVMuRHCQP6y0uczTBDTlHtSGDmuuu8?=
 =?us-ascii?Q?03hwmKM49rel2TaSKqRndMmftcAhKg0x6hw5bYbiLWcbnoeEgvBhhoOEmFxZ?=
 =?us-ascii?Q?TIPJ+MiMKuYRujdkxz/39NMtxymqR55BZPjZkbb5maspuTRHJCcKHD0V3mhC?=
 =?us-ascii?Q?i5iAEeIr5XFGhKbqgerBftNFK0rsvsL0TaAftLahqLG92wiQ9iK8lS4cHoKX?=
 =?us-ascii?Q?88NoW2zP9Yf5PgIoDt0kJGWFP0dYjnaD+nrJY585TP4PXb/Eg2thPRtJuc7l?=
 =?us-ascii?Q?EskDFNk31r5A8gJnrc7vk/e3mdkkDPHx1hWTWsV08nxM2/b20khQWu8pAn0k?=
 =?us-ascii?Q?gFplHvewRNhY/hVyDkxH7tipjBHZPNRA/uRN5ViYVeBebwTH1Htuy/5l/EDy?=
 =?us-ascii?Q?pV5d9wuuTkZzdsAcIPs2IAdm9zvpl3QijnKWLS1Bu/hodewNgzSxz4IgxuO+?=
 =?us-ascii?Q?oAri3Ha9dKITp8ncs9yzwImBMdW8nHHxpUn1Cdz3JWjZWXbo7aTsdd4mbbjr?=
 =?us-ascii?Q?oakTdh4S+5+cIAskmzHXKFMnwGoIWU14uHZInCiMhTveIMi5V8Ulz2nYPWD+?=
 =?us-ascii?Q?V1zgJH7sYollu5QXFRO9JZNNMQWI4X+eC0bHEGs1A1bq8eENV7qz76i1qo/f?=
 =?us-ascii?Q?ZJ2lDwxBYWCCHKXdnq1dZrDFCGWTobR4aeCHPgJORavb/A7wo9h0fmNboFMg?=
 =?us-ascii?Q?Nh2n2LkLFU9ccC8J64cDRl3hgZfVGBMAgPoeqyf8Hv8JtkGJuL1gcxf4XzCN?=
 =?us-ascii?Q?99I12hsVT6yuua026QWFgVwmALSRL4MD3D/JdBRjWK4/lGuZNZzblsV1/28s?=
 =?us-ascii?Q?xFV0YVKS8MsPU3bkoatgTwItPj1CZJsWm0gyYZa2qsYi2n5r2wB9bHINHMoJ?=
 =?us-ascii?Q?D0Mvq4rPMJtVklvWClZwdDxvdgpyka9ZvLSbK4meFJeZJpINluKYpE+ONk6g?=
 =?us-ascii?Q?N+uLhrmYc2OakkRKb8rgguhuJET2sSP+CQyIs7haLKiS9dK6RYi/tDbcm/Zo?=
 =?us-ascii?Q?kvbLoNTJZGiS2yv8alaoPEvxuJ5i/a7R2OHodsOASKaYsSnYUyn32/pe6yJ8?=
 =?us-ascii?Q?dHN5XBjAU/nZNe375/mLNS0XcSCcvPgZGXwujFnb6gwq4aHixqmbtZbyMtEO?=
 =?us-ascii?Q?XFbAxyIsU3z6JLvVQRiy/meoF2loOTQ=3D?=
X-Exchange-RoutingPolicyChecked:
	dRLDduAOeELu6AnnOCU+qxDL2E2KRErHPAYP6PWibxuoAIDA7HXC5YiMgn2i8+3HDJNCh2EvmRbKBCoHB00CStqtoXG2MsxmlqZAtUIQQ1iFD94J/uB/HCmeYLzcJw0ZxGC0EAtrWrY3iJMuQZ8/5GEisYzQyYe9/Gdkn+aScYQ9FYFwaawl6lCTIvwvZnek2D+20FXVPn0AMcUiUKINTb6sWq6Kzc6CStzDvGzOMx87hZ4g6YWvZBM8+FUP7Pr9/23zCxlZvOGU3p3MsUDtT9FMELFGwMsjLG4VhQecflP5Uqgi8EqC+aE4x4Ttedf6e4r61+SrYf5p6idrk8hLcw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	KMW8malJkW6PdybYxFSP95ykwjGw/mFbQHZQSM/FzNcbwwu9fPXCx8znmERu8meGCKJbQ8lX+3XJTkWjllLk9mBmYRx+HaMJThaq7dCejz/16D8FcZ8A/fcOWsjV+VMQkqGDUZIDmhsV+5RfnN63+vrP93XSJnY0ZxsX2AlYopkAXfatghOSMWNZwtLurFp6TgFINLQIX5r3JVJcr4bkYclOIfvJzKpqCQsO6Q4laCm4KwYYoTogVlVD+oet8eXgJxB6GY6vuU6jE0Kx/VbVhZqbV/DFQmpXPr1HIZpVvTxJFKK7Fpq30hXqB9miRbaV5ZjtIirVv9Pixp7D2GNqYtzClHtZeAw+EuPuTT+5Z8KM/fG3rQ+Cs0co9m/sDK7IzA3ltLo4nnEXtkOEANZyHhlva4P+FGCu0OjDNXzYisbYGooWU7j9c+sSYnqDHqZLCcLjcxdcr+H7LreJY24y5L0do+Wp718ejjmjIEJXI63cTG3RJlt6FR24DTdWjozBBRdUYrl/l6MV61BN8Usy5fP82mgoy+o1+1ljcHmHiiXKPNn4OsCR/8aKYw0XMnnMeBQ/YJxWLnR+vjKOiCN+thf20ctSeqwTAi5Eo6eGJ+w=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 46650546-8481-44a0-e420-08df5b03cc8b
X-MS-Exchange-CrossTenant-AuthSource: CO6PR10MB5409.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:33:18.6559
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4o2hLw8/vkXaSWbw8r0rQMuEZU0cIBUovMpa6Jcjox5g1yIb4tiRzg6eQQcouVKVOJ2A3GvkvNwzig3wz/qxfG2CF1vqeUeDV24DFValYvk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PR10MB7910
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 bulkscore=0
 mlxlogscore=999 mlxscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 suspectscore=0 adultscore=0 malwarescore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150093
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX927DUXld+ehw
 Ub89dEVHjjqymrMvuyt35evxRIy4rXORbWr2DOA7lhB+ct/YInKNVH2ekQJ9ni4KJaeQguGo5i/
 NgYt3djLF0pIyUq2FA69ocSfYOyMEcpYTs1nWJL5gXCkWPXJv0e2NtMDpZOZ6pC1Mt3C6Oh9zoX
 zwinGWvv09jvCYVGzs1vKZbddWpuxB/DZpPTfYsuA3RpkA9i/y5zYsC3OucWgzClAkprG0mMxOd
 lsU9sUj/Z8/IyV0+0ajso/SkLB/C79ZWoo7QR8me+I7IiydLmYz5EBipDSKh83dIcoobbtNu8Yu
 u2YWSxZsfQY8nQhkZg0Kfq4GGubfWwAi6rNFEtlY72axzmF7ZG7Z2LTfOjn/JqKFugir1JkJldT
 ujg7CK4R6SkQwNjEuM+FKbHkAnX22oJxzYNJt0Hu4D12XYeZK2/s9YZPVi11fhx0+Ubd/qNkf6+
 Uwu4KgLiIX0EBZ1vb2w==
X-Authority-Analysis: v=2.4 cv=d/5gWhjE c=1 sm=1 tr=0 ts=6b21ce44 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=RD47p0oAkeU5bO7t-o6f:22 a=VwQbUJbxAAAA:8 a=w2exl6iel_MI9Nui_n8A:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: 7gDSNTgdT0dHbArnj07CU7dM5vzcEiVZ
X-Proofpoint-ORIG-GUID: 7gDSNTgdT0dHbArnj07CU7dM5vzcEiVZ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA5MyBTYWx0ZWRfX7r8wT8aQ4wr6
 ayVhWyMDajosYSNAKi8xOlwPf3zosa+zTY8xSGgU/KueTuKzd5FvzZFV/tdKPLp1Bvj8tn5mQwO
 RJ9+5gUg9IVCpiOXrRguYY5UiNV46KP6IsFFHSinH94KppFsSfUl


Will Deacon <will@kernel.org> writes:

> On Mon, Nov 16, 2026 at 02:24:21AM -0600, Ankur Arora wrote:
>> Hi,
>>
>> Changes in this version address comments from Catalin and sashiko/bpf-bot [19].
>> The major change addresses build breakage in unrelated modules and changes the
>> exit path in __smp_cond_load_relaxed_timeout() to simplify providing ACQUIRE
>> semantics in smp_cond_load_acquire_timeout():
>
> Your "[PATCH UPDATED v17 nn/16]" inline replies utterly confuse b4, so
> I'm just replying to say that I manually picked patches 1-4 and 6-8 into
> the arm64 tree.
>
> That gets us the API, which I want to use for my parallel CPU hotplug
> work on arm64, and means we can work on the different subsystem callers
> individually next cycle.

Thanks Will! That works.

--
ankur
