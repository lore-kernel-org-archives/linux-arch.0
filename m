Authentication-Results: smtp.subspace.kernel.org; arc=fail smtp.remote-ip=205.220.177.32
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=fail;
	t=1797496379;
	b=ZEVRQLaXFe1VBCJH5BbDK7CuV7vT6bUmaOuOedJheVQkdklqasRaG9/f3OhUKxQs0mad
	 Tfk8iVj54W0mFxhx9avXUZE3xNGNZRi703UBcqdluPHr7ra4s94tfFRNSiHy8ALGMhKVj
	 VH3rrtMf3LOwjlHDLvV9rA2h9QEXcFR7mK58Y+33z22E0xd5b4m37IE5S7DNPF/Thw4bL
	 WUmN5V26dcPWfNGQki/Kqx6hnJdWc1uDi3EPngmXyI5WyuKVxamgx1jKRKgrR6KRbc6eP
	 6Yp+cSFDviBUaZ3sgz0SR+YL2MK2wdy7MWcCRoq7LZv6fhmCmmTq7/AgsvN3n+WGaYQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797496379;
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
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Authority-Analysis;
	bh=HjAQWZqRtJOI3ZcENehxubPJdv0ihSQJkAJ+G72UlfI=;
	b=ZdqhDitU7RSf04k9NvTrqqUGxe8rp9L8795dbUN/JFh1TtZwv+8hacN0h826QlofiyWF
	 E9qqlZ4a2fTTge6HD1H8uk6kcVJNq/pr/4ogA6N8OKqizC2RLaFBIz0BY8KPrRxiNY4u/
	 w9mml7MNAcP7dIcQZUO2MR0fMQhhZNAB2T2aXuL+1hJqwaP0Bj90C9VAX8khZQAkjJNUt
	 tBV+PoSaxsHoBFD+4kWKLK0SHMqgfY00UlveFpoGn+TDqXYQIc4qkA9sSfkB4juyYrf1W
	 9OgwfzGp+bp5OMX8d0DUE5eXe8l2NDSUjQM31JBfnFxge+pdcVeLPZWtPnWMP0vaXeA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oracle.com;
	spf=pass smtp.mailfrom=oracle.com;
	dkim=pass header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jyBQ78Yy;
	dkim=pass header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rtZdg23j;
	arc=fail smtp.remote-ip=205.220.177.32
Received: from mx0b-00069f02.pphosted.com (mx0b-00069f02.pphosted.com [205.220.177.32])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6ECC606A693;
	Thu, 17 Dec 2026 08:32:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C6ECC606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=oracle.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oracle.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=oracle.com header.i=@oracle.com header.a=rsa-sha256 header.s=corp-2026-11-19 header.b=jyBQ78Yy;
	dkim=pass (1024-bit key) header.d=oracle.onmicrosoft.com header.i=@oracle.onmicrosoft.com header.a=rsa-sha256 header.s=selector2-oracle-onmicrosoft-com header.b=rtZdg23j
Received: from pps.filterd (m0246630.ppops.net [127.0.0.1])
	by mx0b-00069f02.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH003g73045257;
	Thu, 17 Dec 2026 08:32:16 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=oracle.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	corp-2026-11-19; bh=HjAQWZqRtJOI3ZcENehxubPJdv0ihSQJkAJ+G72UlfI=; b=
	jyBQ78Yyv7sfD2+rmKAlLwwTa1uy9pZIuj/TlYPwFkwChUx/t4amhMvNeSDLaER7
	ep/YiXRrR7JKYobxziMAILZ75NScI7PeNRcCN5MuZK42PFDt3+85ptSPnUNynAb0
	vHj43pJ7NSXTpRuCjli8uetVhesgtcGSM9ImdLot/J9zpzpldlZGJ94jeS8PlDtZ
	VfMuryzeIg5qw+9+T9NTscIXyimyiAtGW4SDi0XCB/iqA3OrMhpHvaa5i1teqCLZ
	jEpoL2kHdqkTX2T4JCdmLHq4CSjY/4tJew2XgUlR/pwuvIl4ClI+umJmCe26gPd6
	pzEsO51MgEx/Ah2Gyjv0vQ==
Received: from iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (iadpaimrmta01.appoci.oracle.com [130.35.100.223])
	by mx0b-00069f02.pphosted.com (PPS) with ESMTPS id 4jgyen7m58-1
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=OK);
	Thu, 17 Dec 2026 08:32:15 +0000 (GMT)
Received: from pps.filterd (iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com [127.0.0.1])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7dR253229124;
	Thu, 17 Dec 2026 08:32:15 GMT
Received: from ch5pr02cu005.outbound.protection.outlook.com (mail-northcentralusazon11012023.outbound.protection.outlook.com [40.107.200.23])
	by iadpaimrmta01.imrmtpd1.prodappiadaev1.oraclevcn.com (PPS) with ESMTPS id 4jmam6u57w-2
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=FAIL);
	Thu, 17 Dec 2026 08:32:15 +0000 (GMT)
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T0bSfWfWzh4IvlnmrLx8fr+WzAO2IyZf5HJk1vUwJJAJW/tOxCghdUVxxsd82e0+qfvVDxax9mQN1FkWSMQEZPN40ypXrcRa+weUZhXcrsR5iCAtdNkEIAsdrVuXJKfC0lDB8yZ5oaG/6u11g8tpnQXFI5b92V+oP3O854eaDaZtt+Fn+OawgQpZOlSfTgyiK9lRLOax058qYMVI4SVg8tsvA+OUSKgPoE7FkUsFzyRd3CaBxysDbhZxXe/OwP5YVmejGMUUJaJPMy8+yM5HazQfq8avkTByfTYAAEpxaX3aCFaFmCaaFRhS7gMaea8iI+9ToqsTgApkyBaBSwQaPg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HjAQWZqRtJOI3ZcENehxubPJdv0ihSQJkAJ+G72UlfI=;
 b=d6PCQSjRvJNIz0ukDp0sKiy7X8/FLZKkOxOsBTGUtFhAY0frSAo23QRGb56yPmoen9xwue4ysDvr74zLskqLK2ALRaZV+Mw/Z3EQbKRWCKyVSq4n/n99237+GTP6h5emK3GaHFLlcJ6rGesdkEgtrsHCS0H6LKX7VyMznhBCtU9+c2FPz+0VIW/Oft6djq3Rpr5uDIehkf+EKQHAqPicv72IWXLUa1C/gr+QdLlHNeR0q1AS8bIwYw6Jcy84q2BdWUiqEkWyLjVpjElvd6VmHJ4kfvVNyAwhtXCfRbMNI1z3qaiAI4avpcQhzK5rfEPcoxKt5j4eRADUwXNf2EO3Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=oracle.com; dmarc=pass action=none header.from=oracle.com;
 dkim=pass header.d=oracle.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=oracle.onmicrosoft.com; s=selector2-oracle-onmicrosoft-com;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=HjAQWZqRtJOI3ZcENehxubPJdv0ihSQJkAJ+G72UlfI=;
 b=rtZdg23jVmW0eE/70HFARCuvGg7WnD4fG2lEzdyou1goNbphPnxNPM5yBaKBSVBtnVU+1KPXKCESvk8OMeoO3pb9WArbszIW5+vWgtf+HtsiszCIC4f2VDXNzwNvXYaFhPvzbBzxzFrf4xEjcjxKa4pwtRNkoBqfAJTfYzJ4eUs=
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=oracle.com;
Received: from SN6PR10MB2557.namprd10.prod.outlook.com (2603:10b6:805:3f::22)
 by CH3PR10MB7305.namprd10.prod.outlook.com (2603:10b6:610:12e::6) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 08:32:08 +0000
Received: from SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73]) by SN6PR10MB2557.namprd10.prod.outlook.com
 ([fe80::fbe3:8d9e:af79:5c73%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 08:32:08 +0000
From: Stephen Brennan <stephen.s.brennan@oracle.com>
To: bpf@vger.kernel.org, linux-arch@vger.kernel.org,
        linux-debuggers@vger.kernel.org, linux-kbuild@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-kselftest@vger.kernel.org,
        linux-modules@vger.kernel.org
Cc: Aaron Tomlin <atomlin@atomlin.com>, Alan Maguire <almagui@kernel.org>,
        Alexei Starovoitov <ast@kernel.org>,
        Andrew Morton <akpm@linux-foundation.org>,
        Andrii Nakryiko <andrii@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Daniel Gomez <da.gomez@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Luis Chamberlain <mcgrof@kernel.org>,
        Martin KaFai Lau <martin.lau@linux.dev>,
        Nathan Chancellor <nathan@kernel.org>, Nicolas Schier <nsc@kernel.org>,
        Omar Sandoval <osandov@osandov.com>, Petr Pavlu <petr.pavlu@suse.com>,
        Sami Tolvanen <samitolvanen@google.com>, Shuah Khan <shuah@kernel.org>,
        Song Liu <song@kernel.org>,
        Stephen Brennan <stephen.s.brennan@oracle.com>,
        Yonghong Song <yonghong.song@linux.dev>
Subject: [PATCH bpf-next v2 1/3] bpf: rename various "inline" references to "extra"
Date: Thu, 17 Dec 2026 00:31:57 -0800
Message-ID: <20261217083203.680771-2-stephen.s.brennan@oracle.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
References: <20261217083203.680771-1-stephen.s.brennan@oracle.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BL1PR13CA0222.namprd13.prod.outlook.com
 (2603:10b6:208:2bf::17) To SN6PR10MB2557.namprd10.prod.outlook.com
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
X-MS-TrafficTypeDiagnostic: SN6PR10MB2557:EE_|CH3PR10MB7305:EE_
X-MS-Office365-Filtering-Correlation-Id: 6d991b32-ccdf-471c-73b6-08df5c183cca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam:
	BCL:0;ARA:13230040|376014|7416014|23010399003|1800799024|366016|56012099006|261009221227099003|261009223027099003|6133799003|3023799007|22082099003|18002099003|261022075727099003|261022113327099003|261026130827099003|261028144727099003|261026135527099003|261022105027099003|261026140227099003|261022115727099003|261026121527099003|261021123027099003|261021135927099003|261102123227099003|261021130227099003|261021133027099003|261021121427099003|10067099003|261102130727099003;
X-Microsoft-Antispam-Message-Info:
	11skE1/2gLMud6WR0HE6hHnmVtOr7afgI/L3zgnWQxQPrr0oUWfpqoKqbk9uXdplRFjRl9zKwWxKsUjxxe3pb2Rm7X+RLhe1foAly0DHjpMg9Ilfjz6aGH5EoGthHh0CzNsKvgKGoXfWmF1t1J1Im/K3pRrq/S3O6jS/tcDRkfLkPbksWeNGNAuJPVQmw/ulaXizN1pv4Jy4WZLQRj92n88eaIzsVXNNlGm8JEKi6nxN7xo7Si93el61JjFApgi43JilFl2rfONMxc8ycelBzZuOz8dI9RbBzUU++VbHjGtg4dCYzxV1PxE2mFrJ6Oeyn0BXAVhIIw5gI9GmcISFJwQGjIj8UMAJi69EIuUsJS6/2pISVGN7oLPsv/PxzpCEGONF63UpGU57j/RiKK/k3G+7L2UPxgstz6/fbLk4vZRO6oHCa4WANLFsMpT0/rQ8dUDIqhy0aECx0omVhquERehQRJpfHNk5aV/mZEiMqHo6ZbAFe7giVwJXH4cy2VP5aFodJDjoumjJH5Qp8PYjNTy7MiM2xM3A5O9jEA0sA5yPD9qtBQpHnyQ32ogv6RgWnnT65YxDwPKncOLSGv6dLu1eKTohg494jI74+yBuGpxtbZ4HXonjYm4YfIS/EsM68Z7qHkY/SpKAbISuXgKUnK2+boceN+cPvQoWlQOsGfE=
X-Forefront-Antispam-Report:
	CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:SN6PR10MB2557.namprd10.prod.outlook.com;PTR:;CAT:NONE;SFS:(13230040)(376014)(7416014)(23010399003)(1800799024)(366016)(56012099006)(261009221227099003)(261009223027099003)(6133799003)(3023799007)(22082099003)(18002099003)(261022075727099003)(261022113327099003)(261026130827099003)(261028144727099003)(261026135527099003)(261022105027099003)(261026140227099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021135927099003)(261102123227099003)(261021130227099003)(261021133027099003)(261021121427099003)(10067099003)(261102130727099003);DIR:OUT;SFP:1101;
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0:
	=?us-ascii?Q?j8uuAzxUzHyZvQAT73sIt9HQ5aYWuvKutnCekS1VT4YW0/ALL8VnH7sadj+w?=
 =?us-ascii?Q?foTVPKGYKQoxx1G8iT8q5hzBQb9EsOlRZmrQ31fEa9bwowC10r5lUMHiZV7o?=
 =?us-ascii?Q?FgBCqLAJDib22MFJl4pM62J8YFN/TmNVy4tCS1xrAQQ8Ldphe7AX/j1nwecs?=
 =?us-ascii?Q?yd0NWhHpEE3GVY/WdgDhkPB2uN3QqOpMhiS+LA05h6851esNpiL04ui4myAR?=
 =?us-ascii?Q?TvXKZMWHOJef6AX+mkPW0a8o2vSq/OxpyRcbIh5kPxu5gQ/VYzfUK/ytZFRc?=
 =?us-ascii?Q?bYm5IZNFkc8pGTgE5rCudS9EWkhZf8+YGJzydzMtoEtho3kp19FbL9C8VCUC?=
 =?us-ascii?Q?MBJWFNaHBZBzYfUglRwN7XZzAeVK3VE43okZxyOOM3onX6vl4gOZEPW/MO0Y?=
 =?us-ascii?Q?CSN03PSHT4z4sI2H0JpW+DCX5ENr69oyh7DZzPFcXV4JX/GwX9BEeQmPdQ5w?=
 =?us-ascii?Q?gCy8sUYewaM7vfNOIO2AzRTJWHTw6rtSZpZrFvlRd6vGf7sPgaXML+Vjf85d?=
 =?us-ascii?Q?D3W32C8MqDedbcjaRWM6FZlbv2+jKKDkZxQFecaZBiqdYAYsdeR40I1Wx2hN?=
 =?us-ascii?Q?P8B88R6ncvRykExZNJoa5pb2kZJNmWhcCer1GNZ7066IMpbbmKm66PILrDIi?=
 =?us-ascii?Q?ZankUsgb5noQpaqH95Ab8+TkvMff5cpMf0BnL+V3Zq1GSrqLNZg/RG6YQWs9?=
 =?us-ascii?Q?FwipYwH75xzrX3qW7gnYIm8S/YON/d5cIj0KLDbsRRCa+q3HJq/1yAdW0+l8?=
 =?us-ascii?Q?nPTBmQJYSmFr5D4s+X+ScnXKDmJ+9cxtefVA8Mq3+nBLFHjprqLPyLhRdTI8?=
 =?us-ascii?Q?rHUyujAIqKNdDBZ1x7D4zJibveO8qbVknqqby5KmFU1o4J5PBiO3xG/P1YXc?=
 =?us-ascii?Q?YJCvIGjk6DJwt+S/TbIXZS8rWedUzaUpaNRL/t7dI9WmbJhS3C6Jxp3vGTg0?=
 =?us-ascii?Q?8yO81+FzDlkpobMpFPcEmPvvpMWaa7ytsJIjKapXwep7Jerqf4FBpjxaGTeT?=
 =?us-ascii?Q?ch7FckOxIFnF/cVXDdWxzXhpiGAGLfT1jh82PD3TjFhNEkdzcSavCjeURw1Y?=
 =?us-ascii?Q?BmP6V17aFujGtqKrsUf8AiOQcz+ATkq1GiotFdTCr9HevHGNeVG5A7gOiQfH?=
 =?us-ascii?Q?Ciyk3LSVXZhu/23SfwyB6DhWPApQpzght2mOgyXH9tmQ6cKq2P2C5s0KwPXn?=
 =?us-ascii?Q?Q0iDojB9jDeCiEZKm202/Q+VPhFrtWvHucJLiHfxoiSHi9LvrdpONuJaYa4R?=
 =?us-ascii?Q?vpUINibfcXYyHwjmIF9G7NwMlRnNdAakFuwBRvln0UmGbxfdavVXs+NuWH6y?=
 =?us-ascii?Q?8Tqhzb6MSnWeshtsYdOrzspw+8iHXzMsgSupAz9Uf0z7Bzf6+9RI+knf7Y1M?=
 =?us-ascii?Q?QpA/0jA4KPQtLpeUXWzecltvFIKYlErfv2sMG0dqSyky6VJH0x3FtiqES2rR?=
 =?us-ascii?Q?pc+VMlxxTNvno6z4+dp8vwS4Xw2avvFVjR5d0nzP8BzRepNoa5aK4E2sluf0?=
 =?us-ascii?Q?B2HeYNirEnQXZeY3HnP0e/vcitByBdekcUAE9rXzYRMlrxF5u6Ff/gljGP99?=
 =?us-ascii?Q?4W8dB0ybeZQZM4S9oSy/pi0B/qCzMAcAv7y+2WMPoMMV0KvFHi/DGdRPsq7q?=
 =?us-ascii?Q?S5GtVXrxHOy92tbKrhaPdszPwKifAlcih3YgeOKpK4ngkok4MtMa4GCiM4tE?=
 =?us-ascii?Q?WVueESeKy0uIOAD8/jMMkf8E7H+p727QqL+dlsV8/OdWk/LvjL6GVxn8AfBM?=
 =?us-ascii?Q?5UxoUQTPHEfSEMWgVy3NOEJVgEOgj6Q=3D?=
X-Exchange-RoutingPolicyChecked:
	Xb14HJF/hQ0b/ZshfDfrdwfa/NmMONBjYvn+IOos3g4o7TNBlz5k7LiHfVTUzUDyGNSlnONmMlRxWp3z7PYjqTwuEZ0bntfc5y3IydwiXai+XN63N3+gDNfoRClIb98cOd9BFjBPEkU4fSiGpA1+Z1EYM/MvY3JshRBsC9gb3smJTNenUXmDFANPddC+dhbFDIhzozOCFBO7O7wGfE96Q/2EGEzDBYRbpWF6yyGYhcSw7bI9wkxUCYT3rr7UL6Z5WAY5prp5fTCVmHjxpU1dkpmXQWD+a9eY521s6zsqbC3XvNwKVOGp3u3hU223kpJSEx0ZNuvMVkugm2NdfPMxGw==
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-ExternalHop-MessageData-0:
	ldt6JHQk07UghkYE5v/WBjhnp4HJhaPrJCQ2Ma9yUaDa/hXGsDqByprfdQXaA6tulRBGG+9f06el1nMqpHIstKLddHNU/OK5cVca/CEAUuE7vBgLEbY5sOzIayEgzW6cG8iWv86agF/iEv7dWry00AHxWzUOavabda5a4x9apEkTFNU3uMLFF1jfURLmq2TXhKWNgTlT8AcyO7eT90UiXVa1DxEHx8WeNnMxfxAXBxVfPqYdJLuXWax54i6GG2zt84bJYs5kfC294wJaiY6pB9nsTjfITMeziG4sM+k4fHwhKa1+eLnBZQY9DFWXSvdVfo1Qdy6RhAOGUH7yH+m/r+eI+Hl5Wow+pHQ91qTCvaCLJmd/lrEBUiBPOBeLhoV7lNedujZsuwMuUAusfbPN1cn52AUiYgxWIbeD3v9VN7COMvidNJSCTt+aoVcoEvrZA+bhDHqPepXNolp4nU2A9bzVxV+lRhTpGPb4Vnz/UVKnI/VEIZDbueLXnQOngPEIZjvx066ffkUmJdgodz+VQzvNTRV5U+pdrbNKdGXqGntsEJI4PsgDp8qGkCSl8sGpAzlfbAKLGqbClsoDnhoWYe7QEfr+Gc6P/88Pt+UKG1Q=
X-OriginatorOrg: oracle.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d991b32-ccdf-471c-73b6-08df5c183cca
X-MS-Exchange-CrossTenant-AuthSource: SN6PR10MB2557.namprd10.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 08:32:08.1282
 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 4e2c6054-71cb-48f1-bd6c-3a9705aca71b
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1JJwfYqEOo1GSazV6nvIczMJjcjYekM6ETZMtu3fJhKuyJW8afVqNfz8AVqLetjpWoJllV46ktB+ffogc8OVPJNZ4J977zfV9uXwdtkw4rQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR10MB7305
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=notspam policy=default score=0 spamscore=0
 adultscore=0 phishscore=0 mlxscore=0 mlxlogscore=999 malwarescore=0
 lowpriorityscore=0 suspectscore=0 bulkscore=0 classifier=spam adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170033
X-Proofpoint-ORIG-GUID: 6H8_cMrIW-crX10WYscP1lzNq_cHE4e1
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX706M/byA8o0A
 5CX7l26aZXEjYYKIJe1uEJjCZhBY2g+4ezfHcH2w2GHnYt7CZWKs8XAv/ECIdGlwcDpBOmCLIjp
 KSWE/UDgwrIsl4A9h264A23q47Y7H9Oagu8KT02TWh4wIVrwdGKY29MjRKGhsu41Bxx5APmoSyu
 JgYpYT6/z/dGPCwXRdvlQNafGoBWm04+Uac0JwP/1vvXuanTc/LWiRZuXJP9KIQoebH4HzpjAJ9
 LHX8Kfjeo7jmn9Fm7BgbUEpsbVe6VsHqMJoMIUTYAgss3C9EvUORzN2uv8DkAb5QwlbEbmCAcXs
 9GPDJYt/gC/7X+gyAB4aW2dhKOSG6VGQuzxfsVhwmI75myAz3GHEOr74LqPCuMdR69JR4HxlgY7
 cpM5tglLek5wqJ0ERh399vy9BIIzKlF+a2E1MmIHp+hl4MxagFsxfzV/xhz7EelAXb8wXir//WV
 mV9kPlMZvQTnCChoVwYeO6NoM3PJSoeU2D8h6ne4=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDAzMyBTYWx0ZWRfX7UIyPAGRPyDX
 XnXCQxn1Y7vnOqFKat3i7w7ne32nloo40Ehhoke0liEIVTq9PkV9xtfUMLLJUlGxj8Zs6KuFx46
 Gmos/I3Qi6w4iE/mLmdnE+9t29JNpVPfrxTjdQl80AhFUBBtJfSM
X-Proofpoint-GUID: 6H8_cMrIW-crX10WYscP1lzNq_cHE4e1
X-Authority-Analysis: v=2.4 cv=K+K3jCWI c=1 sm=1 tr=0 ts=6b239e0f b=1 cx=c_pps
 a=zPCbziy225d3KhSqZt3L1A==:117 a=zPCbziy225d3KhSqZt3L1A==:17
 a=6eWqkTHjU83fiwn7nKZWdM+Sl24=:19 a=z/mQ4Ysz8XfWz/Q5cLBRGdckG28=:19
 a=lCpzRmAYbLLaTzLvsPZ7Mbvzbb8=:19 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=GoEa3M9JfhUA:10 a=VkNPw1HP01LnGYTKEx00:22 a=jiCTI4zE5U7BLdzWsZGv:22
 a=x4eqshVgHu-cdnggieHk:22 a=yPCof4ZbAAAA:8 a=RywBhuv70fYNbfF898gA:9
 a=5yU3S35YU4bGjq-dph-N:22 a=Bho9c0fBagfJEIQBS7DQ:22 cc=ntf awl=host:12091

We've already renamed the sysfs suffix from ".inline" to ".extra".
However, more internal elements need renaming:

 * The ELF section should be named .BTF.extra
 * The kernel module name should be btf_vmlinux_extra
 * The Kconfig name should be CONFIG_DEBUG_INFO_BTF_EXTRA

In addition to these global renames, adjust local variable names and
comments to refer to "extra" BTF rather than "inline" where appropriate.
There are no intended changes to the BTF itself.

Signed-off-by: Stephen Brennan <stephen.s.brennan@oracle.com>
---
 .gitignore                            |   1 +
 Makefile                              |   2 +-
 include/asm-generic/vmlinux.lds.h     |  26 ++--
 include/linux/btf.h                   |   2 +-
 include/linux/module.h                |   6 +-
 kernel/bpf/Makefile                   |   2 +-
 kernel/bpf/btf.c                      | 170 +++++++++++++-------------
 kernel/bpf/btf_vmlinux_extra.c        |  29 +++++
 kernel/bpf/btf_vmlinux_inline.c       |  29 -----
 kernel/module/main.c                  |  10 +-
 lib/Kconfig.debug                     |  12 +-
 scripts/Makefile.btf                  |  10 +-
 scripts/gen-btf.sh                    |  36 +++---
 scripts/link-vmlinux.sh               |   4 +-
 scripts/package/kernel.spec           |   4 +-
 scripts/remove-stale-files            |   2 +
 tools/bpf/resolve_btfids/btf_colors.c |  22 ++--
 tools/bpf/resolve_btfids/btf_colors.h |   2 +-
 tools/bpf/resolve_btfids/main.c       |  38 +++---
 tools/testing/selftests/bpf/config    |   2 +-
 20 files changed, 208 insertions(+), 201 deletions(-)
 create mode 100644 kernel/bpf/btf_vmlinux_extra.c
 delete mode 100644 kernel/bpf/btf_vmlinux_inline.c

diff --git a/.gitignore b/.gitignore
index f3efefe2db77a..230ab76ca565b 100644
--- a/.gitignore
+++ b/.gitignore
@@ -74,6 +74,7 @@ modules.order
 /vmlinux.thinlto-index
 /vmlinux.unstripped
 /vmlinux.BTF.inline
+/vmlinux.BTF.extra
 /vmlinux-gdb.py
 /vmlinuz
 /System.map
diff --git a/Makefile b/Makefile
index f12dc7a087f59..d95e6896c5f21 100644
--- a/Makefile
+++ b/Makefile
@@ -1781,7 +1781,7 @@ endif # CONFIG_MODULES
 CLEAN_FILES += vmlinux.symvers modules-only.symvers \
 	       modules.builtin modules.builtin.modinfo modules.nsdeps \
 	       modules.builtin.ranges vmlinux.o.map vmlinux.unstripped \
-	       vmlinux.BTF.inline \
+	       vmlinux.BTF.extra \
 	       vmlinux.thinlto-index builtin.order \
 	       compile_commands.json rust/test \
 	       rust-project.json .vmlinux.objs .vmlinux.export.c \
diff --git a/include/asm-generic/vmlinux.lds.h b/include/asm-generic/vmlinux.lds.h
index 3eb732942d699..926c55395be9a 100644
--- a/include/asm-generic/vmlinux.lds.h
+++ b/include/asm-generic/vmlinux.lds.h
@@ -675,33 +675,33 @@
 /*
  * .BTF
  */
-#ifdef CONFIG_DEBUG_INFO_BTF_INLINE
-#define BTF_INLINE							\
+#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA
+#define BTF_EXTRA							\
 	. = ALIGN(PAGE_SIZE);						\
-	.BTF.inline : AT(ADDR(.BTF.inline) - LOAD_OFFSET) {		\
-		BOUNDED_SECTION_BY(.BTF.inline, _BTF_inline)		\
+	.BTF.extra : AT(ADDR(.BTF.extra) - LOAD_OFFSET) {		\
+		BOUNDED_SECTION_BY(.BTF.extra, _BTF_extra)		\
 	}
 #else
-#define BTF_INLINE
+#define BTF_EXTRA
 #endif
 
-#ifdef CONFIG_DEBUG_INFO_BTF_INLINE_MODULE
+#ifdef CONFIG_DEBUG_INFO_BTF_EXTRA_MODULE
 /* __MODULE_NAME_LEN + SHA-256 digest + u32 BTF size */
 #ifdef CONFIG_64BIT
 #define BTF_LINK_SIZE	(64 - 8 + 32 + 4)
 #else
 #define BTF_LINK_SIZE	(64 - 4 + 32 + 4)
 #endif
-#define BTF_INLINE_LINK						\
+#define BTF_EXTRA_LINK						\
 	. = ALIGN(PAGE_SIZE);					\
-	.BTF.inline.link : AT(ADDR(.BTF.inline.link) - LOAD_OFFSET) { \
-		__start_BTF_inline_link = .;				\
+	.BTF.extra.link : AT(ADDR(.BTF.extra.link) - LOAD_OFFSET) { \
+		__start_BTF_extra_link = .;				\
 		BYTE(0)						\
 		. += BTF_LINK_SIZE - 1;					\
-		__stop_BTF_inline_link = .;				\
+		__stop_BTF_extra_link = .;				\
 	}
 #else
-#define BTF_INLINE_LINK
+#define BTF_EXTRA_LINK
 #endif
 
 #ifdef CONFIG_DEBUG_INFO_BTF
@@ -710,8 +710,8 @@
 	.BTF : AT(ADDR(.BTF) - LOAD_OFFSET) {				\
 		BOUNDED_SECTION_BY(.BTF, _BTF)				\
 	}								\
-	BTF_INLINE							\
-	BTF_INLINE_LINK						\
+	BTF_EXTRA							\
+	BTF_EXTRA_LINK							\
 	. = ALIGN(PAGE_SIZE);						\
 	.BTF_ids : AT(ADDR(.BTF_ids) - LOAD_OFFSET) {			\
 		*(.BTF_ids)						\
diff --git a/include/linux/btf.h b/include/linux/btf.h
index 6014282feacbf..b630b722cfcb4 100644
--- a/include/linux/btf.h
+++ b/include/linux/btf.h
@@ -123,7 +123,7 @@ struct bpf_prog;
 #define BTF_LINK_SHA256_LEN	32
 
 /*
- * A .BTF.link or .BTF.inline.link section identifies the module which
+ * A .BTF.link or .BTF.extra.link section identifies the module which
  * carries a vmlinux BTF section.  The module name is NUL terminated and the
  * field is padded to __MODULE_NAME_LEN.
  */
diff --git a/include/linux/module.h b/include/linux/module.h
index 76f4f35964773..ee0c7446970f9 100644
--- a/include/linux/module.h
+++ b/include/linux/module.h
@@ -503,9 +503,9 @@ struct module {
 	void *btf_data;
 	void *btf_base_data;
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	unsigned int btf_inline_data_size;
-	void *btf_inline_data;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	unsigned int btf_extra_data_size;
+	void *btf_extra_data;
 #endif
 #ifdef CONFIG_JUMP_LABEL
 	struct jump_entry *jump_entries;
diff --git a/kernel/bpf/Makefile b/kernel/bpf/Makefile
index 199c8635a71fe..91f003cefb352 100644
--- a/kernel/bpf/Makefile
+++ b/kernel/bpf/Makefile
@@ -46,7 +46,7 @@ obj-$(CONFIG_BPF_SYSCALL) += reuseport_array.o
 endif
 ifeq ($(CONFIG_SYSFS),y)
 obj-$(CONFIG_DEBUG_INFO_BTF) += sysfs_btf.o
-obj-$(CONFIG_DEBUG_INFO_BTF_INLINE) += btf_vmlinux_inline.o
+obj-$(CONFIG_DEBUG_INFO_BTF_EXTRA) += btf_vmlinux_extra.o
 endif
 ifeq ($(CONFIG_BPF_JIT),y)
 obj-$(CONFIG_BPF_SYSCALL) += bpf_struct_ops.o
diff --git a/kernel/bpf/btf.c b/kernel/bpf/btf.c
index 482cb8975b858..c55f6cd026e8d 100644
--- a/kernel/bpf/btf.c
+++ b/kernel/bpf/btf.c
@@ -7059,14 +7059,14 @@ static struct btf *btf_parse_split(struct btf_verifier_env *env,
 	return ERR_PTR(err);
 }
 
-static int btf_rebase_inline(struct btf *inline_btf,
+static int btf_rebase_extra(struct btf *extra_btf,
 			     const struct btf *module_btf,
 			     const u32 *module_id_map,
 			     const u32 *module_str_map,
 			     u32 old_module_type_cnt)
 {
-	u32 old_start_id = inline_btf->start_id;
-	u32 old_start_str_off = inline_btf->start_str_off;
+	u32 old_start_id = extra_btf->start_id;
+	u32 old_start_str_off = extra_btf->start_str_off;
 	u32 old_module_start_str_off = old_start_str_off - module_btf->hdr.str_len;
 	u32 new_start_id = btf_nr_types(module_btf);
 	u32 new_start_str_off = module_btf->start_str_off + module_btf->hdr.str_len;
@@ -7075,14 +7075,14 @@ static int btf_rebase_inline(struct btf *inline_btf,
 	u32 i;
 
 	/*
-	 * The inline BTF was parsed relative to the original module BTF. Its
+	 * The extra BTF was parsed relative to the original module BTF. Its
 	 * base IDs must therefore use the map generated when that BTF was
-	 * relocated, while IDs for inline-local types only move by the change
+	 * relocated, while IDs for extra-local types only move by the change
 	 * in the module BTF's starting ID.
 	 */
-	for (i = 0; i < inline_btf->nr_types; i++) {
+	for (i = 0; i < extra_btf->nr_types; i++) {
 		struct btf_field_iter it;
-		struct btf_type *t = inline_btf->types[i];
+		struct btf_type *t = extra_btf->types[i];
 		u32 *id, *str_off;
 		int err;
 
@@ -7121,26 +7121,26 @@ static int btf_rebase_inline(struct btf *inline_btf,
 		}
 	}
 
-	btf_set_base_btf(inline_btf, module_btf);
-	btf_check_sorted(inline_btf);
+	btf_set_base_btf(extra_btf, module_btf);
+	btf_check_sorted(extra_btf);
 	return 0;
 }
 
 static struct btf *btf_parse_module(const char *module_name, const void *data,
 				    unsigned int data_size, void *base_data,
 				    unsigned int base_data_size,
-				    const void *inline_data,
-				    unsigned int inline_data_size,
-				    void **relocated_inline_data)
+				    const void *extra_data,
+				    unsigned int extra_data_size,
+				    void **relocated_extra_data)
 {
-	struct btf *btf = NULL, *inline_btf = NULL, *vmlinux_btf, *base_btf = NULL;
+	struct btf *btf = NULL, *extra_btf = NULL, *vmlinux_btf, *base_btf = NULL;
 	struct btf_verifier_env *env = NULL;
 	struct bpf_verifier_log *log;
 	u32 *module_str_map = NULL;
 	u32 old_module_type_cnt;
 	int err = 0;
 
-	*relocated_inline_data = NULL;
+	*relocated_extra_data = NULL;
 	vmlinux_btf = bpf_get_btf_vmlinux();
 	if (IS_ERR(vmlinux_btf))
 		return vmlinux_btf;
@@ -7172,13 +7172,13 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 	}
 	old_module_type_cnt = btf_nr_types(btf);
 
-	if (inline_data_size) {
-		inline_btf = btf_parse_split(env, module_name, inline_data,
-					     inline_data_size, btf);
-		if (IS_ERR(inline_btf)) {
-			pr_warn("failed to validate module [%s] inline BTF: %ld\n",
-				module_name, PTR_ERR(inline_btf));
-			inline_btf = NULL;
+	if (extra_data_size) {
+		extra_btf = btf_parse_split(env, module_name, extra_data,
+					     extra_data_size, btf);
+		if (IS_ERR(extra_btf)) {
+			pr_warn("failed to validate module [%s] extra BTF: %ld\n",
+				module_name, PTR_ERR(extra_btf));
+			extra_btf = NULL;
 		}
 	}
 
@@ -7191,17 +7191,17 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 		base_btf = vmlinux_btf;
 	}
 
-	if (inline_btf) {
-		err = btf_rebase_inline(inline_btf, btf, btf->base_id_map,
+	if (extra_btf) {
+		err = btf_rebase_extra(extra_btf, btf, btf->base_id_map,
 					module_str_map, old_module_type_cnt);
 		if (err) {
-			pr_warn("failed to relocate module [%s] inline BTF: %d\n",
+			pr_warn("failed to relocate module [%s] extra BTF: %d\n",
 				module_name, err);
-			btf_free(inline_btf);
+			btf_free(extra_btf);
 		} else {
-			*relocated_inline_data = inline_btf->data;
-			inline_btf->data = NULL;
-			btf_free(inline_btf);
+			*relocated_extra_data = extra_btf->data;
+			extra_btf->data = NULL;
+			btf_free(extra_btf);
 		}
 	}
 
@@ -7220,8 +7220,8 @@ static struct btf *btf_parse_module(const char *module_name, const void *data,
 errout:
 	kvfree(module_str_map);
 	btf_verifier_env_free(env);
-	if (inline_btf)
-		btf_free(inline_btf);
+	if (extra_btf)
+		btf_free(extra_btf);
 	if (!IS_ERR(base_btf) && base_btf != vmlinux_btf)
 		btf_free(base_btf);
 	if (btf)
@@ -9408,8 +9408,8 @@ struct btf_module {
 	struct module *module;
 	struct btf *btf;
 	struct bin_attribute *sysfs_attr;
-	struct bin_attribute *sysfs_inline_attr;
-	void *btf_inline_data;
+	struct bin_attribute *sysfs_extra_attr;
+	void *btf_extra_data;
 	int flags;
 };
 
@@ -9418,12 +9418,12 @@ static DEFINE_MUTEX(btf_module_mutex);
 
 static void purge_cand_cache(struct btf *btf);
 
-#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE)
-extern char __start_BTF_inline_link[];
-extern char __stop_BTF_inline_link[];
+#if IS_MODULE(CONFIG_DEBUG_INFO_BTF_EXTRA)
+extern char __start_BTF_extra_link[];
+extern char __stop_BTF_extra_link[];
 
-static struct bin_attribute *vmlinux_inline_attr;
-static const struct btf_link *vmlinux_inline_link;
+static struct bin_attribute *vmlinux_extra_attr;
+static const struct btf_link *vmlinux_extra_link;
 
 static const struct btf_link *btf_parse_link(void *start, unsigned int size)
 {
@@ -9459,45 +9459,45 @@ static bool btf_verify_link(const struct btf_link *link, const struct module *mo
 	return true;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static void btf_vmlinux_extra_lazy_init(void)
 {
-	vmlinux_inline_link = btf_parse_link(__start_BTF_inline_link,
-					     __stop_BTF_inline_link -
-					     __start_BTF_inline_link);
-	if (!vmlinux_inline_link) {
-		pr_warn("invalid vmlinux inline BTF link\n");
+	vmlinux_extra_link = btf_parse_link(__start_BTF_extra_link,
+					    __stop_BTF_extra_link -
+					    __start_BTF_extra_link);
+	if (!vmlinux_extra_link) {
+		pr_warn("invalid vmlinux extra BTF link\n");
 		return;
 	}
-	vmlinux_inline_attr = sysfs_btf_add("vmlinux.extra", NULL,
-					    vmlinux_inline_link->btf_size, true,
-					    vmlinux_inline_link->module_name);
-	if (IS_ERR(vmlinux_inline_attr)) {
-		pr_warn("failed to register vmlinux inline BTF in sysfs: %ld\n",
-			PTR_ERR(vmlinux_inline_attr));
-		vmlinux_inline_attr = NULL;
+	vmlinux_extra_attr = sysfs_btf_add("vmlinux.extra", NULL,
+					   vmlinux_extra_link->btf_size, true,
+					   vmlinux_extra_link->module_name);
+	if (IS_ERR(vmlinux_extra_attr)) {
+		pr_warn("failed to register vmlinux extra BTF in sysfs: %ld\n",
+			PTR_ERR(vmlinux_extra_attr));
+		vmlinux_extra_attr = NULL;
 	}
 }
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_vmlinux_extra(const struct module *mod)
 {
-	return vmlinux_inline_link && !strcmp(mod->name, vmlinux_inline_link->module_name);
+	return vmlinux_extra_link && !strcmp(mod->name, vmlinux_extra_link->module_name);
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static int btf_module_handle_vmlinux_extra(const struct module *mod)
 {
 	void *data;
 
-	if (!mod->btf_inline_data ||
-	    mod->btf_inline_data_size != vmlinux_inline_link->btf_size)
+	if (!mod->btf_extra_data ||
+	    mod->btf_extra_data_size != vmlinux_extra_link->btf_size)
 		return -EINVAL;
 
-	data = vmalloc_user(mod->btf_inline_data_size);
+	data = vmalloc_user(mod->btf_extra_data_size);
 	if (!data)
 		return -ENOMEM;
-	memcpy(data, mod->btf_inline_data, mod->btf_inline_data_size);
+	memcpy(data, mod->btf_extra_data, mod->btf_extra_data_size);
 
-	if (!btf_verify_link(vmlinux_inline_link, mod, data, mod->btf_inline_data_size) ||
-	    !sysfs_btf_update(vmlinux_inline_attr, data)) {
+	if (!btf_verify_link(vmlinux_extra_link, mod, data, mod->btf_extra_data_size) ||
+	    !sysfs_btf_update(vmlinux_extra_attr, data)) {
 		kvfree(data);
 		return -EINVAL;
 	}
@@ -9506,21 +9506,21 @@ static int btf_module_handle_vmlinux_inline(const struct module *mod)
 
 #else
 
-static bool btf_module_is_vmlinux_inline(const struct module *mod)
+static bool btf_module_is_vmlinux_extra(const struct module *mod)
 {
 	return false;
 }
 
-static int btf_module_handle_vmlinux_inline(const struct module *mod)
+static int btf_module_handle_vmlinux_extra(const struct module *mod)
 {
 	return 0;
 }
 
-static void btf_vmlinux_inline_lazy_init(void)
+static void btf_vmlinux_extra_lazy_init(void)
 {
 }
 
-#endif /* IS_MODULE(CONFIG_DEBUG_INFO_BTF_INLINE) */
+#endif /* IS_MODULE(CONFIG_DEBUG_INFO_BTF_EXTRA) */
 
 static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			     void *module)
@@ -9529,8 +9529,8 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 	struct module *mod = module;
 	struct bin_attribute *attr;
 	struct btf *btf;
-	void *inline_data = NULL, *relocated_inline_data = NULL;
-	unsigned int inline_data_size = 0;
+	void *extra_data = NULL, *relocated_extra_data = NULL;
+	unsigned int extra_data_size = 0;
 	int err = 0;
 
 	if (op != MODULE_STATE_COMING && op != MODULE_STATE_LIVE &&
@@ -9539,15 +9539,15 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 
 	switch (op) {
 	case MODULE_STATE_COMING:
-		if (btf_module_is_vmlinux_inline(mod)) {
-			err = btf_module_handle_vmlinux_inline(mod);
+		if (btf_module_is_vmlinux_extra(mod)) {
+			err = btf_module_handle_vmlinux_extra(mod);
 			break;
 		}
 
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-		if (mod->btf_inline_data_size) {
-			inline_data = mod->btf_inline_data;
-			inline_data_size = mod->btf_inline_data_size;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+		if (mod->btf_extra_data_size) {
+			extra_data = mod->btf_extra_data;
+			extra_data_size = mod->btf_extra_data_size;
 		}
 #endif
 		if (!mod->btf_data_size)
@@ -9559,8 +9559,8 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		}
 		btf = btf_parse_module(mod->name, mod->btf_data, mod->btf_data_size,
 				       mod->btf_base_data, mod->btf_base_data_size,
-				       inline_data, inline_data_size,
-				       &relocated_inline_data);
+				       extra_data, extra_data_size,
+				       &relocated_extra_data);
 		if (IS_ERR(btf)) {
 			kfree(btf_mod);
 			if (!IS_ENABLED(CONFIG_MODULE_ALLOW_BTF_MISMATCH)) {
@@ -9575,7 +9575,7 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		err = btf_alloc_id(btf);
 		if (err) {
 			btf_free(btf);
-			kvfree(relocated_inline_data);
+			kvfree(relocated_extra_data);
 			kfree(btf_mod);
 			goto out;
 		}
@@ -9584,7 +9584,7 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		mutex_lock(&btf_module_mutex);
 		btf_mod->module = module;
 		btf_mod->btf = btf;
-		btf_mod->btf_inline_data = relocated_inline_data;
+		btf_mod->btf_extra_data = relocated_extra_data;
 		list_add(&btf_mod->list, &btf_modules);
 		mutex_unlock(&btf_module_mutex);
 
@@ -9595,19 +9595,19 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 		}
 		btf_mod->sysfs_attr = attr;
 
-		if (relocated_inline_data) {
+		if (relocated_extra_data) {
 			char name[MODULE_NAME_LEN + sizeof(".extra")];
 
 			snprintf(name, sizeof(name), "%s.extra", mod->name);
-			attr = sysfs_btf_add(name, relocated_inline_data,
-					     inline_data_size, false, NULL);
+			attr = sysfs_btf_add(name, relocated_extra_data,
+					     extra_data_size, false, NULL);
 			if (IS_ERR(attr)) {
-				kvfree(relocated_inline_data);
-				btf_mod->btf_inline_data = NULL;
+				kvfree(relocated_extra_data);
+				btf_mod->btf_extra_data = NULL;
 				err = 0;
 				break;
 			}
-			btf_mod->sysfs_inline_attr = attr;
+			btf_mod->sysfs_extra_attr = attr;
 		}
 		break;
 	case MODULE_STATE_LIVE:
@@ -9641,9 +9641,9 @@ static int btf_module_notify(struct notifier_block *nb, unsigned long op,
 			list_del(&btf_mod->list);
 			if (btf_mod->sysfs_attr)
 				sysfs_btf_remove(btf_mod->sysfs_attr);
-			if (btf_mod->sysfs_inline_attr)
-				sysfs_btf_remove(btf_mod->sysfs_inline_attr);
-			kvfree(btf_mod->btf_inline_data);
+			if (btf_mod->sysfs_extra_attr)
+				sysfs_btf_remove(btf_mod->sysfs_extra_attr);
+			kvfree(btf_mod->btf_extra_data);
 			purge_cand_cache(btf_mod->btf);
 			btf_put(btf_mod->btf);
 			kfree(btf_mod);
@@ -9662,7 +9662,7 @@ static struct notifier_block btf_module_nb = {
 
 static int __init btf_module_init(void)
 {
-	btf_vmlinux_inline_lazy_init();
+	btf_vmlinux_extra_lazy_init();
 	register_module_notifier(&btf_module_nb);
 	return 0;
 }
diff --git a/kernel/bpf/btf_vmlinux_extra.c b/kernel/bpf/btf_vmlinux_extra.c
new file mode 100644
index 0000000000000..06c39078d1db6
--- /dev/null
+++ b/kernel/bpf/btf_vmlinux_extra.c
@@ -0,0 +1,29 @@
+// SPDX-License-Identifier: GPL-2.0
+/* Copyright (c) 2026, Oracle and/or its affiliates. */
+/*
+ * Provide extra kernel BTF information for use by BPF tools.
+ */
+#include <linux/btf.h>
+#include <linux/init.h>
+#include <linux/kernel.h>
+#include <linux/module.h>
+
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_EXTRA)
+extern char __start_BTF_extra[];
+extern char __stop_BTF_extra[];
+#endif
+
+static int __init btf_vmlinux_extra_init(void)
+{
+#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	size_t data_size = __stop_BTF_extra - __start_BTF_extra;
+
+	if (data_size)
+		sysfs_btf_add("vmlinux.extra", __start_BTF_extra, data_size, true, NULL);
+#endif
+	return 0;
+}
+subsys_initcall(btf_vmlinux_extra_init);
+
+MODULE_DESCRIPTION("BTF extra information for vmlinux");
+MODULE_LICENSE("GPL");
diff --git a/kernel/bpf/btf_vmlinux_inline.c b/kernel/bpf/btf_vmlinux_inline.c
deleted file mode 100644
index d795ce3d9cb63..0000000000000
--- a/kernel/bpf/btf_vmlinux_inline.c
+++ /dev/null
@@ -1,29 +0,0 @@
-// SPDX-License-Identifier: GPL-2.0
-/* Copyright (c) 2026, Oracle and/or its affiliates. */
-/*
- * Provide kernel BTF inline function information for use by BPF tools.
- */
-#include <linux/btf.h>
-#include <linux/init.h>
-#include <linux/kernel.h>
-#include <linux/module.h>
-
-#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_INLINE)
-extern char __start_BTF_inline[];
-extern char __stop_BTF_inline[];
-#endif
-
-static int __init btf_vmlinux_inline_init(void)
-{
-#if IS_BUILTIN(CONFIG_DEBUG_INFO_BTF_INLINE)
-	size_t data_size = __stop_BTF_inline - __start_BTF_inline;
-
-	if (data_size)
-		sysfs_btf_add("vmlinux.extra", __start_BTF_inline, data_size, true, NULL);
-#endif
-	return 0;
-}
-subsys_initcall(btf_vmlinux_inline_init);
-
-MODULE_DESCRIPTION("BTF inline information for vmlinux");
-MODULE_LICENSE("GPL");
diff --git a/kernel/module/main.c b/kernel/module/main.c
index 34e0204ea37c1..4193d66bee5a7 100644
--- a/kernel/module/main.c
+++ b/kernel/module/main.c
@@ -2735,9 +2735,9 @@ static int find_module_sections(struct module *mod, struct load_info *info)
 	mod->btf_base_data = any_section_objs(info, ".BTF.base", 1,
 					      &mod->btf_base_data_size);
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	mod->btf_inline_data = any_section_objs(info, ".BTF.inline", 1,
-						&mod->btf_inline_data_size);
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	mod->btf_extra_data = any_section_objs(info, ".BTF.extra", 1,
+						&mod->btf_extra_data_size);
 #endif
 #ifdef CONFIG_JUMP_LABEL
 	mod->jump_entries = section_objs(info, "__jump_table",
@@ -3193,8 +3193,8 @@ static noinline int do_init_module(struct module *mod)
 	mod->btf_data = NULL;
 	mod->btf_base_data = NULL;
 #endif
-#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_INLINE)
-	mod->btf_inline_data = NULL;
+#if IS_ENABLED(CONFIG_DEBUG_INFO_BTF_EXTRA)
+	mod->btf_extra_data = NULL;
 #endif
 	/*
 	 * We want to free module_init, but be aware that kallsyms may be
diff --git a/lib/Kconfig.debug b/lib/Kconfig.debug
index e34652cc9a899..348f10b99bd3c 100644
--- a/lib/Kconfig.debug
+++ b/lib/Kconfig.debug
@@ -322,6 +322,10 @@ config DEBUG_INFO_DWARF5
 
 endchoice # "Debug information"
 
+config DEBUG_INFO_BTF_INLINE
+	tristate
+	transitional
+
 if DEBUG_INFO
 
 config DEBUG_INFO_REDUCED
@@ -429,13 +433,13 @@ config DEBUG_INFO_BTF_MODULES
 	help
 	  Generate compact split BTF type information for kernel modules.
 
-config DEBUG_INFO_BTF_INLINE
-	tristate "Provide information about inline sites in BTF"
-	default n
+config DEBUG_INFO_BTF_EXTRA
+	tristate "Provide additional BTF data in .BTF.extra sections"
+	default DEBUG_INFO_BTF_INLINE
 	depends on DEBUG_INFO_BTF && PAHOLE_HAS_INLINE && SYSFS
 	select DEBUG_INFO_BTF_MODULES if MODULES
 	help
-	  Generate information about inline sites in .BTF.inline sections.
+	  Generate information about inline sites in .BTF.extra sections.
 	  These sections contain split BTF relative to the kernel or module BTF
 	  and are made available in /sys/kernel/btf with a ".extra" suffix.
 	  The information describes inline locations and how to retrieve their
diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
index 8cd8c88d45806..3b35a84f392a7 100644
--- a/scripts/Makefile.btf
+++ b/scripts/Makefile.btf
@@ -22,14 +22,14 @@ endif
 
 pahole-flags-y						+= --lang_exclude=rust
 
-btf-inline := $(CONFIG_DEBUG_INFO_BTF_INLINE)
-ifneq ($(btf-inline),)
-btf-inline-feat := inline
-pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-inline-feat)
+btf-extra := $(CONFIG_DEBUG_INFO_BTF_EXTRA)
+ifneq ($(btf-extra),)
+btf-extra-feat := inline
+pahole-flags-$(call test-ge, $(pahole-ver), 132) += --btf_features=$(btf-extra-feat)
 endif
 
 export PAHOLE_FLAGS := $(pahole-flags-y)
-export BTF_INLINE := $(btf-inline)
+export BTF_EXTRA := $(btf-extra)
 
 resolve-btfids-flags-y :=
 resolve-btfids-flags-$(CONFIG_WERROR) += --fatal_warnings
diff --git a/scripts/gen-btf.sh b/scripts/gen-btf.sh
index af40d746f218f..41c3b505637c7 100755
--- a/scripts/gen-btf.sh
+++ b/scripts/gen-btf.sh
@@ -68,7 +68,7 @@ esac
 
 gen_btf_data()
 {
-	inline=${BTF_INLINE:+--inline}
+	extra=${BTF_EXTRA:+--extra}
 	btf1="${ELF_FILE}.BTF.1"
 	${PAHOLE} -J ${PAHOLE_FLAGS}			\
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
@@ -86,7 +86,7 @@ gen_btf_data()
 	${RESOLVE_BTFIDS} ${RESOLVE_BTFIDS_FLAGS}	\
 		${BTF_BASE:+--btf_base ${BTF_BASE}}	\
 		${fmodret_deny:+--fmodret_deny ${fmodret_deny}}	\
-		${inline}				\
+		${extra}				\
 		--btf ${btf1} "${ELF_FILE}"
 }
 
@@ -102,18 +102,18 @@ gen_btf_o()
 	${OBJCOPY} --add-section .BTF=${ELF_FILE}.BTF \
 		--set-section-flags .BTF=alloc,readonly ${btf_data}
 	ONLY_SEC="--only-section=.BTF"
-	btf_inline=${ELF_FILE}.BTF.inline
-	if [ "${BTF_INLINE}" = "m" ]; then
-		if [ -f "${btf_inline}" ]; then
-			cp "${btf_inline}" "${objtree}/vmlinux.BTF.inline"
+	btf_extra=${ELF_FILE}.BTF.extra
+	if [ "${BTF_EXTRA}" = "m" ]; then
+		if [ -f "${btf_extra}" ]; then
+			cp "${btf_extra}" "${objtree}/vmlinux.BTF.extra"
 		else
-			rm -f "${objtree}/vmlinux.BTF.inline"
+			rm -f "${objtree}/vmlinux.BTF.extra"
 		fi
 	fi
-	if [ "${BTF_INLINE}" = "y" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} \
-			--set-section-flags .BTF.inline=alloc,readonly ${btf_data}
-		ONLY_SEC="${ONLY_SEC} --only-section=.BTF.inline"
+	if [ "${BTF_EXTRA}" = "y" ] && [ -f "${btf_extra}" ]; then
+		${OBJCOPY} --add-section .BTF.extra=${btf_extra} \
+			--set-section-flags .BTF.extra=alloc,readonly ${btf_data}
+		ONLY_SEC="${ONLY_SEC} --only-section=.BTF.extra"
 	fi
 	${OBJCOPY} ${ONLY_SEC} --strip-all ${btf_data}
 
@@ -136,14 +136,14 @@ embed_btf_data()
 	if [ -f "${btf_base}" ]; then
 		${OBJCOPY} --add-section .BTF.base=${btf_base} ${ELF_FILE}
 	fi
-	btf_inline=${ELF_FILE}.BTF.inline
+	btf_extra=${ELF_FILE}.BTF.extra
 	case "${ELF_FILE}" in
-	*/btf_vmlinux_inline.ko)
-		btf_inline=${BTF_BASE}.BTF.inline
+	*/btf_vmlinux_extra.ko)
+		btf_extra=${BTF_BASE}.BTF.extra
 		;;
 	esac
-	if [ -n "${BTF_INLINE}" ] && [ -f "${btf_inline}" ]; then
-		${OBJCOPY} --add-section .BTF.inline=${btf_inline} ${ELF_FILE}
+	if [ -n "${BTF_EXTRA}" ] && [ -f "${btf_extra}" ]; then
+		${OBJCOPY} --add-section .BTF.extra=${btf_extra} ${ELF_FILE}
 	fi
 	btf_ids="${ELF_FILE}.BTF_ids"
 	if [ -f "${btf_ids}" ]; then
@@ -155,8 +155,8 @@ cleanup()
 {
 	rm -f "${ELF_FILE}.BTF.1"
 	rm -f "${ELF_FILE}.BTF"
-	rm -f "${ELF_FILE}.BTF.inline"
-	rm -f "${ELF_FILE}.BTF.inline.link"
+	rm -f "${ELF_FILE}.BTF.extra"
+	rm -f "${ELF_FILE}.BTF.extra.link"
 	rm -f "${ELF_FILE}.fmodret_deny"
 	if [ "${BTFGEN_MODE}" = "module" ]; then
 		rm -f "${ELF_FILE}.BTF.base"
diff --git a/scripts/link-vmlinux.sh b/scripts/link-vmlinux.sh
index d5710e900bd40..63823f9cd73d6 100755
--- a/scripts/link-vmlinux.sh
+++ b/scripts/link-vmlinux.sh
@@ -295,9 +295,9 @@ vmlinux_link "${VMLINUX}"
 
 if is_enabled CONFIG_DEBUG_INFO_BTF; then
 	info BTFIDS ${VMLINUX}
-	if [ "${BTF_INLINE}" = "m" ]; then
+	if [ "${BTF_EXTRA}" = "m" ]; then
 		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} \
-			--btf_link .BTF.inline:btf_vmlinux_inline:vmlinux.BTF.inline \
+			--btf_link .BTF.extra:btf_vmlinux_extra:vmlinux.BTF.extra \
 			${VMLINUX}
 	else
 		${RESOLVE_BTFIDS} --patch_btfids ${btfids_vmlinux} ${VMLINUX}
diff --git a/scripts/package/kernel.spec b/scripts/package/kernel.spec
index 8f0933cbbe452..479d9b1276ea8 100644
--- a/scripts/package/kernel.spec
+++ b/scripts/package/kernel.spec
@@ -68,13 +68,13 @@ This package provides debug information for the kernel image and modules from th
 %undefine _debugsource_packages
 %undefine _debuginfo_subpackages
 
-# Preserve .BTF,  .BTF.base and .BTF.inline sections in kernel modules during
+# Preserve .BTF,  .BTF.base and .BTF.extra sections in kernel modules during
 # debuginfo stripping. find-debuginfo.sh uses eu-strip which removes
 # non-allocated ELF sections like .BTF by default. .BTF.base is required for
 # BTF distillation support; without it, module BTF validation fails.
 %global with_keep_section %(%{__find_debuginfo} --help 2>&1 | grep -c keep-section)
 %if %{with_keep_section}
-%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.inline
+%global _find_debuginfo_opts -r --keep-section .BTF --keep-section .BTF.base --keep-section .BTF.extra
 %else
 %global _find_debuginfo_opts -r
 %endif
diff --git a/scripts/remove-stale-files b/scripts/remove-stale-files
index 70a2ead4d0f12..cad95e5f44c92 100755
--- a/scripts/remove-stale-files
+++ b/scripts/remove-stale-files
@@ -30,3 +30,5 @@ rm -f lib/test_fortify.log
 rm -f rust/doctests_kernel_generated_kunit.c
 
 rm -f usr/gen_init_cpio
+
+rm -f vmlinux.BTF.inline
diff --git a/tools/bpf/resolve_btfids/btf_colors.c b/tools/bpf/resolve_btfids/btf_colors.c
index 5d307d70e7f22..92d23dc3f8db0 100644
--- a/tools/bpf/resolve_btfids/btf_colors.c
+++ b/tools/bpf/resolve_btfids/btf_colors.c
@@ -79,25 +79,25 @@ static void remap(struct btf *btf, const __u32 *id_map, __u32 src_start_id)
 }
 
 /*
- * Split the `src` into `main_out` base and `inline_out`,
+ * Split the `src` into `main_out` base and `extra_out`,
  * according to `colors` array. Relative ordering remains
  * the same as in `src`.
  */
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out)
+		       struct btf **main_out, struct btf **extra_out)
 {
 	LIBBPF_OPTS(btf_new_opts, opts,
 		    .base_btf = (struct btf *)btf__base_btf(src),
 		    .add_layout = btf_header(src)->layout_len != 0,
 	);
-	struct btf *main_btf, *inline_btf = NULL;
+	struct btf *main_btf, *extra_btf = NULL;
 	__u32 start_id = opts.base_btf ? btf__type_cnt(opts.base_btf) : 1;
 	__u32 type_cnt = btf__type_cnt(src);
 	__u32 *id_map, i;
 	int err = -ENOMEM;
 
 	*main_out = NULL;
-	*inline_out = NULL;
+	*extra_out = NULL;
 	id_map = malloc((type_cnt - start_id ?: 1) * sizeof(*id_map));
 	if (!id_map)
 		return -ENOMEM;
@@ -115,30 +115,30 @@ int btf_split_by_color(struct btf *src, const __u8 *colors,
 		id_map[i - start_id] = err;
 	}
 	/*
-	 * Copy LOC marked types to `inline_out`.
+	 * Copy LOC marked types to `extra_out`.
 	 * `main_btf` types count is stable at this point.
 	 */
-	inline_btf = btf__new_empty_split(main_btf);
-	if (!inline_btf) {
+	extra_btf = btf__new_empty_split(main_btf);
+	if (!extra_btf) {
 		err = -ENOMEM;
 		goto out;
 	}
 	for (i = start_id; i < type_cnt; i++) {
 		if (colors[i] != BTF_COLOR_LOC)
 			continue;
-		err = btf__add_type(inline_btf, src, btf__type_by_id(src, i));
+		err = btf__add_type(extra_btf, src, btf__type_by_id(src, i));
 		if (err < 0)
 			goto out;
 		id_map[i - start_id] = err;
 	}
 	remap(main_btf, id_map, start_id);
-	remap(inline_btf, id_map, start_id);
+	remap(extra_btf, id_map, start_id);
 	*main_out = main_btf;
-	*inline_out = inline_btf;
+	*extra_out = extra_btf;
 	free(id_map);
 	return 0;
 out:
-	btf__free(inline_btf);
+	btf__free(extra_btf);
 	btf__free(main_btf);
 	free(id_map);
 	return err;
diff --git a/tools/bpf/resolve_btfids/btf_colors.h b/tools/bpf/resolve_btfids/btf_colors.h
index 56a85a242d6bd..311795492429a 100644
--- a/tools/bpf/resolve_btfids/btf_colors.h
+++ b/tools/bpf/resolve_btfids/btf_colors.h
@@ -19,6 +19,6 @@ void btf_mark_reachable(struct btf *btf, __u32 root, enum btf_color color,
 			__u8 *colors, __u32 *worklist);
 
 int btf_split_by_color(struct btf *src, const __u8 *colors,
-		       struct btf **main_out, struct btf **inline_out);
+		       struct btf **main_out, struct btf **extra_out);
 
 #endif
diff --git a/tools/bpf/resolve_btfids/main.c b/tools/bpf/resolve_btfids/main.c
index 919b301e88f3e..c2709becf3e03 100644
--- a/tools/bpf/resolve_btfids/main.c
+++ b/tools/bpf/resolve_btfids/main.c
@@ -149,10 +149,10 @@ struct object {
 
 	struct btf *btf;
 	struct btf *base_btf;
-	struct btf *inline_btf;
+	struct btf *extra_btf;
 	struct btf *orig_btf;
 	bool distill_base;
-	bool extract_inline;
+	bool extract_extra;
 
 	struct {
 		int		 fd;
@@ -1790,14 +1790,14 @@ static bool keep_in_base_btf(struct object *obj, const struct btf_type *t)
 		return false;
 	default:
 		/*
-		 * Ordinary types stay in base btf even if only inline records use them.
+		 * Ordinary types stay in base btf even if only extra records use them.
 		 * Should we relax this?
 		 */
 		return true;
 	}
 }
 
-/* Mark which types should go to .BTF.inline */
+/* Mark which types should go to .BTF.extra */
 static int color_btf(struct object *obj, __u8 *colors)
 {
 	struct btf *btf = obj->btf;
@@ -1829,9 +1829,9 @@ static int color_btf(struct object *obj, __u8 *colors)
 	return 0;
 }
 
-static int extract_inline_btf(struct object *obj)
+static int extract_extra_btf(struct object *obj)
 {
-	struct btf *btf = obj->btf, *main_btf, *inline_btf;
+	struct btf *btf = obj->btf, *main_btf, *extra_btf;
 	__u8 *colors;
 	int err;
 
@@ -1841,11 +1841,11 @@ static int extract_inline_btf(struct object *obj)
 	err = color_btf(obj, colors);
 	if (err)
 		goto out;
-	err = btf_split_by_color(btf, colors, &main_btf, &inline_btf);
+	err = btf_split_by_color(btf, colors, &main_btf, &extra_btf);
 	if (!err) {
 		obj->orig_btf = btf;
 		obj->btf = main_btf;
-		obj->inline_btf = inline_btf;
+		obj->extra_btf = extra_btf;
 	}
 out:
 	free(colors);
@@ -1947,10 +1947,10 @@ static int finalize_btf(struct object *obj)
 		return err;
 	}
 
-	if (obj->extract_inline) {
-		err = extract_inline_btf(obj);
+	if (obj->extract_extra) {
+		err = extract_extra_btf(obj);
 		if (err) {
-			pr_err("FAILED to extract inline BTF: %s\n", strerror(-err));
+			pr_err("FAILED to extract extra BTF: %s\n", strerror(-err));
 			return err;
 		}
 	}
@@ -2118,8 +2118,8 @@ int main(int argc, const char **argv)
 			    "turn warnings into errors"),
 		OPT_BOOLEAN(0, "distill_base", &obj.distill_base,
 			    "distill --btf_base and emit .BTF.base section data"),
-		OPT_BOOLEAN(0, "inline", &obj.extract_inline,
-			    "extract location BTF into a .BTF.inline file"),
+		OPT_BOOLEAN(0, "extra", &obj.extract_extra,
+			    "extract location BTF into a .BTF.extra file"),
 		OPT_BOOLEAN(0, "fmodret_scan", &fmodret_scan,
 			    "tag the functions which return errors as fmod_ret targets"),
 		OPT_STRING(0, "fmodret_deny", &fmodret_deny, "file",
@@ -2162,7 +2162,7 @@ int main(int argc, const char **argv)
 	}
 	if (elf_collect(&obj))
 		goto out;
-	if (obj.extract_inline && collect_func_symbols(&obj))
+	if (obj.extract_extra && collect_func_symbols(&obj))
 		goto out;
 
 	/*
@@ -2217,9 +2217,9 @@ int main(int argc, const char **argv)
 		if (err)
 			goto out;
 	}
-	if (obj.inline_btf) {
-		err = make_out_path(out_path, sizeof(out_path), obj.path, BTF_ELF_SEC ".inline");
-		err = err ?: dump_raw_btf(obj.inline_btf, out_path);
+	if (obj.extra_btf) {
+		err = make_out_path(out_path, sizeof(out_path), obj.path, BTF_ELF_SEC ".extra");
+		err = err ?: dump_raw_btf(obj.extra_btf, out_path);
 		if (err)
 			goto out;
 	}
@@ -2228,11 +2228,11 @@ int main(int argc, const char **argv)
 out:
 	free_btf_links(&btf_links);
 	/*
-	 * Free BTFs in reverse dependency order.  inline_btf borrows obj.btf;
+	 * Free BTFs in reverse dependency order.  extra_btf borrows obj.btf;
 	 * obj.btf can borrow a base owned by orig_btf or obj.base_btf, and
 	 * orig_btf can also borrow obj.base_btf.
 	 */
-	btf__free(obj.inline_btf);
+	btf__free(obj.extra_btf);
 	btf__free(obj.btf);
 	btf__free(obj.orig_btf);
 	btf__free(obj.base_btf);
diff --git a/tools/testing/selftests/bpf/config b/tools/testing/selftests/bpf/config
index ce0db4be4d260..a8bf2c4a737e3 100644
--- a/tools/testing/selftests/bpf/config
+++ b/tools/testing/selftests/bpf/config
@@ -24,7 +24,7 @@ CONFIG_CRYPTO_ECB=y
 CONFIG_CRYPTO_AES=y
 CONFIG_DEBUG_INFO=y
 CONFIG_DEBUG_INFO_BTF=y
-CONFIG_DEBUG_INFO_BTF_INLINE=y
+CONFIG_DEBUG_INFO_BTF_EXTRA=y
 CONFIG_DEBUG_INFO_DWARF4=y
 CONFIG_DMABUF_HEAPS=y
 CONFIG_DMABUF_HEAPS_SYSTEM=y
-- 
2.52.0

