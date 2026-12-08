Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796691897;
	b=q/T6a7QmBrJT1khVFZojdCUYYrFK7limNfLxwb0/8898+2YwurrbHUpN0Et0xuFG57sJ
	 0RoFDusdzuHtWtSmywal+4I4PR4hXW8i1MIC+2frQyiGJrb2zlzN8F7Htb4xllTH7AuSr
	 hlRp87OHJdWmK+08bFP6Jwg3omn8qudpO/TSwe0fISs8AeXdOZ01Sxb6i6n32jn1MvI5v
	 u2R7GO38wk9EdIuHVqXQYMq5F/9UeyknnbOb7IIEJI2EbTprmA+MuHPAQn4ihUO45uzEP
	 oCutQjQ04mf7QZ2dG39WeNu0XE0nAt5potES9RaNCRgweBs4aisuG8Vhx5CVaQJWuiw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796691897;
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
	bh=7DyuMMmJqLrV7Bry3i+cI0WERvINPKMrjlpj1inw5WM=;
	b=TvIuHQIuKC/7EBNCOqblBc80f1enbGNpC5X6+IS3Jxvb3YW95D+/W50ITmwF1eVP13kR
	 w+2M6uX3jfZkNBYXFpGbSCkPJIFQCqzP9ig3JXZr8O0R03YeceeW9Te2Mq77JwJ9r52xs
	 RKBPoSrwD4pytPslL1I/8g6xFt9qXSpTd1r2/MQchwbZ6e0zjVJJ2XoTpAs4WNCBRi7mf
	 08h+iDCNMYtx1THdLsJTZ2kqhOjJEqMO9JeD+noMzd9rqcAgetn6GlEoUKyykMrLLEOhZ
	 lUnf6hHwMft6rS5gdQF2SI/RQEUlGG3SvGj2YuLMPgzY051lLUOdGPCov9RaArIHJFQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=o71Br3oF;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iVpILJBa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1CA7606A699;
	Tue,  8 Dec 2026 01:04:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1CA7606A699
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=o71Br3oF;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=iVpILJBa
Received: from pps.filterd (m0246631.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JZ0vY2802676;
	Tue, 8 Dec 2026 01:04:24 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=7DyuMMmJqLrV7Bry3i+cI0WERvINPKMrjlpj1inw5WM=; b=
	o71Br3oFP01HQvfkIkYBNlAMiBZ09/2pExszLQ9BDWf7JWaa/CGnVVnXHqbKILNS
	AIoQQfYD3o86XE0vTzmi3ZzMH4IWb2tbS6Z4sylXuHhCjUJcgGC/sz1zUZrqpozr
	+9+PdYZn/wI+TYYHnXAwGZGeuT2ew97XYUUaowKpJZfucAiWFO6UqF6DZ5w5jIcR
	KPqrND+31au6c1z4ONn//fZ8N3EnUG8krhiwPIYGK3MuutkE1C++fv+1f6DKFtnf
	zVwpqDOYMxhy0UPsJhHWh/pGG9q1YsLFr/pSjdn+m5qHVYM1r7M6pbcjOmi6jbIO
	7WZCUgf4cmPLXsotny94LA==
Received: from phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (phxpaimrmta03.appoci.oracle.com [138.1.37.129])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jc9d0ku4y-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Tue, 08 Dec 2026 01:04:24 +0000 (GMT)
Received: from pps.filterd (phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com [127.0.0.1])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7MgCHg2657002;
	Tue, 8 Dec 2026 01:04:22 GMT
Received: from ph7pr06cu001.outbound.protection.outlook.com (mail-westus3azon11010071.outbound.protection.outlook.com [52.101.201.71])
	by phxpaimrmta03.imrmtpd1.prodappphxaev1.oraclevcn.com (PPS) with ESMTPS id 4je3r5q55k-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Tue, 08 Dec 2026 01:04:22 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=L6Yi9T4tLbFH0vFsFHmfdTzGnzPjzxKhGv5lC8aHwD2Cfb2YYbRpez7yrXyIB2/SfkZ61bHydAcVMVcR8Dw3X/d9qvY6rLZP0+KxnScxJEp5FUmFMB59JmUPAq2S0sOL5wEej5bXyQOCmMI9TSTN/XktptiBsNl0xam1IDVmxLgnuFX6vy7xHK17QpD1L3WFIOy/+M2ilEzORgns7hH04U/Kc9p8e5TZZUVcbQ5x7jS61VgHPh4h4+eIpjqnS2r/rzDmEaND+4ZrIJphLCac/MqKkiHDIo2hCZE5tj2I01xIBBLsS93TA9ekuK+vtsDGT05fPXGFb2C9FJbAltwkxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7DyuMMmJqLrV7Bry3i+cI0WERvINPKMrjlpj1inw5WM=;
 b=RCIteyrqk+mmWVe/4Rm4ovbVAhjLkih+3UaDtmCzif2rGfgYu0/r7fVJRYb2WJ34NUwHyALh16tm1p2U3fYy4GSDhg5i3PeWoeoj8p6WbIc3d4E6Ej5PcL0Qq3rb52PAm1zU2ILlC4j+THNvWiSAH+4Y6/y4PaSzkfSKr91Vh2xpnmwbALGc3ua9UjvgxVsMCRbeFmK6vlj6YKEwlfa3TwLdayUwP6C9/hlkuk6GT1GlFLbtg1kTZm+sAZa/4V3/+TcpWXLP2DAFeUpsRR+b/v9M1KsSej5rXJsWePzVtKQ0i7xo7OA5vtjrt6ka+KLCJrBalNRNezj+HWHVsBXNvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=7DyuMMmJqLrV7Bry3i+cI0WERvINPKMrjlpj1inw5WM=;
 b=iVpILJBaSc7bU0imVcV6JLJ/EKm+QRGJaE77rjT8GD+P1y6k2M8kc2/JrImPFCA0an+sBrOV4ccS1msOyA5yp37brbeC2Y8JwygY+8fMawIPHElSTrFJ1xPeWXu4g1hd28QvaNTX9+MGc6RNsNlCiNAc//tXVKGFRkfEcNfK2hw=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by DM4PR10MB6743.namprd10.prod.outlook.com (2603:10b6:8:10d::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 01:04:16 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 01:04:16 +0000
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
Subject: [PATCH bpf-next 4/6] resolve_btfids: Split global variables into a separate BTF file
Date: Mon,  7 Dec 2026 17:03:42 -0800
Message-ID: <20261208010400.2462647-5-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: PH7P222CA0017.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:510:33a::20) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-Office365-Filtering-Correlation-Id: 1587dae0-961a-49f1-8f29-08df54c72e28
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|366016|7416014|376014|1800799024|23010399003|10067099003|261026140227099003|261021123027099003|56012099006|261102123227099003|261021121427099003|261009223027099003|261102124527099003|261022075727099003|261028144727099003|261022105027099003|261026121527099003|18002099003|22082099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info:
	nVqShB91/LgPqUF98+qWWUUFXP4bsW8sW/GIUg09RafHcgpl/fhYbbmZ4bslImVAKKl9+5M4sMpBa4swVdmIyKmNZc16YVdu32R7ojp3iq1ZBxrBmdSMQJSBYAtK6q5IS5wgvsueLNr0UykRkqBR4IEyI5SgCjYQpVzyeqXgOAJGYnjyAufGNqiT83OQaxHymtD2+QhR2cKrIFiDXEedNb3HiJIPaBvFQ3XhmyLsDc5hmFX8hi5klRdOYB7GNHZFXUnv1dE6PpWj1PZ9vR9pPzAZqZHqUi4UAqnK5t78gfcTzwnkCFSoJ8uRFpEA5UzyFQG8qb4WQhekDgLBsrxNLb5MgFF5bcuMjiz8hZvL2Xq1BPBWqwi7olIg7V8lrICHFwMipRL89PnCplvdU3edn9cbPYHMY0m8wi3ytgVJObpLAuWO0ArZBTyKo6AJvYBRG2YewzmAD9bXpou86hkx5JIKLSOolDyhQFM5iWnz1ZDW9sHKgdwc83PH2ctkFTmeKJxcpmgWmHszTCRBp1QNTpyTacdAbDQtfghN85vkcLLo6enVpc5DsECgu/M4vE1TgnwVP/4bv8wSzdzb8wPPL0AoTRx4DkX9AU/sKFEqUBAj32XEGmFrkJbMmuz4AQhOrzCq5nVQI79JHcMdJ7YH4D1FR2ib65bmGUctik9x15Y=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(366016)(7416014)(376014)(1800799024)(23010399003)(10067099003)(261026140227099003)(261021123027099003)(56012099006)(261102123227099003)(261021121427099003)(261009223027099003)(261102124527099003)(261022075727099003)(261028144727099003)(261022105027099003)(261026121527099003)(18002099003)(22082099003)(6133799003)(3023799007);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?LbYIPxoHrGzYyGStoyDuaPkhuwbXHZBdDbOqpYjrt7w7As7QxoDjVd8zXB6N?=
 =?us-ascii?Q?jZplhaz4X0vwXaPSF20FSOxeghla9j+hetbQ4QYkXyuw53Pn5lov4U9kSlRB?=
 =?us-ascii?Q?5SwGx/HHx+9pj+pNOr3YN7UdT5sskurOVBvdfCku0D/Kq7bUBHJCErTCeWX0?=
 =?us-ascii?Q?1cpLWXRBa0Q3pjB9YecfXHT6fWRX52M0Xo5sjwiDLuxZTIbv46slwYHpADWr?=
 =?us-ascii?Q?Qfy1P4Epdvo+0KkkCH3PZmpGC5jRykumt+b+0PPspSYOSrpnFL0WMGh49nY5?=
 =?us-ascii?Q?F+w4sFJxtPlKELIU+FUi9Kd4JpDrY75Bp7ME/72lE2/dBLLCUhWaH+V8KFRc?=
 =?us-ascii?Q?9RYdwqrR8ZErum/6ZyiDVRiAumbXfplbuhkdxXIf+IgvNu4CSV0H+2CqJtQu?=
 =?us-ascii?Q?6tI+2dMYGsKMrTDeti3jnj4fonAOLIlr2mzvs59HM3sSsYRUX11e+qdF3Uag?=
 =?us-ascii?Q?EdwdQ8Ph7PtAFr/TlR/YkM40wWe8WJK29R80e2Lo8ODY4xa0d/xuVTvuLRDU?=
 =?us-ascii?Q?VZsIom5kFWTH32GEQHKwk51qJsgv6REG9KqqSM+jcecRTKoDlbFCWxhz0ezr?=
 =?us-ascii?Q?UKNPELdsqf3v0yUmgNetS/XW1F1Vu6kETvIACAFu4STXReTcBQLSg1000GXH?=
 =?us-ascii?Q?cHfQJYXMxRgVTboVy5WJxLdORCbOVbzzNyzExjurRhh9HEOFDnSLquovzJjl?=
 =?us-ascii?Q?v4RUWJKJnd3i9h3v/iToqE7e4GSBolTsp70iFTEqUMHzeV3V2+WWagVaDKMw?=
 =?us-ascii?Q?FwbfXmm1L9uZwBkSN/fxT9eN+3c2Kgdq3AzM823vg2o1aw8pe6lujAuoZXQr?=
 =?us-ascii?Q?iPf8Ky6yMcXqU6xPKnV1sGY8GjJBG8dw4ThF7s2vZZr0kP96ahK+ue81DOC0?=
 =?us-ascii?Q?Ebo46RIjkH5fvghk7A+2t7IdzKErIyreDGkFR6pbzcdDOE7u0F7whh+afR63?=
 =?us-ascii?Q?oWeoYxazaZbvkeJbMwRGBJZ/9t3zxoTVFTKGZyW0MnDL9me8H7O43qxrT9/K?=
 =?us-ascii?Q?t2Euo54CiLl8ClaETsdrAB+9UucjFNgM4nmh2rN6nE4+hWgOY9AM/SK7XM7G?=
 =?us-ascii?Q?Lb91S8ze/jzMAf8Llr1pV6Fg9pB4Pf7m+sJhjkNLHMMDIpuzmxz+NkpcCbzb?=
 =?us-ascii?Q?Tp0j0p+3Qh3djLrzblKIhrl7Aqs199G4sVUiU5wHAqdoi9faCVUu0T7wmjay?=
 =?us-ascii?Q?XnVrD+4kOfQJZx4BfuyZkJbpnebY/HBLe0wcsvxnZ7LIU8En+6Pwyx85X8VV?=
 =?us-ascii?Q?aQEO4rvbqYZl7A9zy1vAn8K1BZelm+fryp4LI7i7GFZFgufuL9aDHhMq0CDA?=
 =?us-ascii?Q?6XtYjWigdQT1z1pU5UcOatYKSAVmVHfu9teVeeCuKYMibutJCc9JaK458mHD?=
 =?us-ascii?Q?lazfE6pfZPkxywa4Lh5R6y77XweyVgw0yol5ZZ4N8VB7p3RGw6/f1FNHpFpr?=
 =?us-ascii?Q?96+dFgpqkHj0YDuQ035RiZk5Fg2K/hBWmff9KElVwl0LeCO+ERwQO/pGVaHZ?=
 =?us-ascii?Q?suOYDLpVXFnd3/yogdkk3obJRsoz6T3o8q456oVhV4qrrdwR3ndcQMJ1/pmU?=
 =?us-ascii?Q?NeTAjSmcybOzk7l6RV8h7FXJYApfkF75zT6pE7m5yytvc4rYted6DSnc/Rak?=
 =?us-ascii?Q?4m1GFGGFVWPoKQ68kndbKLiGnj3b2fOPKhJIZ9YAVRvGUuyYqSbxriyu4S4x?=
 =?us-ascii?Q?7y58Lr3lGnWGsJVVnZbSWV8fGmstClAgdj7p+Q3Blb97nRFplvcFa/9AKBCS?=
 =?us-ascii?Q?FKN0slX2H/ElhRl/r5FHLopypj5dYn8=3D?=
X-Exchange-RoutingPolicyChecked:
	b/QRzNPhGSDlxtAo/GENYmjIVDMmc3ChYKOQVlggrm2xkOq+qmnQLrqvy98ZH3k3aoNiySduRXn4Ab51FiRfbbicjXO/8zJaKVSCMLi5VOh/13Am+vtNmedD94vlXeNKniqorYQ+vUCFDYZD7HnBkuLZmYi2yeG70Aaj9b9XfeULAt9/hvBF/PM3AuZVc/t8ETaQasbhgbTJW20PyJ7NUR7pCD1Y9zIPlfoAoI3wRG2t7guHN34A2CTXGIr9m8mNAsrWhJ9PqWelorzJR+WmXcpCqrP3V2J/nvOdKItBmdzYU9gsB4W/UEaqijGqsiBVFp4YFKaiAmufW+43B9VNaw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	7XrAD53bLas1eZUDJwN4bkS4RBxOrlyp4sHlh9fOszx+XCcUXkoMDK4srpAJwHoOrrrzLgZGUTiHTufZw47cwpCm1ICYo/p+11M2/fWmYKvvJKvJ5y9hb/8isWot3ByfmpKEZOpq8dN2Wi5mQe5Nzu4vfrtsZAASmuMtMztuKmzG4rDvFwLm/zfbd6R+ZTbWwdHM0xz0jV5ErvPvYvuJjTe7ZhVRhsIRFzZhoX7Cg41okluRwEJKE/S3DQr6EGF5aThUJSxZc6PYxof18DtqLv9736WP1axOLCMg3ZtU9qnZrLJBDnge0vg1rAIbl11x6+rxtsFjZfTNKfWAlHOK8zapKi/EVdLOX93RL+BYO0b3BNBfOU4ssMdW/fDmorHFQ8BRD9fxYSqrooumvuKDN4Ob7qenDg8PIOyit45X9kHFlf9/JhzIumXsA2ZLgm4Sh5gBn6CWFp54XGmAFTcUvDF+xiSE9XR8bOspKV5Wu/jpc/As9UlFCwpxqMqu2iTBWeBDIZpYT7VhAyu1ExWV14xNTKVP2gvr84q/3A8MZUlhvVLDoLaKHpJj6JG5/+emS2lXsuemk/g5C0fpf9qylyGLwa/ae79jj/JDjVtcDRI=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1587dae0-961a-49f1-8f29-08df54c72e28
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 01:04:16.0448
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ALlom0xmW4gxYU05qIsmSA0oh6Y2nr5txAKnN2JI9ZmDz755VCEGShZLCOgU+5zN8aJCCqP6LgJgur/V+0OJJUO43WOd9yf8chAeyx1UA64=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR10MB6743
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 phishscore=0
 spamscore=0 adultscore=0 suspectscore=0 mlxscore=0 malwarescore=0
 lowpriorityscore=0 bulkscore=0 mlxlogscore=999 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612080004
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX3Ux4+sDZSyY4
 raNuGe/Et5LdXZUdGnaVW8AfkNb/uRLtFnB2JI0SpqMSC6gSlxVFiwmzbp2+HVW+U3rs+vh9yaI
 OB/mVvJVQLjWvBkEUHNYlmjJzbY1sggX+J+lXI5CsZ5BUWis+BYa
X-Authority-Analysis: v=2.4 cv=LP/z05W9 c=1 sm=1 tr=0 ts=6b175798 b=1 cx=c_pps
 a=WeWmnZmh0fydH62SvGsd2A==:117 a=WeWmnZmh0fydH62SvGsd2A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=o5oIOnhZENCTenyL_yNV:22 a=yPCof4ZbAAAA:8 a=IMduq9IABdDanU3bb0sA:9
 a=WmVTiCyuxqgg3mnwYu6p:22
X-Proofpoint-GUID: PF2-khFlEayqofWV5sLduqFqd-2rBEif
X-Proofpoint-ORIG-GUID: PF2-khFlEayqofWV5sLduqFqd-2rBEif
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA4MDAwMyBTYWx0ZWRfX3ntOlJHjzWYH
 6c12DbwR9F3L86TnAXGcl4w7PH1UTgZ1XnCZWHxuiGVNf4Az2lpx5mx8YSeNLSGiDaZAQI5aprH
 CrmOeI7mq7AM6tyVut6DomY7Onns37qMT9z7U/nPuoJRGbX8edEW/1UUO14AawI6hMUqdktp7p4
 I1wu4qJVXM9NHJy0BQLA+I4EGHhvxlXqV4V/G3jA4LEEpGpa9jmIVL/LLNzCy3AP0EI0V9tIF19
 06F6rR6g/I7fQ0gu1PgMmZWLP8ARVhVgU4MtX5wN6y5uCumgoQXrlkvlyCPv5B/E3GjANY9UWd0
 PBPDy7Uei7wv/kqZ48odbK4Ec4ZHAx0kjRqIjavyz4cpxrH7Kng6tRmPEVQtw22iZTEjUubC1xi
 WrMxT/FyupvBAkbIxwOeuVseVDIE6XT8Qy7VsqjkQCHWUdIupICqjC8n/rZ/k66i2a2959vzafr
 +ex98ei1alPxVa16G6w==

Global variable BTF can be useful to debuggers without being needed by
the BPF verifier. Add --global to move non-percpu VAR and DATASEC
records, together with their declaration tags, into a .BTF.global file.
Keep the supporting types and per-CPU variables in the main BTF, which
is the status quo. Enabling global variables via pahole does not add new
supporting types to the base BTF: it only adds VAR, DATASEC, and
DECL_TAG entries pointing to the new VARs.

To do this, reuse the existing coloring logic in order to produce a
.BTF.global extension which depends on .BTF, and is a sibling of
.BTF.inline. Unlike the inline case, we do not need to do any generic
color propagation: we're directly marking only the entries that should
go into the .BTF.global extension section.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 tools/bpf/resolve_btfids/btf_colors.c | 30 ++++++++--
 tools/bpf/resolve_btfids/btf_colors.h |  4 +-
 tools/bpf/resolve_btfids/main.c       | 83 ++++++++++++++++++++++++---
 3 files changed, 101 insertions(+), 16 deletions(-)

diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d70e7f22..2ba456cf43d73 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -79,18 +79,19 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
 }
 
 /*
- * Split the `src` into `main_out` base and `inline_out`,
- * according to `colors` array. Relative ordering remains
- * the same as in `src`.
+ * Split src into a main BTF and sibling inline and global extensions,
+ * according to colors. Preserve relative ordering within each output.
+ * Both extensions refer to the final main BTF, never to each other.
  */
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out)
+		       struct btf **main_out, struct btf **inline_out,
+		       struct btf **global_out)
 {
 	LIBBPF_OPTS(btf_new_opts, opts,
 		    .base_btf = (struct btf *)btf__base_btf(src),
 		    .add_layout = btf_header(src)->layout_len != 0,
 	);
-	struct btf *main_btf, *inline_btf = NULL;
+	struct btf *main_btf, *inline_btf = NULL, *global_btf = NULL;
 	__u32 start_id = opts.base_btf ? btf__type_cnt(opts.base_btf) : 1;
 	__u32 type_cnt = btf__type_cnt(src);
 	__u32 *id_map, i;
@@ -98,6 +99,7 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 
 	*main_out = NULL;
 	*inline_out = NULL;
+	*global_out = NULL;
 	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
 	if (!id_map)
 		return -ENOMEM;
@@ -107,7 +109,7 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 	btf__set_endianness(main_btf, btf__endianness(src));
 	/* Copy MAIN and SHARED marked types to `main_out`. */
 	for (i = start_id; i < type_cnt; i++) {
-		if (colors[i] == BTF_COLOR_LOC)
+		if (colors[i] == BTF_COLOR_LOC || colors[i] == BTF_COLOR_GLOBAL)
 			continue;
 		err = btf__add_type(main_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
@@ -131,13 +133,29 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 			goto out;
 		id_map[i - start_id] = err;
 	}
+	global_btf = btf__new_empty_split(main_btf);
+	if (!global_btf) {
+		err = -ENOMEM;
+		goto out;
+	}
+	for (i = start_id; i < type_cnt; i++) {
+		if (colors[i] != BTF_COLOR_GLOBAL)
+			continue;
+		err = btf__add_type(global_btf, src, btf__type_by_id(src, i));
+		if (err < 0)
+			goto out;
+		id_map[i - start_id] = err;
+	}
 	remap(main_btf, id_map, start_id);
 	remap(inline_btf, id_map, start_id);
+	remap(global_btf, id_map, start_id);
 	*main_out = main_btf;
 	*inline_out = inline_btf;
+	*global_out = global_btf;
 	free(id_map);
 	return 0;
 out:
+	btf__free(global_btf);
 	btf__free(inline_btf);
 	btf__free(main_btf);
 	free(id_map);
diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
index 56a85a242d6bd..ae0daf6ac7fba 100644
--- a/tools/bpf/resolve_btfids/btf_colors.h
+++ b/tools/bpf/resolve_btfids/btf_colors.h
@@ -9,6 +9,7 @@ enum btf_color {
 	BTF_COLOR_MAIN = 1,
 	BTF_COLOR_LOC = 2,
 	BTF_COLOR_SHARED = BTF_COLOR_MAIN | BTF_COLOR_LOC,
+	BTF_COLOR_GLOBAL = 4,
 };
 
 #define BTF_SHA256_DIGEST_LENGTH	32
@@ -19,6 +20,7 @@ void btf_mark_reachable(struct btf *btf, __u32 root, enum btf_color color,
 			__u8 *colors, __u32 *worklist);
 
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out);
+		       struct btf **main_out, struct btf **inline_out,
+		       struct btf **global_out);
 
 #endif
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301e88f3e..709e77b3460a0 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -150,9 +150,11 @@ struct object {
 	struct btf *btf;
 	struct btf *base_btf;
 	struct btf *inline_btf;
+	struct btf *global_btf;
 	struct btf *orig_btf;
 	bool distill_base;
 	bool extract_inline;
+	bool extract_global;
 
 	struct {
 		int		 fd;
@@ -1829,23 +1831,77 @@ static int color_btf(struct object *obj, __u8 *colors)
 	return 0;
 }
 
-static int extract_inline_btf(struct object *obj)
+static void color_global_btf(struct btf *btf, __u8 *colors)
 {
-	struct btf *btf = obj->btf, *main_btf, *inline_btf;
+	const struct btf *base = btf__base_btf(btf);
+	u32 start_id = base ? btf__type_cnt(base) : 1;
+	u32 type_cnt = btf__type_cnt(btf), i, j;
+
+	/*
+	 * BTF has always contained all data structure types, regardless of
+	 * whether they are referenced by a VAR. Enabling global variable BTF
+	 * does not introduce new types other than VAR or DATASEC. As a result,
+	 * there's no need to propagate colors from the VARs down to referenced
+	 * types. Mark the percpu data as MAIN and all other VAR / DATASEC to be
+	 * included in the global output. Since the same VAR could be referenced
+	 * by multiple DATASEC entries, be sure to avoid overwriting a MAIN color
+	 * with GLOBAL, as that could break a percpu DATASEC reference.
+	 */
+	for (i = start_id; i < type_cnt; i++)
+		if (btf_is_var(btf__type_by_id(btf, i)))
+			colors[i] = BTF_COLOR_GLOBAL;
+	for (i = start_id; i < type_cnt; i++) {
+		const struct btf_type *t = btf__type_by_id(btf, i);
+		const struct btf_var_secinfo *vsi;
+		u8 color;
+
+		if (!btf_is_datasec(t))
+			continue;
+		color = !strcmp(btf__name_by_offset(btf, t->name_off), ".data..percpu") ?
+			BTF_COLOR_MAIN : BTF_COLOR_GLOBAL;
+		colors[i] = color;
+		vsi = btf_var_secinfos(t);
+		for (j = 0; j < btf_vlen(t); j++)
+			if (vsi[j].type >= start_id &&
+			    colors[vsi[j].type] != BTF_COLOR_MAIN)
+				colors[vsi[j].type] = color;
+	}
+	/* Mark DECL_TAGs the same as the VAR they modify */
+	for (i = start_id; i < type_cnt; i++) {
+		const struct btf_type *t = btf__type_by_id(btf, i);
+
+		if (btf_is_decl_tag(t) && t->type >= start_id &&
+		    colors[t->type] == BTF_COLOR_GLOBAL)
+			colors[i] = BTF_COLOR_GLOBAL;
+	}
+}
+
+static int split_btf(struct object *obj)
+{
+	struct btf *btf = obj->btf, *main_btf, *inline_btf, *global_btf;
 	__u8 *colors;
 	int err;
 
 	colors = calloc(btf__type_cnt(btf), sizeof(*colors));
 	if (!colors)
 		return -ENOMEM;
-	err = color_btf(obj, colors);
+	err = obj->extract_inline ? color_btf(obj, colors) : 0;
 	if (err)
 		goto out;
-	err = btf_split_by_color(btf, colors, &main_btf, &inline_btf);
+	if (obj->extract_global)
+		color_global_btf(btf, colors);
+	err = btf_split_by_color(btf, colors, &main_btf, &inline_btf, &global_btf);
 	if (!err) {
 		obj->orig_btf = btf;
 		obj->btf = main_btf;
-		obj->inline_btf = inline_btf;
+		if (obj->extract_inline)
+			obj->inline_btf = inline_btf;
+		else
+			btf__free(inline_btf);
+		if (obj->extract_global)
+			obj->global_btf = global_btf;
+		else
+			btf__free(global_btf);
 	}
 out:
 	free(colors);
@@ -1947,10 +2003,10 @@ static int finalize_btf(struct object *obj)
 		return err;
 	}
 
-	if (obj->extract_inline) {
-		err = extract_inline_btf(obj);
+	if (obj->extract_inline || obj->extract_global) {
+		err = split_btf(obj);
 		if (err) {
-			pr_err("FAILED to extract inline BTF: %s\n", strerror(-err));
+			pr_err("FAILED to split BTF: %s\n", strerror(-err));
 			return err;
 		}
 	}
@@ -2120,6 +2176,8 @@ int main(int argc, const char **argv)
 			    "distill --btf_base and emit .BTF.base section data"),
 		OPT_BOOLEAN(0, "inline", &obj.extract_inline,
 			    "extract location BTF into a .BTF.inline file"),
+		OPT_BOOLEAN(0, "global", &obj.extract_global,
+			    "extract non-per-CPU variables into a .BTF.global file"),
 		OPT_BOOLEAN(0, "fmodret_scan", &fmodret_scan,
 			    "tag the functions which return errors as fmod_ret targets"),
 		OPT_STRING(0, "fmodret_deny", &fmodret_deny, "file",
@@ -2223,16 +2281,23 @@ int main(int argc, const char **argv)
 		if (err)
 			goto out;
 	}
+	if (obj.global_btf) {
+		err = make_out_path(out_path, sizeof(out_path), obj.path, BTF_ELF_SEC ".global");
+		err = err ?: dump_raw_btf(obj.global_btf, out_path);
+		if (err)
+			goto out;
+	}
 
 	err = fatal_warnings && warnings ? -1 : 0;
 out:
 	free_btf_links(&btf_links);
 	/*
-	 * Free BTFs in reverse dependency order.  inline_btf borrows obj.btf;
+	 * Free BTFs in reverse dependency order. global/inline borrow obj.btf;
 	 * obj.btf can borrow a base owned by orig_btf or obj.base_btf, and
 	 * orig_btf can also borrow obj.base_btf.
 	 */
 	btf__free(obj.inline_btf);
+	btf__free(obj.global_btf);
 	btf__free(obj.btf);
 	btf__free(obj.orig_btf);
 	btf__free(obj.base_btf);
-- 
2.52.0

